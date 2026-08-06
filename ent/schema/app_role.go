package schema

import (
	"entgo.io/ent"
	"entgo.io/ent/dialect/entsql"
	"entgo.io/ent/schema"
	"entgo.io/ent/schema/edge"
	"entgo.io/ent/schema/field"

	"dims-be/ent/schema/mixin"
)

// Role -> table: app_role
type AppRole struct {
	ent.Schema
}

func (AppRole) Annotations() []schema.Annotation {
	return []schema.Annotation{
		entsql.Annotation{
			Table: "app_role",
		},
	}
}

func (AppRole) Fields() []ent.Field {
	return []ent.Field{
		field.Int64("id").StorageKey("role_id"),
		field.String("code").MaxLen(50).NotEmpty().Unique(),
		field.String("name").MaxLen(255).NotEmpty(),
	}
}

func (AppRole) Edges() []ent.Edge {
	return []ent.Edge{
		edge.From("role_permissions", AppRolePermission.Type).Ref("role"),
		edge.From("user_roles", AppUserRole.Type).Ref("role"),
	}
}

func (AppRole) Mixin() []ent.Mixin {
	return []ent.Mixin{
		mixin.AuditMixin{},
		mixin.SoftDeleteMixin{},
	}
}
