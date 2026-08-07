package repository

import (
	"context"
	"dims-be/internal/helper"
	"log/slog"
	"time"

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

	r.repo.Logger.Debug(
		"creating app user",
		slog.String("repository", "AppUser"),
	)

	create := r.repo.Ent.AppUser.Create()

	create.SetIsActive(user.IsActive)
	create.SetCreatedAt(time.Now())
	create.SetFullname(user.Fullname)

	if user.CreatedBy != nil {
		create.SetCreatedBy(*user.CreatedBy)
	} else {
		create.SetCreatedBy("SYSTEM")
	}

	if user.Password != nil {
		create.SetPassword(helper.SHA256(*user.Password))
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

	result, err := create.Save(ctx)
	if err != nil {
		r.repo.Logger.Error(
			"failed creating app user",
			slog.String("repository", "AppUser"),
			slog.Any("error", err),
		)

		return nil, err
	}

	r.repo.Logger.Debug(
		"app user created",
		slog.String("repository", "AppUser"),
		slog.Int64("id", result.ID),
	)

	return result, nil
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
	r.repo.Logger.Debug(
		"repository: updating app user",
		slog.Int64("id", id),
	)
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
		update.SetPassword(helper.SHA256(*user.Password))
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

	result, err := update.Save(ctx)
	if err != nil {
		r.repo.Logger.Error(
			"repository: failed updating app user",
			slog.Int64("id", id),
			slog.Any("error", err),
		)

		return nil, err
	}

	r.repo.Logger.Debug(
		"repository: app user updated",
		slog.Int64("id", result.ID),
	)

	return result, nil
}

//
// -----------------------------------------------------------------------------
// Delete
// -----------------------------------------------------------------------------

func (r *AppUserRepository) Delete(
	ctx context.Context,
	id int64,
) error {

	r.repo.Logger.Debug(
		"repository: deleting app user",
		slog.Int64("id", id),
	)

	err := r.repo.Ent.AppUser.
		DeleteOneID(id).
		Exec(ctx)

	if err != nil {
		r.repo.Logger.Error(
			"repository: failed deleting app user",
			slog.Int64("id", id),
			slog.Any("error", err),
		)

		return err
	}

	r.repo.Logger.Debug(
		"repository: app user deleted",
		slog.Int64("id", id),
	)

	return nil
}

//
// -----------------------------------------------------------------------------
// Find
// -----------------------------------------------------------------------------

func (r *AppUserRepository) FindByID(
	ctx context.Context,
	id int64,
) (*ent.AppUser, error) {

	r.repo.Logger.Debug(
		"repository: finding app user by id",
		slog.Int64("id", id),
	)

	user, err := r.repo.Ent.AppUser.
		Query().
		Where(appuser.IDEQ(id)).
		Only(ctx)

	if err != nil {
		r.repo.Logger.Error(
			"repository: failed finding app user by id",
			slog.Int64("id", id),
			slog.Any("error", err),
		)

		return nil, err
	}

	return user, nil
}

func (r *AppUserRepository) FindByEmail(
	ctx context.Context,
	email string,
) (*ent.AppUser, error) {

	r.repo.Logger.Debug(
		"repository: finding app user by email",
		slog.String("email", email),
	)

	user, err := r.repo.Ent.AppUser.
		Query().
		Where(
			appuser.EmailEQ(email),
			appuser.DeletedAtIsNil(),
		).
		Only(ctx)

	if err != nil {
		r.repo.Logger.Error(
			"repository: failed finding app user by email",
			slog.String("email", email),
			slog.Any("error", err),
		)

		return nil, err
	}

	return user, nil
}

func (r *AppUserRepository) FindByNIP(
	ctx context.Context,
	nip string,
) (*ent.AppUser, error) {

	r.repo.Logger.Debug(
		"repository: finding app user by nip",
		slog.String("nip", nip),
	)

	user, err := r.repo.Ent.AppUser.
		Query().
		Where(
			appuser.NipEQ(nip),
			appuser.DeletedAtIsNil(),
		).
		Only(ctx)

	if err != nil {
		r.repo.Logger.Error(
			"repository: failed finding app user by nip",
			slog.String("nip", nip),
			slog.Any("error", err),
		)

		return nil, err
	}

	return user, nil
}

//
// -----------------------------------------------------------------------------
// Exists
// -----------------------------------------------------------------------------

func (r *AppUserRepository) ExistsByID(
	ctx context.Context,
	id int64,
) (bool, error) {

	r.repo.Logger.Debug(
		"repository: checking app user exists by id",
		slog.Int64("id", id),
	)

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

	r.repo.Logger.Debug(
		"repository: checking app user exists by email",
		slog.String("email", email),
	)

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

	r.repo.Logger.Debug(
		"repository: checking app user exists by nip",
		slog.String("nip", nip),
	)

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
	r.repo.Logger.Debug(
		"repository: listing app users",
	)

	return r.repo.Ent.AppUser.
		Query().
		Where(appuser.DeletedAtIsNil()).
		Order(ent.Asc(appuser.FieldFullname)).
		All(ctx)
}

func (r *AppUserRepository) Count(
	ctx context.Context,
) (int, error) {
	r.repo.Logger.Debug(
		"repository: counting app users",
	)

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

	r.repo.Logger.Debug(
		"repository: finding active app users",
	)
	return r.repo.Ent.AppUser.
		Query().
		Where(
			appuser.IsActiveEQ(true),
			appuser.DeletedAtIsNil(),
		).
		Order(ent.Asc(appuser.FieldFullname)).
		All(ctx)
}
