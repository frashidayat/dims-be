package schema

import (
	"entgo.io/ent"
	"entgo.io/ent/dialect/entsql"
	"entgo.io/ent/schema"
	"entgo.io/ent/schema/edge"
	"entgo.io/ent/schema/field"
	"entgo.io/ent/schema/index"

	"dims-be/ent/schema/mixin"
)

// OrgDivision -> table: app_organization_division
type AppOrgDivision struct {
	ent.Schema
}

func (AppOrgDivision) Annotations() []schema.Annotation {
	return []schema.Annotation{
		entsql.Annotation{
			Table: "app_organization_division",
		},
	}
}

func (AppOrgDivision) Fields() []ent.Field {
	return []ent.Field{
		field.Int64("id").StorageKey("org_division_id"),
		field.String("code").MaxLen(50).NotEmpty().Unique(),
		field.String("shortname").MaxLen(50).Optional().Nillable(),
		field.String("name").MaxLen(255).NotEmpty(),
		// FK logis ke app_organization_unit.org_unit_id (tidak ada FK
		// constraint eksplisit di SQL sumber, hanya index).
		field.Int64("org_unit_id"),
	}
}

func (AppOrgDivision) Edges() []ent.Edge {
	return []ent.Edge{
		edge.To("org_unit", AppOrgUnit.Type).
			Field("org_unit_id").
			Unique().
			Required(),
		edge.From("users", AppUser.Type).Ref("org_division"),
		//edge.From("probis_owned", Probis.Type).Ref("owner_org"),
		//edge.From("probis_permissions", ProbisPermissionOrg.Type).Ref("probis_org"),
	}
}

func (AppOrgDivision) Indexes() []ent.Index {
	return []ent.Index{
		index.Fields("org_unit_id"),
	}
}

func (AppOrgDivision) Mixin() []ent.Mixin {
	return []ent.Mixin{
		mixin.AuditMixin{},
		mixin.SoftDeleteMixin{},
	}
}
