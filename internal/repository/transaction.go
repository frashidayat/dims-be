package repository

import (
	"context"

	"dims-be/ent"
)

type TxFunc func(repo *Repository) error

func (r *Repository) WithTx(ctx context.Context, fn TxFunc) error {
	tx, err := r.Ent.Tx(ctx)
	if err != nil {
		return err
	}

	txRepo := r.clone(tx)

	defer func() {
		if v := recover(); v != nil {
			_ = tx.Rollback()
			panic(v)
		}
	}()

	if err := fn(txRepo); err != nil {
		_ = tx.Rollback()
		return err
	}

	return tx.Commit()
}

func (r *Repository) clone(tx *ent.Tx) *Repository {
	client := tx.Client()

	repo := &Repository{
		Ent:    client,
		Logger: r.Logger,
	}

	repo.AppUser = &AppUserRepository{repo: repo}
	repo.AppRole = &AppRoleRepository{repo: repo}
	repo.AppConfig = &AppConfigRepository{repo: repo}
	repo.AppOrgDivision = &AppOrgDivisionRepository{repo: repo}
	repo.AppOrgUnit = &AppOrgUnitRepository{repo: repo}
	repo.AppPermission = &AppPermissionRepository{repo: repo}
	repo.AppReference = &AppReferenceRepository{repo: repo}

	return repo
}
