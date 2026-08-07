package model

import "time"

type AppUserRole struct {
	UserID int64 `gorm:"column:user_id;primaryKey"`
	RoleID int64 `gorm:"column:role_id;primaryKey"`

	ScopeType string `gorm:"column:scope_type;size:30;primaryKey"`

	EffectiveStartDate time.Time  `gorm:"column:effective_start_date;primaryKey"`
	EffectiveEndDate   *time.Time `gorm:"column:effective_end_date"`

	CreatedAt time.Time `gorm:"column:created_at"`
	CreatedBy *string   `gorm:"column:created_by"`

	UpdatedAt *time.Time `gorm:"column:updated_at"`
	UpdatedBy *string    `gorm:"column:updated_by"`

	DeletedAt *time.Time `gorm:"column:deleted_at"`
	DeletedBy *string    `gorm:"column:deleted_by"`

	User *AppUser `gorm:"foreignKey:UserID;references:UserID"`
	Role *AppRole `gorm:"foreignKey:RoleID;references:RoleID"`
}

func (AppUserRole) TableName() string {
	return "app_user_role"
}
