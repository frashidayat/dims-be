package repository

import (
	"context"

	"gorm.io/gorm"
)

type TxFunc func(repo *Repository) error

func (r *Repository) WithTx(
	ctx context.Context,
	fn TxFunc,
) error {

	tx := r.DB.Begin()

	if tx.Error != nil {
		return tx.Error
	}

	defer func() {
		if v := recover(); v != nil {
			tx.Rollback()
			panic(v)
		}
	}()

	txRepo := r.clone(tx)

	if err := fn(txRepo); err != nil {
		tx.Rollback()
		return err
	}

	return tx.Commit().Error
}

func (r *Repository) clone(
	db *gorm.DB,
) *Repository {

	repo := &Repository{
		DB:     db,
		Logger: r.Logger,
		Mongo:  r.Mongo,
	}

	repo.AppUser = &AppUserRepository{
		repo: repo,
	}

	repo.AppRole = &AppRoleRepository{
		repo: repo,
	}

	repo.AppConfig = &AppConfigRepository{
		repo: repo,
	}

	repo.AppOrgDivision = &AppOrgDivisionRepository{
		repo: repo,
	}

	repo.AppOrgUnit = &AppOrgUnitRepository{
		repo: repo,
	}

	repo.AppPermission = &AppPermissionRepository{
		repo: repo,
	}

	repo.AppReference = &AppReferenceRepository{
		repo: repo,
	}

	return repo
}
