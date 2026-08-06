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

// UserRole -> table: app_user_role
//
// PK asli di SQL adalah composite (user_id, role_id, scope_type,
// effective_start_date). Ent tidak mendukung composite primary key,
// jadi entity ini memakai id surrogate bawaan ent + unique index
// gabungan yang meniru constraint composite PK aslinya.
type AppUserRole struct {
	ent.Schema
}

func (AppUserRole) Annotations() []schema.Annotation {
	return []schema.Annotation{
		entsql.Annotation{
			Table: "app_user_role",
		},
	}
}

func (AppUserRole) Fields() []ent.Field {
	return []ent.Field{
		field.Int64("user_id"),
		field.Int64("role_id"),
		field.String("scope_type").MaxLen(30).Default("GLOBAL"),
		field.Time("effective_start_date"),
		field.Time("effective_end_date").Optional().Nillable(),
	}
}

func (AppUserRole) Edges() []ent.Edge {
	return []ent.Edge{
		edge.To("user", AppUser.Type).
			Field("user_id").
			Unique().
			Required(),
		edge.To("role", AppRole.Type).
			Field("role_id").
			Unique().
			Required(),
	}
}

func (AppUserRole) Indexes() []ent.Index {
	return []ent.Index{
		index.Fields("user_id", "role_id", "scope_type", "effective_start_date").Unique(),
		index.Fields("role_id"),
	}
}

func (AppUserRole) Mixin() []ent.Mixin {
	return []ent.Mixin{
		mixin.AuditMixin{},
		mixin.SoftDeleteMixin{},
	}
}
