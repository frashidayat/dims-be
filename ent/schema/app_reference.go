package schema

import (
	"entgo.io/ent"
	"entgo.io/ent/dialect/entsql"
	"entgo.io/ent/schema"
	"entgo.io/ent/schema/field"
	"entgo.io/ent/schema/index"

	"dims-be/ent/schema/mixin"
)

// Reference -> table: app_reference
type AppReference struct {
	ent.Schema
}

func (AppReference) Annotations() []schema.Annotation {
	return []schema.Annotation{
		entsql.Annotation{
			Table: "app_reference",
		},
	}
}

func (AppReference) Fields() []ent.Field {
	return []ent.Field{
		field.Int64("id").StorageKey("reference_id"),
		field.String("type").MaxLen(50).NotEmpty(),
		field.String("code").MaxLen(50).NotEmpty(),
		field.Text("value").Optional().Nillable(),
		field.Text("description").Optional().Nillable(),
		field.Int32("order_no").Optional().Nillable(),
	}
}

func (AppReference) Indexes() []ent.Index {
	return []ent.Index{
		index.Fields("type", "code").Unique(),
	}
}

func (AppReference) Mixin() []ent.Mixin {
	return []ent.Mixin{
		mixin.AuditMixin{},
		mixin.SoftDeleteMixin{},
	}
}
