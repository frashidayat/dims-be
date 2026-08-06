package database

import (
	"database/sql"
	"fmt"

	"dims-be/internal/config"

	_ "github.com/jackc/pgx/v5/stdlib"
)

func Open(cfg *config.Config) (*sql.DB, error) {
	db, err := sql.Open("pgx", cfg.Postgres.URL)
	if err != nil {
		return nil, fmt.Errorf("open postgres: %w", err)
	}

	if err := db.Ping(); err != nil {
		_ = db.Close()
		return nil, fmt.Errorf("ping postgres: %w", err)
	}

	return db, nil
}
