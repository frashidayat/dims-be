package model

import "time"

type AppRole struct {
	RoleID int64 `gorm:"column:role_id;primaryKey;autoIncrement"`

	Code string `gorm:"column:code;size:50;unique;not null"`
	Name string `gorm:"column:name;size:255;not null"`

	IsActive bool `gorm:"column:is_active;not null"`

	CreatedAt time.Time `gorm:"column:created_at"`
	CreatedBy *string   `gorm:"column:created_by"`

	UpdatedAt *time.Time `gorm:"column:updated_at"`
	UpdatedBy *string    `gorm:"column:updated_by"`

	DeletedAt *time.Time `gorm:"column:deleted_at"`
	DeletedBy *string    `gorm:"column:deleted_by"`

	RolePermissions []AppRolePermission `gorm:"foreignKey:RoleID;references:RoleID"`

	UserRoles []AppUserRole `gorm:"foreignKey:RoleID;references:RoleID"`
}

func (AppRole) TableName() string {
	return "app_role"
}
