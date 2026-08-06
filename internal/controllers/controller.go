package controllers

import (
	"log/slog"

	"dims-be/internal/services"
)

type Controller struct {
	Logger  *slog.Logger
	Service *services.Service

	AppUser AppUserController
}

func New(
	logger *slog.Logger,
	service *services.Service,
) *Controller {

	controller := &Controller{
		Logger:  logger,
		Service: service,
	}

	controller.AppUser = NewAppUserController(controller)

	return controller
}
