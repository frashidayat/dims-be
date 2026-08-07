package repository

import (
	"log/slog"

	"go.mongodb.org/mongo-driver/v2/mongo"
	"gorm.io/gorm"
)

type Repository struct {
	DB     *gorm.DB
	Logger *slog.Logger
	Mongo  *mongo.Client

	AppConfig      *AppConfigRepository
	AppOrgDivision *AppOrgDivisionRepository
	AppOrgUnit     *AppOrgUnitRepository
	AppPermission  *AppPermissionRepository
	AppReference   *AppReferenceRepository
	AppRole        *AppRoleRepository
	AppUser        *AppUserRepository
}

func New(
	db *gorm.DB,
	logger *slog.Logger,
	mongo *mongo.Client,
) *Repository {

	r := &Repository{
		DB:     db,
		Logger: logger,
		Mongo:  mongo,
	}

	r.AppUser = &AppUserRepository{
		repo: r,
	}

	r.AppRole = &AppRoleRepository{
		repo: r,
	}

	r.AppConfig = &AppConfigRepository{
		repo: r,
	}

	r.AppOrgDivision = &AppOrgDivisionRepository{
		repo: r,
	}

	r.AppOrgUnit = &AppOrgUnitRepository{
		repo: r,
	}

	r.AppPermission = &AppPermissionRepository{
		repo: r,
	}

	r.AppReference = &AppReferenceRepository{
		repo: r,
	}

	return r
}
