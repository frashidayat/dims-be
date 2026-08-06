package response

import (
	"net/http"

	"github.com/gofiber/fiber/v2"
)

type Response struct {
	Success bool        `json:"success"`
	Message string      `json:"message,omitempty"`
	Data    interface{} `json:"data,omitempty"`
	Error   interface{} `json:"error,omitempty"`
}

func JSON(c *fiber.Ctx, status int, data interface{}) error {
	return c.Status(status).JSON(Response{
		Success: status < http.StatusBadRequest,
		Data:    data,
	})
}

func OK(c *fiber.Ctx, data interface{}) error {
	return JSON(c, http.StatusOK, data)
}

func Created(c *fiber.Ctx, data interface{}) error {
	return JSON(c, http.StatusCreated, data)
}

func NoContent(c *fiber.Ctx) error {
	return c.SendStatus(http.StatusNoContent)
}

func Error(c *fiber.Ctx, status int, message string) error {
	return c.Status(status).JSON(Response{
		Success: false,
		Message: message,
	})
}

func BadRequest(c *fiber.Ctx, message string) error {
	return Error(c, http.StatusBadRequest, message)
}

func Unauthorized(c *fiber.Ctx, message string) error {
	return Error(c, http.StatusUnauthorized, message)
}

func Forbidden(c *fiber.Ctx, message string) error {
	return Error(c, http.StatusForbidden, message)
}

func NotFound(c *fiber.Ctx, message string) error {
	return Error(c, http.StatusNotFound, message)
}

func Conflict(c *fiber.Ctx, message string) error {
	return Error(c, http.StatusConflict, message)
}

func InternalServerError(c *fiber.Ctx, err error) error {
	return Error(c, http.StatusInternalServerError, err.Error())
}
