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

// RolePermission -> table: app_role_permission
type AppRolePermission struct {
	ent.Schema
}

func (AppRolePermission) Annotations() []schema.Annotation {
	return []schema.Annotation{
		entsql.Annotation{
			Table: "app_role_permission",
		},
	}
}

func (AppRolePermission) Fields() []ent.Field {
	return []ent.Field{
		field.Int64("id").StorageKey("role_permission_id"),
		field.Int64("role_id"),
		field.Int64("permission_id"),
	}
}

func (AppRolePermission) Edges() []ent.Edge {
	return []ent.Edge{
		edge.To("role", AppRole.Type).
			Field("role_id").
			Unique().
			Required(),
		edge.To("permission", AppPermission.Type).
			Field("permission_id").
			Unique().
			Required(),
	}
}

func (AppRolePermission) Indexes() []ent.Index {
	return []ent.Index{
		index.Fields("role_id", "permission_id").Unique(),
	}
}

func (AppRolePermission) Mixin() []ent.Mixin {
	return []ent.Mixin{
		mixin.AuditMixin{},
		mixin.SoftDeleteMixin{},
	}
}
