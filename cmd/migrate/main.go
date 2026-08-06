package main

import (
	"os"

	"dims-be/internal/config"
	"dims-be/internal/database"
	"dims-be/internal/logger"
)

func main() {
	cfg, err := config.Load()
	if err != nil {
		panic(err)
	}

	log := logger.New(cfg)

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

	if len(os.Args) < 2 {
		log.Error(
			"missing goose command",
		)
		return
	}

	command := os.Args[1]
	args := os.Args[2:]

	if err := database.RunGoose(
		db,
		cfg,
		command,
		args...,
	); err != nil {
		log.Error(
			"goose migration failed",
			"error",
			err,
		)
		return
	}
}
