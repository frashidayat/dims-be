package model

import "time"

type AppConfig struct {
	ConfigID int64 `gorm:"column:config_id;primaryKey;autoIncrement"`

	Type string `gorm:"column:type;size:50;not null;uniqueIndex:idx_config_type_code"`

	Code string `gorm:"column:code;size:50;not null;uniqueIndex:idx_config_type_code"`

	Label       *string `gorm:"column:label;size:255"`
	Value       *string `gorm:"column:value;type:text"`
	Description *string `gorm:"column:description;type:text"`

	OrderNo *int32 `gorm:"column:order_no"`

	CreatedAt time.Time `gorm:"column:created_at"`
	CreatedBy *string   `gorm:"column:created_by"`

	UpdatedAt *time.Time `gorm:"column:updated_at"`
	UpdatedBy *string    `gorm:"column:updated_by"`

	DeletedAt *time.Time `gorm:"column:deleted_at"`
	DeletedBy *string    `gorm:"column:deleted_by"`
}

func (AppConfig) TableName() string {
	return "app_config"
}
