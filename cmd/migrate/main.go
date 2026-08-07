package main

import (
	"fmt"
	"os"
	"path/filepath"
	"strings"
	"time"

	"dims-be/internal/config"
	"dims-be/internal/database"
	"dims-be/internal/logger"
)

const migrationTemplate = `-- +goose Up
-- +goose StatementBegin

-- TODO

-- +goose StatementEnd

-- +goose Down
-- +goose StatementBegin

-- TODO

-- +goose StatementEnd
`

func main() {
	cfg, err := config.Load()
	if err != nil {
		panic(err)
	}

	log := logger.New(cfg)

	if len(os.Args) < 2 {
		log.Error("missing goose command")
		return
	}

	command := os.Args[1]

	// create migration tidak membutuhkan koneksi database
	if command == "create" {
		if len(os.Args) < 3 {
			log.Error("missing migration name")
			return
		}

		name := strings.TrimSpace(os.Args[2])
		if err := createMigration(name); err != nil {
			log.Error(
				"failed creating migration",
				"error",
				err,
			)
			return
		}

		log.Info(
			"migration created",
			"name",
			name,
		)

		return
	}

	db, err := database.Open(cfg)
	if err != nil {
		log.Error(
			"failed opening database",
			"error",
			err,
		)
		return
	}

	defer db.Close()

	args := os.Args[2:]

	if err := database.RunGoose(
		db,
		cfg,
		database.MigrationDir,
		command,
		args...,
	); err != nil {
		log.Error(
			"goose migration failed",
			"error",
			err,
		)
	}
}

func createMigration(name string) error {
	name = strings.ReplaceAll(name, " ", "_")

	timestamp := time.Now().Format("20060102150405")

	filename := fmt.Sprintf(
		"%s_%s.sql",
		timestamp,
		name,
	)

	dir := "migrations"

	if err := os.MkdirAll(dir, 0755); err != nil {
		return err
	}

	path := filepath.Join(
		dir,
		filename,
	)

	return os.WriteFile(
		path,
		[]byte(migrationTemplate),
		0644,
	)
}
