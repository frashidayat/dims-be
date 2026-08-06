package app

import (
	"database/sql"
	"dims-be/internal/controllers"
	"dims-be/internal/repository"
	"dims-be/internal/routes"
	"dims-be/internal/services"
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
	Config *config.Config
	Logger *slog.Logger
	Fiber  *fiber.App

	DB  *sql.DB
	Ent *ent.Client

	Repository *repository.Repository
	Service    *services.Service
	Controller *controllers.Controller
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

	repo := repository.New(
		entClient,
		log,
	)

	service := services.New(
		repo,
		log,
	)

	controller := controllers.New(
		log,
		service,
	)

	fmt.Println(cfg.Postgres.URL)

	// Initialize Fiber
	fiberApp := fiber.New(fiber.Config{
		AppName: cfg.App.Name,
	})

	application := &Application{
		Config: cfg,
		Logger: log,
		Fiber:  fiberApp,

		DB:  db,
		Ent: entClient,

		Repository: repo,
		Service:    service,
		Controller: controller,
	}

	routes.Register(
		application.Fiber,
		application.Controller,
	)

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
