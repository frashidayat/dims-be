package model

import "time"

type AppPermission struct {
	PermissionID int64 `gorm:"column:permission_id;primaryKey;autoIncrement"`

	PermissionCode string `gorm:"column:permission_code;size:100;uniqueIndex;not null"`
	PermissionName string `gorm:"column:permission_name;size:255;not null"`

	ModuleCode  *string `gorm:"column:module_code;size:100"`
	Description *string `gorm:"column:description;type:text"`

	CreatedAt time.Time `gorm:"column:created_at"`
	CreatedBy *string   `gorm:"column:created_by"`

	UpdatedAt *time.Time `gorm:"column:updated_at"`
	UpdatedBy *string    `gorm:"column:updated_by"`

	DeletedAt *time.Time `gorm:"column:deleted_at"`
	DeletedBy *string    `gorm:"column:deleted_by"`

	// Relation
	RolePermissions []AppRolePermission `gorm:"foreignKey:PermissionID;references:PermissionID"`
}

func (AppPermission) TableName() string {
	return "app_permission"
}
