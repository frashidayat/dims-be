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

// OrgUnit -> table: app_organization_unit
type AppOrgUnit struct {
	ent.Schema
}

func (AppOrgUnit) Annotations() []schema.Annotation {
	return []schema.Annotation{
		entsql.Annotation{
			Table: "app_organization_unit",
		},
	}
}

func (AppOrgUnit) Fields() []ent.Field {
	return []ent.Field{
		field.Int64("id").StorageKey("org_unit_id"),
		field.String("code").MaxLen(50).NotEmpty(),
		field.String("shortname").MaxLen(50).Optional().Nillable(),
		field.String("name").MaxLen(255).NotEmpty(),
		field.String("type").MaxLen(50).Optional().Nillable(),
		field.Int16("level").Optional().Nillable(),
		field.Int64("parent_org_id").Optional().Nillable(),
	}
}

func (AppOrgUnit) Edges() []ent.Edge {
	return []ent.Edge{
		// Self-reference (recursive): parent/children org unit.
		edge.To("children", AppOrgUnit.Type).
			From("parent").
			Field("parent_org_id").
			Unique(),
		edge.From("divisions", AppOrgDivision.Type).Ref("org_unit"),
		edge.From("users", AppUser.Type).Ref("org_unit"),
	}
}

func (AppOrgUnit) Indexes() []ent.Index {
	return []ent.Index{
		index.Fields("parent_org_id"),
	}
}

func (AppOrgUnit) Mixin() []ent.Mixin {
	return []ent.Mixin{
		mixin.AuditMixin{},
		mixin.SoftDeleteMixin{},
	}
}
