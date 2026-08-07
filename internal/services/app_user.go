package services

import (
	"context"

	"dims-be/internal/dto"
	"dims-be/internal/model"
	"dims-be/internal/repository"
)

type AppUserService interface {
	Create(
		ctx context.Context,
		req dto.CreateAppUserRequest,
	) (*model.AppUser, error)

	Update(
		ctx context.Context,
		id int64,
		req dto.UpdateAppUserRequest,
	) (*model.AppUser, error)

	Delete(
		ctx context.Context,
		id int64,
	) error

	FindByID(
		ctx context.Context,
		id int64,
	) (*model.AppUser, error)

	FindByEmail(
		ctx context.Context,
		email string,
	) (*model.AppUser, error)

	FindByNIP(
		ctx context.Context,
		nip string,
	) (*model.AppUser, error)

	List(
		ctx context.Context,
	) ([]*model.AppUser, error)

	Count(
		ctx context.Context,
	) (int64, error)
}

type appUserService struct {
	service *Service
}

func NewAppUserService(
	service *Service,
) AppUserService {

	return &appUserService{
		service: service,
	}
}

// -----------------------------------------------------------------------------
// Create
// -----------------------------------------------------------------------------

func (a *appUserService) Create(
	ctx context.Context,
	req dto.CreateAppUserRequest,
) (*model.AppUser, error) {

	var result *model.AppUser

	err := a.service.Repo.WithTx(ctx, func(repo *repository.Repository) error {

		user := &model.AppUser{
			Email:    &req.Email,
			Fullname: req.Fullname,
			Password: &req.Password,
			NIP:      &req.NIP,
			IsActive: true,
		}

		if req.OrgUnitID != nil {
			user.OrgUnitID = req.OrgUnitID
		}

		if req.OrgDivisionID != nil {
			user.OrgDivisionID = req.OrgDivisionID
		}

		var err error

		result, err = repo.AppUser.Create(
			ctx,
			user,
		)

		if err != nil {
			return err
		}

		return nil
	})

	if err != nil {
		return nil, err
	}

	return result, nil
}

// -----------------------------------------------------------------------------
// Update
// -----------------------------------------------------------------------------

func (a *appUserService) Update(
	ctx context.Context,
	id int64,
	req dto.UpdateAppUserRequest,
) (*model.AppUser, error) {

	user := &model.AppUser{}

	if req.Email != nil {
		user.Email = req.Email
	}

	if req.NIP != nil {
		user.NIP = req.NIP
	}

	if req.Fullname != nil {
		user.Fullname = *req.Fullname
	}

	if req.Password != nil {
		user.Password = req.Password
	}

	if req.OrgUnitID != nil {
		user.OrgUnitID = req.OrgUnitID
	}

	if req.OrgDivisionID != nil {
		user.OrgDivisionID = req.OrgDivisionID
	}

	if req.IsActive != nil {
		user.IsActive = *req.IsActive
	}

	if req.UpdatedBy != nil {
		user.UpdatedBy = req.UpdatedBy
	}

	return a.service.Repo.AppUser.Update(
		ctx,
		id,
		user,
	)
}

// -----------------------------------------------------------------------------
// Delete
// -----------------------------------------------------------------------------

func (a *appUserService) Delete(
	ctx context.Context,
	id int64,
) error {

	return a.service.Repo.AppUser.Delete(
		ctx,
		id,
	)
}

// -----------------------------------------------------------------------------
// Find
// -----------------------------------------------------------------------------

func (a *appUserService) FindByID(
	ctx context.Context,
	id int64,
) (*model.AppUser, error) {

	return a.service.Repo.AppUser.FindByID(
		ctx,
		id,
	)
}

func (a *appUserService) FindByEmail(
	ctx context.Context,
	email string,
) (*model.AppUser, error) {

	return a.service.Repo.AppUser.FindByEmail(
		ctx,
		email,
	)
}

func (a *appUserService) FindByNIP(
	ctx context.Context,
	nip string,
) (*model.AppUser, error) {

	return a.service.Repo.AppUser.FindByNIP(
		ctx,
		nip,
	)
}

// -----------------------------------------------------------------------------
// List
// -----------------------------------------------------------------------------

func (a *appUserService) List(
	ctx context.Context,
) ([]*model.AppUser, error) {

	return a.service.Repo.AppUser.List(ctx)
}

// -----------------------------------------------------------------------------
// Count
// -----------------------------------------------------------------------------

func (a *appUserService) Count(
	ctx context.Context,
) (int64, error) {

	return a.service.Repo.AppUser.Count(
		ctx,
	)
}
