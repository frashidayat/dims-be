package database

import (
	"database/sql"
	"dims-be/internal/config"
	"dims-be/internal/logger"
	"fmt"
	"log/slog"
	"time"

	"github.com/pressly/goose/v3"
)

const (
	MigrationDir = "./migrations"
	SeedDir      = "./seeds"
)

type gooseLogger struct {
	logger *slog.Logger
}

func (g gooseLogger) Fatalf(
	format string,
	args ...any,
) {
	g.logger.Error(
		fmt.Sprintf(format, args...),
	)
}

func (g gooseLogger) Printf(
	format string,
	args ...any,
) {
	g.logger.Info(
		fmt.Sprintf(format, args...),
	)
}

func RunGoose(
	db *sql.DB,
	cfg *config.Config,
	gooseDir string,
	command string,
	args ...string,
) error {

	log := logger.New(cfg)

	goose.SetLogger(
		gooseLogger{
			logger: log,
		},
	)

	if err := goose.SetDialect("postgres"); err != nil {
		return fmt.Errorf(
			"set goose dialect: %w",
			err,
		)
	}

	log.Info(
		"starting goose command",
		slog.String("directory", gooseDir),
		slog.String("command", command),
	)

	start := time.Now()

	err := goose.Run(
		command,
		db,
		gooseDir,
		args...,
	)

	duration := time.Since(start)

	if err != nil {
		log.Error(
			"goose command failed",
			slog.String("directory", gooseDir),
			slog.String("command", command),
			slog.Duration("duration", duration),
			slog.Any("error", err),
		)

		return fmt.Errorf(
			"run goose command %q: %w",
			command,
			err,
		)
	}

	log.Info(
		"goose command completed",
		slog.String("directory", gooseDir),
		slog.String("command", command),
		slog.Duration("duration", duration),
	)

	return nil
}
