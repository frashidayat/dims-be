package schema

import (
	"entgo.io/ent"
	"entgo.io/ent/dialect/entsql"
	"entgo.io/ent/schema"
	"entgo.io/ent/schema/field"
	"entgo.io/ent/schema/index"

	"dims-be/ent/schema/mixin"
)

// Config -> table: app_config
type AppConfig struct {
	ent.Schema
}

func (AppConfig) Annotations() []schema.Annotation {
	return []schema.Annotation{
		entsql.Annotation{
			Table: "app_config",
		},
	}
}

func (AppConfig) Fields() []ent.Field {
	return []ent.Field{
		field.Int64("id").StorageKey("config_id"),
		field.String("type").MaxLen(50).NotEmpty(),
		field.String("code").MaxLen(50).NotEmpty(),
		field.String("label").MaxLen(255).Optional().Nillable(),
		field.Text("value").Optional().Nillable(),
		field.Text("description").Optional().Nillable(),
		field.Int32("order_no").Optional().Nillable(),
	}
}

func (AppConfig) Indexes() []ent.Index {
	return []ent.Index{
		index.Fields("type", "code").Unique(),
	}
}

func (AppConfig) Mixin() []ent.Mixin {
	return []ent.Mixin{
		mixin.AuditMixin{},
		mixin.SoftDeleteMixin{},
	}
}
