package model

import "time"

type AppRolePermission struct {
	ID int64 `gorm:"column:role_permission_id;primaryKey;autoIncrement"`

	RoleID       int64 `gorm:"column:role_id"`
	PermissionID int64 `gorm:"column:permission_id"`

	CreatedAt time.Time `gorm:"column:created_at"`
	CreatedBy *string   `gorm:"column:created_by"`

	UpdatedAt *time.Time `gorm:"column:updated_at"`
	UpdatedBy *string    `gorm:"column:updated_by"`

	DeletedAt *time.Time `gorm:"column:deleted_at"`
	DeletedBy *string    `gorm:"column:deleted_by"`

	Role AppRole `gorm:"foreignKey:RoleID;references:RoleID"`

	Permission AppPermission `gorm:"foreignKey:PermissionID;references:PermissionID"`
}

func (AppRolePermission) TableName() string {
	return "app_role_permission"
}
