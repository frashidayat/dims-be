package repository

import (
	"context"

	"dims-be/ent"
	"dims-be/ent/appuser"
)

type AppUserRepository struct {
	repo *Repository
}

//
// -----------------------------------------------------------------------------
// Create
// -----------------------------------------------------------------------------

func (r *AppUserRepository) Create(
	ctx context.Context,
	user *ent.AppUser,
) (*ent.AppUser, error) {
	panic("not implemented")
}

//
// -----------------------------------------------------------------------------
// Update
// -----------------------------------------------------------------------------

func (r *AppUserRepository) Update(
	ctx context.Context,
	id int64,
	user *ent.AppUser,
) (*ent.AppUser, error) {
	panic("not implemented")
}

//
// -----------------------------------------------------------------------------
// Delete
// -----------------------------------------------------------------------------

func (r *AppUserRepository) Delete(
	ctx context.Context,
	id int64,
) error {
	panic("not implemented")
}

//
// -----------------------------------------------------------------------------
// Find
// -----------------------------------------------------------------------------

func (r *AppUserRepository) FindByID(
	ctx context.Context,
	id int64,
) (*ent.AppUser, error) {
	panic("not implemented")
}

func (r *AppUserRepository) FindByEmail(
	ctx context.Context,
	email string,
) (*ent.AppUser, error) {
	panic("not implemented")
}

func (r *AppUserRepository) FindByNIP(
	ctx context.Context,
	nip string,
) (*ent.AppUser, error) {
	panic("not implemented")
}

//
// -----------------------------------------------------------------------------
// Exists
// -----------------------------------------------------------------------------

func (r *AppUserRepository) ExistsByID(
	ctx context.Context,
	id int64,
) (bool, error) {
	panic("not implemented")
}

func (r *AppUserRepository) ExistsByEmail(
	ctx context.Context,
	email string,
) (bool, error) {
	panic("not implemented")
}

func (r *AppUserRepository) ExistsByNIP(
	ctx context.Context,
	nip string,
) (bool, error) {
	panic("not implemented")
}

//
// -----------------------------------------------------------------------------
// List
// -----------------------------------------------------------------------------

func (r *AppUserRepository) List(
	ctx context.Context,
) ([]*ent.AppUser, error) {
	panic("not implemented")
}

func (r *AppUserRepository) Count(
	ctx context.Context,
) (int, error) {
	panic("not implemented")
}

//
// -----------------------------------------------------------------------------
// Custom Query
// -----------------------------------------------------------------------------

func (r *AppUserRepository) FindActive(
	ctx context.Context,
) ([]*ent.AppUser, error) {
	return r.repo.Ent.AppUser.
		Query().
		Where(appuser.DeletedAtIsNil()).
		All(ctx)
}
