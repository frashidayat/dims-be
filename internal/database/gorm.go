package database

import (
	"fmt"

	"dims-be/internal/config"

	"gorm.io/driver/postgres"
	"gorm.io/gorm"
)

func OpenGorm(cfg *config.Config) (*gorm.DB, error) {
	db, err := gorm.Open(
		postgres.Open(cfg.Postgres.URL),
		&gorm.Config{},
	)
	if err != nil {
		return nil, fmt.Errorf("open gorm: %w", err)
	}

	return db, nil
}
