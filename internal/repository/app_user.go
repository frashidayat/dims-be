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

	create := r.repo.Ent.AppUser.Create()

	create.SetIsActive(user.IsActive)
	create.SetCreatedAt(user.CreatedAt)
	create.SetFullname(user.Fullname)

	if user.CreatedBy != nil {
		create.SetCreatedBy(*user.CreatedBy)
	}

	if user.Password != nil {
		create.SetPassword(*user.Password)
	}

	if user.Email != nil {
		create.SetEmail(*user.Email)
	}

	if user.Nip != nil {
		create.SetNip(*user.Nip)
	}

	if user.OrgUnitID != nil {
		create.SetOrgUnitID(*user.OrgUnitID)
	}

	if user.OrgDivisionID != nil {
		create.SetOrgDivisionID(*user.OrgDivisionID)
	}

	return create.Save(ctx)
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

	update := r.repo.Ent.AppUser.UpdateOneID(id)

	update.SetIsActive(user.IsActive)
	update.SetFullname(user.Fullname)

	if user.UpdatedAt != nil {
		update.SetUpdatedAt(*user.UpdatedAt)
	}

	if user.UpdatedBy != nil {
		update.SetUpdatedBy(*user.UpdatedBy)
	}

	if user.Password != nil {
		update.SetPassword(*user.Password)
	} else {
		update.ClearPassword()
	}

	if user.Email != nil {
		update.SetEmail(*user.Email)
	} else {
		update.ClearEmail()
	}

	if user.Nip != nil {
		update.SetNip(*user.Nip)
	} else {
		update.ClearNip()
	}

	if user.OrgUnitID != nil {
		update.SetOrgUnitID(*user.OrgUnitID)
	} else {
		update.ClearOrgUnit()
	}

	if user.OrgDivisionID != nil {
		update.SetOrgDivisionID(*user.OrgDivisionID)
	} else {
		update.ClearOrgDivision()
	}

	return update.Save(ctx)
}

//
// -----------------------------------------------------------------------------
// Delete
// -----------------------------------------------------------------------------

func (r *AppUserRepository) Delete(
	ctx context.Context,
	id int64,
) error {

	return r.repo.Ent.AppUser.
		DeleteOneID(id).
		Exec(ctx)
}

//
// -----------------------------------------------------------------------------
// Find
// -----------------------------------------------------------------------------

func (r *AppUserRepository) FindByID(
	ctx context.Context,
	id int64,
) (*ent.AppUser, error) {

	return r.repo.Ent.AppUser.
		Query().
		Where(appuser.IDEQ(id)).
		Only(ctx)
}

func (r *AppUserRepository) FindByEmail(
	ctx context.Context,
	email string,
) (*ent.AppUser, error) {

	return r.repo.Ent.AppUser.
		Query().
		Where(
			appuser.EmailEQ(email),
			appuser.DeletedAtIsNil(),
		).
		Only(ctx)
}

func (r *AppUserRepository) FindByNIP(
	ctx context.Context,
	nip string,
) (*ent.AppUser, error) {

	return r.repo.Ent.AppUser.
		Query().
		Where(
			appuser.NipEQ(nip),
			appuser.DeletedAtIsNil(),
		).
		Only(ctx)
}

//
// -----------------------------------------------------------------------------
// Exists
// -----------------------------------------------------------------------------

func (r *AppUserRepository) ExistsByID(
	ctx context.Context,
	id int64,
) (bool, error) {

	return r.repo.Ent.AppUser.
		Query().
		Where(
			appuser.IDEQ(id),
			appuser.DeletedAtIsNil(),
		).
		Exist(ctx)
}

func (r *AppUserRepository) ExistsByEmail(
	ctx context.Context,
	email string,
) (bool, error) {

	return r.repo.Ent.AppUser.
		Query().
		Where(
			appuser.EmailEQ(email),
			appuser.DeletedAtIsNil(),
		).
		Exist(ctx)
}

func (r *AppUserRepository) ExistsByNIP(
	ctx context.Context,
	nip string,
) (bool, error) {

	return r.repo.Ent.AppUser.
		Query().
		Where(
			appuser.NipEQ(nip),
			appuser.DeletedAtIsNil(),
		).
		Exist(ctx)
}

//
// -----------------------------------------------------------------------------
// List
// -----------------------------------------------------------------------------

func (r *AppUserRepository) List(
	ctx context.Context,
) ([]*ent.AppUser, error) {

	return r.repo.Ent.AppUser.
		Query().
		Where(appuser.DeletedAtIsNil()).
		Order(ent.Asc(appuser.FieldFullname)).
		All(ctx)
}

func (r *AppUserRepository) Count(
	ctx context.Context,
) (int, error) {

	return r.repo.Ent.AppUser.
		Query().
		Where(appuser.DeletedAtIsNil()).
		Count(ctx)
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
		Where(
			appuser.IsActiveEQ(true),
			appuser.DeletedAtIsNil(),
		).
		Order(ent.Asc(appuser.FieldFullname)).
		All(ctx)
}
