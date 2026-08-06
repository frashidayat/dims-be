package services

import (
	"dims-be/internal/validator"
	"log/slog"

	"dims-be/internal/repository"
)

type Service struct {
	Logger    *slog.Logger
	Repo      *repository.Repository
	Validator *validator.Validator

	AppUser AppUserService
}

func New(
	repo *repository.Repository,
	logger *slog.Logger,
) *Service {

	s := &Service{
		Logger:    logger,
		Repo:      repo,
		Validator: validator.New(),
	}

	s.AppUser = NewAppUserService(s)

	return s
}
