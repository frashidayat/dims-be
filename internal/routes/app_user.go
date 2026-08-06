package routes

import (
	"github.com/gofiber/fiber/v2"

	"dims-be/internal/controllers"
)

func RegisterAppUserRoutes(
	router fiber.Router,
	controller *controllers.Controller,
) {

	users := router.Group("/users")

	users.Post("/", controller.AppUser.Create)

	users.Get("/", controller.AppUser.List)

	users.Get("/:id", controller.AppUser.FindByID)

	users.Put("/:id", controller.AppUser.Update)

	users.Delete("/:id", controller.AppUser.Delete)

	users.Get("/count", controller.AppUser.Count)
}
