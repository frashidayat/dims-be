package services

import (
	"context"
	"dims-be/internal/repository"

	"dims-be/ent"
	"dims-be/internal/dto"
)

type AppUserService interface {
	Create(
		ctx context.Context,
		req dto.CreateAppUserRequest,
	) (*ent.AppUser, error)

	Update(
		ctx context.Context,
		id int64,
		req dto.UpdateAppUserRequest,
	) (*ent.AppUser, error)

	Delete(
		ctx context.Context,
		id int64,
	) error

	FindByID(
		ctx context.Context,
		id int64,
	) (*ent.AppUser, error)

	FindByEmail(
		ctx context.Context,
		email string,
	) (*ent.AppUser, error)

	FindByNIP(
		ctx context.Context,
		nip string,
	) (*ent.AppUser, error)

	List(
		ctx context.Context,
	) ([]*ent.AppUser, error)

	Count(
		ctx context.Context,
	) (int, error)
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

func (a *appUserService) Create(
	ctx context.Context,
	req dto.CreateAppUserRequest,
) (*ent.AppUser, error) {

	var result *ent.AppUser

	err := a.service.Repo.WithTx(ctx, func(repo *repository.Repository) error {

		user := &ent.AppUser{
			Email:    &req.Email,
			Fullname: req.Fullname,
			Password: &req.Password,
			Nip:      &req.NIP,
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

func (a *appUserService) Update(
	ctx context.Context,
	id int64,
	req dto.UpdateAppUserRequest,
) (*ent.AppUser, error) {

	user := &ent.AppUser{}

	if req.Email != nil {
		user.Email = req.Email
	}

	if req.NIP != nil {
		user.Nip = req.NIP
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

func (a *appUserService) Delete(
	ctx context.Context,
	id int64,
) error {

	return a.service.Repo.AppUser.Delete(
		ctx,
		id,
	)
}

func (a *appUserService) FindByID(
	ctx context.Context,
	id int64,
) (*ent.AppUser, error) {

	return a.service.Repo.AppUser.FindByID(
		ctx,
		id,
	)
}

func (a *appUserService) FindByEmail(
	ctx context.Context,
	email string,
) (*ent.AppUser, error) {

	return a.service.Repo.AppUser.FindByEmail(
		ctx,
		email,
	)
}

func (a *appUserService) FindByNIP(
	ctx context.Context,
	nip string,
) (*ent.AppUser, error) {

	return a.service.Repo.AppUser.FindByNIP(
		ctx,
		nip,
	)
}

func (a *appUserService) List(
	ctx context.Context,
) ([]*ent.AppUser, error) {

	return a.service.Repo.AppUser.List(
		ctx,
	)
}

func (a *appUserService) Count(
	ctx context.Context,
) (int, error) {

	return a.service.Repo.AppUser.Count(
		ctx,
	)
}
