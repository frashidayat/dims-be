package app

import (
	"context"
	"database/sql"
	"dims-be/internal/repository"
	"fmt"
	"log/slog"

	"dims-be/ent"
	"dims-be/internal/config"
	"dims-be/internal/database"
	"dims-be/internal/logger"

	"github.com/gofiber/fiber/v2"
	_ "github.com/lib/pq"
)

type Application struct {
	Config     *config.Config
	Logger     *slog.Logger
	Fiber      *fiber.App
	DB         *sql.DB
	Ent        *ent.Client
	Repository *repository.Repository
}

func New() (*Application, error) {
	// Load configuration
	cfg, err := config.Load()
	if err != nil {
		return nil, fmt.Errorf("load config: %w", err)
	}

	// Initialize logger
	log := logger.New(cfg)

	// Initialize PostgreSQL
	db, err := database.Open(cfg)
	if err != nil {
		return nil, fmt.Errorf("connect postgres: %w", err)
	}

	// Initialize Ent
	entClient, err := ent.Open("postgres", cfg.Postgres.URL)
	if err != nil {
		_ = db.Close()
		return nil, fmt.Errorf("connect ent: %w", err)
	}

	fmt.Println(cfg.Postgres.URL)

	// Initialize Fiber
	fiberApp := fiber.New(fiber.Config{
		AppName: cfg.App.Name,
	})

	repo := repository.New(
		entClient,
		log,
	)

	application := &Application{
		Config:     cfg,
		Logger:     log,
		Fiber:      fiberApp,
		DB:         db,
		Ent:        entClient,
		Repository: repo,
	}

	registerRoutes(application)

	return application, nil
}

func (a *Application) Address() string {
	return fmt.Sprintf("%s:%s", a.Config.App.Host, a.Config.App.Port)
}

func (a *Application) Run() error {
	a.Logger.Info(
		"starting server",
		slog.String("name", a.Config.App.Name),
		slog.String("address", a.Address()),
	)

	return a.Fiber.Listen(a.Address())
}

func (a *Application) Shutdown() error {
	if err := a.Fiber.Shutdown(); err != nil {
		return err
	}

	return a.Close()
}

func (a *Application) Close() error {
	if a.Ent != nil {
		if err := a.Ent.Close(); err != nil {
			return err
		}
	}

	if a.DB != nil {
		if err := a.DB.Close(); err != nil {
			return err
		}
	}

	return nil
}

func registerRoutes(app *Application) {
	app.Fiber.Get("/", func(c *fiber.Ctx) error {

		return c.JSON(fiber.Map{
			"message": "Server is running",
		})
	})

	app.Fiber.Get("/user-counts", func(c *fiber.Ctx) error {
		ctx := context.Background()

		count, err := app.Ent.AppUser.
			Query().
			Count(ctx)

		if err != nil {
			fmt.Println(err)

			return c.Status(fiber.StatusInternalServerError).JSON(fiber.Map{
				"message": "Error has been occured",
				"error":   err.Error(),
			})
		}

		return c.JSON(fiber.Map{
			"message": "User count has been successfully retrieved",
			"users":   count,
		})
	})

	app.Fiber.Get("/health", func(c *fiber.Ctx) error {
		return c.JSON(fiber.Map{
			"status": "UP",
		})
	})
}
