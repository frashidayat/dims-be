package main

import (
	"os"
	"os/signal"
	"syscall"

	"dims-be/internal/app"
)

func main() {
	application, err := app.New()
	if err != nil {
		panic(err)
	}

	defer func() {
		if err := application.Close(); err != nil {
			application.Logger.Error("failed to close application", "error", err)
		}
	}()

	application.Logger.Info(
		"starting server",
		"name", application.Config.App.Name,
		"address", application.Address(),
	)

	go func() {
		if err := application.Fiber.Listen(application.Address()); err != nil {
			application.Logger.Error("server stopped", "error", err)
		}
	}()

	quit := make(chan os.Signal, 1)
	signal.Notify(quit, os.Interrupt, syscall.SIGTERM)

	<-quit

	application.Logger.Info("shutting down server")

	if err := application.Fiber.Shutdown(); err != nil {
		application.Logger.Error("failed to shutdown fiber", "error", err)
	}
}
