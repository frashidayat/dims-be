package schema

import (
	"entgo.io/ent"
	"entgo.io/ent/dialect/entsql"
	"entgo.io/ent/schema"
	"entgo.io/ent/schema/edge"
	"entgo.io/ent/schema/field"

	"dims-be/ent/schema/mixin"
)

// Permission -> table: app_permission
type AppPermission struct {
	ent.Schema
}

func (AppPermission) Annotations() []schema.Annotation {
	return []schema.Annotation{
		entsql.Annotation{
			Table: "app_permission",
		},
	}
}

func (AppPermission) Fields() []ent.Field {
	return []ent.Field{
		field.Int64("id").StorageKey("permission_id"),
		field.String("permission_code").MaxLen(100).NotEmpty().Unique(),
		field.String("permission_name").MaxLen(255).NotEmpty(),
		field.String("module_code").MaxLen(100).Optional().Nillable(),
		field.Text("description").Optional().Nillable(),
	}
}

func (AppPermission) Edges() []ent.Edge {
	return []ent.Edge{
		edge.From("role_permissions", AppRolePermission.Type).Ref("permission"),
	}
}

func (AppPermission) Mixin() []ent.Mixin {
	return []ent.Mixin{
		mixin.AuditMixin{},
		mixin.SoftDeleteMixin{},
	}
}
