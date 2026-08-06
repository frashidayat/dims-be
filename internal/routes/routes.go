package routes

import (
	"github.com/gofiber/fiber/v2"

	"dims-be/internal/controllers"
)

func Register(
	app *fiber.App,
	controller *controllers.Controller,
) {
	// Root routes
	app.Get("/", func(c *fiber.Ctx) error {
		return c.JSON(fiber.Map{
			"message": "Server is running",
		})
	})

	app.Get("/health", func(c *fiber.Ctx) error {
		return c.JSON(fiber.Map{
			"status": "UP",
		})
	})

	// API v1
	api := app.Group("/api")
	v1 := api.Group("/v1")

	RegisterAppUserRoutes(v1, controller)
}
