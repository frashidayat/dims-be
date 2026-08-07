package app

import (
	"context"
	"database/sql"
	"fmt"
	"log/slog"

	"dims-be/internal/config"
	"dims-be/internal/controllers"
	"dims-be/internal/database"
	"dims-be/internal/logger"
	"dims-be/internal/repository"
	"dims-be/internal/routes"
	"dims-be/internal/services"

	"github.com/gofiber/fiber/v2"
	_ "github.com/lib/pq"
	"go.mongodb.org/mongo-driver/v2/mongo"
	"gorm.io/gorm"
)

type Application struct {
	Config *config.Config
	Logger *slog.Logger
	Fiber  *fiber.App

	DB    *sql.DB
	Gorm  *gorm.DB
	Mongo *mongo.Client

	Repository *repository.Repository
	Service    *services.Service
	Controller *controllers.Controller
}

func New() (*Application, error) {

	// -------------------------------------------------------------------------
	// Configuration
	// -------------------------------------------------------------------------

	cfg, err := config.Load()
	if err != nil {
		return nil, fmt.Errorf("load config: %w", err)
	}

	// -------------------------------------------------------------------------
	// Logger
	// -------------------------------------------------------------------------

	log := logger.New(cfg)

	log.Info("starting application initialization")

	// -------------------------------------------------------------------------
	// PostgreSQL (database/sql)
	// -------------------------------------------------------------------------

	log.Info(
		"connecting database",
		slog.String("driver", "postgres"),
	)

	db, err := database.Open(cfg)
	if err != nil {
		return nil, fmt.Errorf("connect postgres: %w", err)
	}

	log.Info(
		"database connected",
		slog.String("driver", "postgres"),
	)

	// -------------------------------------------------------------------------
	// GORM
	// -------------------------------------------------------------------------

	log.Info("initializing gorm")

	gormDB, err := database.OpenGorm(cfg)
	if err != nil {
		_ = db.Close()
		return nil, fmt.Errorf("connect gorm: %w", err)
	}

	log.Info("gorm initialized")

	// -------------------------------------------------------------------------
	// MongoDB
	// -------------------------------------------------------------------------

	log.Info(
		"connecting database",
		slog.String("driver", "mongodb"),
	)

	mongoClient, err := database.OpenMongo(cfg)
	if err != nil {
		_ = db.Close()
		return nil, fmt.Errorf("connect mongodb: %w", err)
	}

	log.Info(
		"database connected",
		slog.String("driver", "mongodb"),
	)

	// -------------------------------------------------------------------------
	// Repository
	// -------------------------------------------------------------------------

	log.Info("initializing repositories")

	repo := repository.New(
		gormDB,
		log,
		mongoClient,
	)

	log.Info("repositories initialized")

	// -------------------------------------------------------------------------
	// Service
	// -------------------------------------------------------------------------

	log.Info("initializing services")

	service := services.New(
		repo,
		log,
	)

	log.Info("services initialized")

	// -------------------------------------------------------------------------
	// Controller
	// -------------------------------------------------------------------------

	log.Info("initializing controllers")

	controller := controllers.New(
		log,
		service,
	)

	log.Info("controllers initialized")

	// -------------------------------------------------------------------------
	// Fiber
	// -------------------------------------------------------------------------

	log.Info("initializing fiber application")

	fiberApp := fiber.New(fiber.Config{
		AppName: cfg.App.Name,
	})

	log.Info("fiber application initialized")

	application := &Application{
		Config: cfg,
		Logger: log,
		Fiber:  fiberApp,

		DB:    db,
		Gorm:  gormDB,
		Mongo: mongoClient,

		Repository: repo,
		Service:    service,
		Controller: controller,
	}

	// -------------------------------------------------------------------------
	// Routes
	// -------------------------------------------------------------------------

	log.Info("registering routes")

	routes.Register(
		application.Fiber,
		application.Controller,
	)

	log.Info("routes registered")

	log.Info(
		"application initialized successfully",
		slog.String("app", cfg.App.Name),
	)

	return application, nil
}

func (a *Application) Address() string {
	return fmt.Sprintf(
		"%s:%s",
		a.Config.App.Host,
		a.Config.App.Port,
	)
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

	a.Logger.Info("shutting down application")

	if err := a.Fiber.Shutdown(); err != nil {
		return err
	}

	return a.Close()
}

func (a *Application) Close() error {

	if a.Mongo != nil {

		a.Logger.Info("disconnecting mongodb")

		if err := a.Mongo.Disconnect(context.Background()); err != nil {
			return err
		}

		a.Logger.Info("mongodb disconnected")
	}

	if a.DB != nil {

		a.Logger.Info("closing postgres connection")

		if err := a.DB.Close(); err != nil {
			return err
		}

		a.Logger.Info("postgres connection closed")
	}

	a.Logger.Info("application shutdown completed")

	return nil
}
