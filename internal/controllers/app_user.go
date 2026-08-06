package controllers

import (
	"dims-be/internal/dto"
	"dims-be/internal/response"
	"strconv"

	"github.com/gofiber/fiber/v2"
)

type AppUserController interface {
	Create(c *fiber.Ctx) error
	Update(c *fiber.Ctx) error
	Delete(c *fiber.Ctx) error
	FindByID(c *fiber.Ctx) error
	FindByEmail(c *fiber.Ctx) error
	FindByNIP(c *fiber.Ctx) error
	List(c *fiber.Ctx) error
	Count(c *fiber.Ctx) error
}

type appUserController struct {
	controller *Controller
}

func NewAppUserController(
	controller *Controller,
) AppUserController {
	return &appUserController{
		controller: controller,
	}
}

func (a *appUserController) Create(
	c *fiber.Ctx,
) error {

	var req dto.CreateAppUserRequest

	if err := c.BodyParser(&req); err != nil {
		return response.BadRequest(c, "invalid request body")
	}

	user, err := a.controller.Service.AppUser.Create(
		c.Context(),
		req,
	)

	if err != nil {
		return response.InternalServerError(c, err)
	}

	return response.Created(c, user)
}

func (a *appUserController) Update(
	c *fiber.Ctx,
) error {

	id, err := strconv.ParseInt(c.Params("id"), 10, 64)
	if err != nil {
		return response.BadRequest(c, "invalid id")
	}

	var req dto.UpdateAppUserRequest

	if err := c.BodyParser(&req); err != nil {
		return response.BadRequest(c, "invalid request body")
	}

	user, err := a.controller.Service.AppUser.Update(
		c.Context(),
		id,
		req,
	)

	if err != nil {
		return response.InternalServerError(c, err)
	}

	if user == nil {
		return response.NotFound(c, "user not found")
	}

	return response.OK(c, user)
}

func (a *appUserController) Delete(
	c *fiber.Ctx,
) error {

	id, err := strconv.ParseInt(c.Params("id"), 10, 64)
	if err != nil {
		return response.BadRequest(c, "invalid id")
	}

	err = a.controller.Service.AppUser.Delete(
		c.Context(),
		id,
	)

	if err != nil {
		return response.InternalServerError(c, err)
	}

	return response.NoContent(c)
}

func (a *appUserController) FindByID(c *fiber.Ctx) error {
	id, err := strconv.ParseInt(c.Params("id"), 10, 64)
	if err != nil {
		return response.BadRequest(c, "invalid id")
	}

	user, err := a.controller.Service.AppUser.FindByID(
		c.Context(),
		id,
	)

	if err != nil {
		return response.InternalServerError(c, err)
	}

	if user == nil {
		return response.NotFound(c, "user not found")
	}

	return response.OK(c, user)
}

func (a *appUserController) FindByEmail(c *fiber.Ctx) error {
	email := c.Params("email")

	user, err := a.controller.Service.AppUser.FindByEmail(
		c.Context(),
		email,
	)

	if err != nil {
		return response.InternalServerError(c, err)
	}

	if user == nil {
		return response.NotFound(c, "user not found")
	}

	return response.OK(c, user)
}

func (a *appUserController) FindByNIP(c *fiber.Ctx) error {
	nip := c.Params("nip")

	user, err := a.controller.Service.AppUser.FindByNIP(
		c.Context(),
		nip,
	)

	if err != nil {
		return response.InternalServerError(c, err)
	}

	if user == nil {
		return response.NotFound(c, "user not found")
	}

	return response.OK(c, user)
}

func (a *appUserController) List(
	c *fiber.Ctx,
) error {

	users, err := a.controller.Service.AppUser.List(
		c.Context(),
	)

	if err != nil {
		return response.InternalServerError(c, err)
	}

	return response.OK(c, users)
}

func (a *appUserController) Count(c *fiber.Ctx) error {
	count, err := a.controller.Service.AppUser.Count(
		c.Context(),
	)

	if err != nil {
		return response.InternalServerError(c, err)
	}

	return response.OK(c, fiber.Map{
		"count": count,
	})
}
