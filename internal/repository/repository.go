package repository

import (
	"log/slog"

	"dims-be/ent"

	"go.mongodb.org/mongo-driver/v2/mongo"
)

type Repository struct {
	Ent    *ent.Client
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
	client *ent.Client,
	logger *slog.Logger,
	mongo *mongo.Client,
) *Repository {

	r := &Repository{
		Ent:    client,
		Logger: logger,
		Mongo:  mongo,
	}

	r.AppUser = &AppUserRepository{repo: r}
	r.AppRole = &AppRoleRepository{repo: r}
	r.AppConfig = &AppConfigRepository{repo: r}
	r.AppOrgDivision = &AppOrgDivisionRepository{repo: r}
	r.AppOrgUnit = &AppOrgUnitRepository{repo: r}
	r.AppPermission = &AppPermissionRepository{repo: r}
	r.AppReference = &AppReferenceRepository{repo: r}

	return r
}
