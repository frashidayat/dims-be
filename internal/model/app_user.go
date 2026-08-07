package model

import "time"

type AppUser struct {
	UserID int64 `gorm:"column:user_id;primaryKey;autoIncrement"`

	NIP      *string `gorm:"column:nip"`
	Fullname string  `gorm:"column:fullname;not null"`

	Password *string `gorm:"column:password"`
	Email    *string `gorm:"column:email"`

	OrgUnitID     *int64 `gorm:"column:org_unit_id"`
	OrgDivisionID *int64 `gorm:"column:org_division_id"`

	IsActive bool `gorm:"column:is_active;not null"`

	CreatedAt time.Time  `gorm:"column:created_at"`
	CreatedBy *string    `gorm:"column:created_by"`
	UpdatedAt *time.Time `gorm:"column:updated_at"`
	UpdatedBy *string    `gorm:"column:updated_by"`

	DeletedAt *time.Time `gorm:"column:deleted_at"`
	DeletedBy *string    `gorm:"column:deleted_by"`

	// Relations
	OrgUnit     *AppOrgUnit     `gorm:"foreignKey:OrgUnitID;references:OrgUnitID"`
	OrgDivision *AppOrgDivision `gorm:"foreignKey:OrgDivisionID;references:OrgDivisionID"`

	UserRoles []AppUserRole `gorm:"foreignKey:UserID;references:UserID"`
}

func (AppUser) TableName() string {
	return "app_user"
}
