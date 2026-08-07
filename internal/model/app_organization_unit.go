package model

import "time"

type AppOrgUnit struct {
	OrgUnitID int64 `gorm:"column:org_unit_id;primaryKey;autoIncrement"`

	Code      string  `gorm:"column:code;size:50;not null"`
	Shortname *string `gorm:"column:shortname;size:50"`

	Name string `gorm:"column:name;size:255;not null"`

	Type  *string `gorm:"column:type;size:50"`
	Level *int16  `gorm:"column:level"`

	ParentOrgID *int64 `gorm:"column:parent_org_id"`

	IsActive bool `gorm:"column:is_active;not null"`

	CreatedAt time.Time `gorm:"column:created_at"`
	CreatedBy *string   `gorm:"column:created_by"`

	UpdatedAt *time.Time `gorm:"column:updated_at"`
	UpdatedBy *string    `gorm:"column:updated_by"`

	DeletedAt *time.Time `gorm:"column:deleted_at"`
	DeletedBy *string    `gorm:"column:deleted_by"`

	// Self reference
	Parent *AppOrgUnit `gorm:"foreignKey:ParentOrgID;references:OrgUnitID"`

	Children []AppOrgUnit `gorm:"foreignKey:ParentOrgID;references:OrgUnitID"`

	// Relations
	Divisions []AppOrgDivision `gorm:"foreignKey:OrgUnitID;references:OrgUnitID"`

	Users []AppUser `gorm:"foreignKey:OrgUnitID;references:OrgUnitID"`
}

func (AppOrgUnit) TableName() string {
	return "app_organization_unit"
}
