package repository

import (
	"log/slog"

	"dims-be/ent"
)

type Repository struct {
	Ent    *ent.Client
	Logger *slog.Logger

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
) *Repository {

	r := &Repository{
		Ent:    client,
		Logger: logger,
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
