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

// User -> table: app_user
type AppUser struct {
	ent.Schema
}

func (AppUser) Annotations() []schema.Annotation {
	return []schema.Annotation{
		entsql.Annotation{
			Table: "app_user",
		},
	}
}

func (AppUser) Fields() []ent.Field {
	return []ent.Field{
		field.Int64("id").StorageKey("user_id"),
		field.String("nip").MaxLen(50).Optional().Nillable().Unique(),
		field.String("fullname").MaxLen(255).NotEmpty(),
		field.String("password").MaxLen(255).Optional().Nillable().Sensitive(),
		field.String("email").MaxLen(255).Optional().Nillable().Unique(),
		// FK logis ke app_organization_unit (tidak ada FK constraint
		// eksplisit di SQL sumber, hanya index gabungan).
		field.Int64("org_unit_id").Optional().Nillable(),
		field.Int64("org_division_id").Optional().Nillable(),
	}
}

func (AppUser) Edges() []ent.Edge {
	return []ent.Edge{
		edge.To("org_unit", AppOrgUnit.Type).
			Field("org_unit_id").
			Unique(),
		edge.To("org_division", AppOrgDivision.Type).
			Field("org_division_id").
			Unique(),
		edge.From("user_roles", AppUserRole.Type).Ref("user"),
	}
}

func (AppUser) Indexes() []ent.Index {
	return []ent.Index{
		index.Fields("org_unit_id", "org_division_id"),
	}
}

func (AppUser) Mixin() []ent.Mixin {
	return []ent.Mixin{
		mixin.AuditMixin{},
		mixin.SoftDeleteMixin{},
	}
}
