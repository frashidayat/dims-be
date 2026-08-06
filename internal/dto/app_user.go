package dto

import "time"

//
// -----------------------------------------------------------------------------
// Create Request
// -----------------------------------------------------------------------------

type CreateAppUserRequest struct {
	Fullname string `json:"fullname" validate:"required,max=255"`

	Email string `json:"email" validate:"required,email,max=255"`

	Password string `json:"password" validate:"required,min=8,max=255"`

	NIP string `json:"nip" validate:"required,max=30"`

	OrgUnitID *int64 `json:"org_unit_id" validate:"omitempty,gt=0"`

	OrgDivisionID *int64 `json:"org_division_id" validate:"omitempty,gt=0"`
}

//
// -----------------------------------------------------------------------------
// Update Request
// -----------------------------------------------------------------------------

type UpdateAppUserRequest struct {
	IsActive *bool `json:"is_active" validate:"omitempty"`

	UpdatedBy *string `json:"updated_by,omitempty" validate:"omitempty,max=255"`

	NIP *string `json:"nip,omitempty" validate:"omitempty,max=30"`

	Fullname *string `json:"fullname,omitempty" validate:"omitempty,max=255"`

	Password *string `json:"password,omitempty" validate:"omitempty,min=8,max=255"`

	Email *string `json:"email,omitempty" validate:"omitempty,email,max=255"`

	OrgUnitID *int64 `json:"org_unit_id,omitempty" validate:"omitempty,gt=0"`

	OrgDivisionID *int64 `json:"org_division_id,omitempty" validate:"omitempty,gt=0"`
}

//
// -----------------------------------------------------------------------------
// Detail Response
// -----------------------------------------------------------------------------

type AppUserResponse struct {
	ID int64 `json:"id"`

	IsActive bool `json:"is_active"`

	CreatedAt time.Time `json:"created_at"`

	CreatedBy *string `json:"created_by,omitempty"`

	UpdatedAt *time.Time `json:"updated_at,omitempty"`

	UpdatedBy *string `json:"updated_by,omitempty"`

	DeletedAt *time.Time `json:"deleted_at,omitempty"`

	DeletedBy *string `json:"deleted_by,omitempty"`

	NIP *string `json:"nip,omitempty"`

	Fullname string `json:"fullname"`

	Email *string `json:"email,omitempty"`

	OrgUnitID *int64 `json:"org_unit_id,omitempty"`

	OrgDivisionID *int64 `json:"org_division_id,omitempty"`
}

//
// -----------------------------------------------------------------------------
// List Response
// -----------------------------------------------------------------------------

type AppUserListResponse struct {
	ID int64 `json:"id"`

	Fullname string `json:"fullname"`

	NIP *string `json:"nip,omitempty"`

	Email *string `json:"email,omitempty"`

	IsActive bool `json:"is_active"`
}
