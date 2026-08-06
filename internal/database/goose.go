package database

import (
	"database/sql"
	"dims-be/internal/config"
	"fmt"
	"log/slog"
	"time"

	"dims-be/internal/logger"

	"github.com/pressly/goose/v3"
)

const migrationsDir = "./migrations"

type gooseLogger struct {
	logger *slog.Logger
}

func (g gooseLogger) Fatalf(format string, args ...any) {
	g.logger.Error(
		fmt.Sprintf(format, args...),
	)
}

func (g gooseLogger) Printf(format string, args ...any) {
	g.logger.Info(
		fmt.Sprintf(format, args...),
	)
}

func RunGoose(
	db *sql.DB,
	cfg *config.Config,
	command string,
	args ...string,
) error {

	log := logger.New(cfg)

	goose.SetLogger(gooseLogger{
		logger: log,
	})

	log.Info(
		"starting goose migration",
		slog.String("command", command),
		slog.String("directory", migrationsDir),
	)

	start := time.Now()

	if err := goose.SetDialect("postgres"); err != nil {
		return fmt.Errorf(
			"set goose dialect: %w",
			err,
		)
	}

	err := goose.Run(
		command,
		db,
		migrationsDir,
		args...,
	)

	duration := time.Since(start)

	if err != nil {
		log.Error(
			"goose migration failed",
			slog.String("command", command),
			slog.Duration("duration", duration),
			slog.Any("error", err),
		)

		return fmt.Errorf(
			"run goose %s: %w",
			command,
			err,
		)
	}

	log.Info(
		"goose migration completed",
		slog.String("command", command),
		slog.Duration("duration", duration),
	)

	return nil
}
