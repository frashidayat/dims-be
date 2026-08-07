package repository

import (
	"context"
	"log/slog"
	"time"

	"dims-be/internal/helper"
	"dims-be/internal/model"
)

type AppUserRepository struct {
	repo *Repository
}

// -----------------------------------------------------------------------------
// Create
// -----------------------------------------------------------------------------

func (r *AppUserRepository) Create(
	ctx context.Context,
	user *model.AppUser,
) (*model.AppUser, error) {

	r.repo.Logger.Debug(
		"creating app user",
		slog.String("repository", "AppUser"),
	)

	if user.CreatedAt.IsZero() {
		user.CreatedAt = time.Now()
	}

	if user.CreatedBy == nil {
		system := "SYSTEM"
		user.CreatedBy = &system
	}

	if user.Password != nil {
		password := helper.SHA256(*user.Password)
		user.Password = &password
	}

	err := r.repo.DB.
		WithContext(ctx).
		Omit("UpdatedAt").
		Create(user).
		Error

	if err != nil {

		r.repo.Logger.Error(
			"failed creating app user",
			slog.Any("error", err),
		)

		return nil, err
	}

	return user, nil
}

// -----------------------------------------------------------------------------
// Update
// -----------------------------------------------------------------------------

func (r *AppUserRepository) Update(
	ctx context.Context,
	id int64,
	user *model.AppUser,
) (*model.AppUser, error) {

	r.repo.Logger.Debug(
		"updating app user",
		slog.Int64("id", id),
	)

	if user.Password != nil {

		password := helper.SHA256(*user.Password)
		user.Password = &password

	}

	now := time.Now()
	user.UpdatedAt = &now

	if user.UpdatedBy == nil {
		system := "SYSTEM"
		user.UpdatedBy = &system
	}

	err := r.repo.DB.
		WithContext(ctx).
		Model(&model.AppUser{}).
		Where("user_id = ?", id).
		Updates(user).
		Error

	if err != nil {

		r.repo.Logger.Error(
			"failed updating app user",
			slog.Any("error", err),
		)

		return nil, err
	}

	return r.FindByID(ctx, id)
}

// -----------------------------------------------------------------------------
// Delete
// -----------------------------------------------------------------------------

func (r *AppUserRepository) Delete(
	ctx context.Context,
	id int64,
) error {

	r.repo.Logger.Debug(
		"deleting app user",
		slog.Int64("id", id),
	)

	// soft delete
	now := time.Now()

	err := r.repo.DB.
		WithContext(ctx).
		Model(&model.AppUser{}).
		Where("user_id = ?", id).
		Updates(map[string]interface{}{
			"deleted_at": now,
			"deleted_by": "SYSTEM",
		}).
		Error

	return err
}

// -----------------------------------------------------------------------------
// Find
// -----------------------------------------------------------------------------

func (r *AppUserRepository) FindByID(
	ctx context.Context,
	id int64,
) (*model.AppUser, error) {

	var user model.AppUser

	err := r.repo.DB.
		WithContext(ctx).
		Preload("OrgUnit").
		Preload("OrgDivision").
		Preload("UserRoles").
		Preload("UserRoles.Role").
		First(&user, "user_id = ? AND deleted_at IS NULL", id).
		Error

	if err != nil {
		return nil, err
	}

	return &user, nil
}

func (r *AppUserRepository) FindByEmail(
	ctx context.Context,
	email string,
) (*model.AppUser, error) {

	var user model.AppUser

	err := r.repo.DB.
		WithContext(ctx).
		Where(
			"email = ? AND deleted_at IS NULL",
			email,
		).
		Preload("OrgUnit").
		Preload("OrgDivision").
		Preload("UserRoles").
		Preload("UserRoles.Role").
		First(&user).
		Error

	if err != nil {
		return nil, err
	}

	return &user, nil
}

func (r *AppUserRepository) FindByNIP(
	ctx context.Context,
	nip string,
) (*model.AppUser, error) {

	var user model.AppUser

	err := r.repo.DB.
		WithContext(ctx).
		Where(
			"nip = ? AND deleted_at IS NULL",
			nip,
		).
		Preload("OrgUnit").
		Preload("OrgDivision").
		Preload("UserRoles").
		Preload("UserRoles.Role").
		First(&user).
		Error

	if err != nil {
		return nil, err
	}

	return &user, nil
}

// -----------------------------------------------------------------------------
// Exists
// -----------------------------------------------------------------------------

func (r *AppUserRepository) ExistsByID(
	ctx context.Context,
	id int64,
) (bool, error) {

	var count int64

	err := r.repo.DB.
		WithContext(ctx).
		Model(&model.AppUser{}).
		Where(
			"user_id = ? AND deleted_at IS NULL",
			id,
		).
		Count(&count).
		Error

	return count > 0, err
}

func (r *AppUserRepository) ExistsByEmail(
	ctx context.Context,
	email string,
) (bool, error) {

	var count int64

	err := r.repo.DB.
		WithContext(ctx).
		Model(&model.AppUser{}).
		Where(
			"email = ? AND deleted_at IS NULL",
			email,
		).
		Count(&count).
		Error

	return count > 0, err
}

func (r *AppUserRepository) ExistsByNIP(
	ctx context.Context,
	nip string,
) (bool, error) {

	var count int64

	err := r.repo.DB.
		WithContext(ctx).
		Model(&model.AppUser{}).
		Where(
			"nip = ? AND deleted_at IS NULL",
			nip,
		).
		Count(&count).
		Error

	return count > 0, err
}

// -----------------------------------------------------------------------------
// List
// -----------------------------------------------------------------------------

func (r *AppUserRepository) List(
	ctx context.Context,
) ([]*model.AppUser, error) {

	var users []*model.AppUser

	err := r.repo.DB.
		WithContext(ctx).
		Where(
			"deleted_at IS NULL",
		).
		Order(
			"fullname ASC",
		).
		Preload("OrgUnit").
		Preload("OrgDivision").
		Preload("UserRoles").
		Preload("UserRoles.Role").
		Find(&users).
		Error

	return users, err
}

func (r *AppUserRepository) Count(
	ctx context.Context,
) (int64, error) {

	var count int64

	err := r.repo.DB.
		WithContext(ctx).
		Model(&model.AppUser{}).
		Where("deleted_at IS NULL").
		Count(&count).
		Error

	return count, err
}

// -----------------------------------------------------------------------------
// Custom Query
// -----------------------------------------------------------------------------

func (r *AppUserRepository) FindActive(
	ctx context.Context,
) ([]*model.AppUser, error) {

	var users []*model.AppUser

	err := r.repo.DB.
		WithContext(ctx).
		Where(
			"is_active = ? AND deleted_at IS NULL",
			true,
		).
		Order(
			"fullname ASC",
		).
		Preload("OrgUnit").
		Preload("OrgDivision").
		Preload("UserRoles").
		Preload("UserRoles.Role").
		Find(&users).
		Error

	return users, err
}
