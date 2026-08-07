package model

import "time"

type AppOrgDivision struct {
	OrgDivisionID int64 `gorm:"column:org_division_id;primaryKey;autoIncrement"`

	Code string `gorm:"column:code;size:50;uniqueIndex;not null"`

	Shortname *string `gorm:"column:shortname;size:50"`

	Name string `gorm:"column:name;size:255;not null"`

	OrgUnitID int64 `gorm:"column:org_unit_id;not null"`

	IsActive bool `gorm:"column:is_active;not null"`

	CreatedAt time.Time `gorm:"column:created_at"`
	CreatedBy *string   `gorm:"column:created_by"`

	UpdatedAt *time.Time `gorm:"column:updated_at"`
	UpdatedBy *string    `gorm:"column:updated_by"`

	DeletedAt *time.Time `gorm:"column:deleted_at"`
	DeletedBy *string    `gorm:"column:deleted_by"`

	// Relations

	OrgUnit *AppOrgUnit `gorm:"foreignKey:OrgUnitID;references:OrgUnitID"`

	Users []AppUser `gorm:"foreignKey:OrgDivisionID;references:OrgDivisionID"`
}

func (AppOrgDivision) TableName() string {
	return "app_organization_division"
}
