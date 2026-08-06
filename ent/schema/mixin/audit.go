package mixin

import (
	"time"

	"entgo.io/ent"
	"entgo.io/ent/schema/field"
	entmixin "entgo.io/ent/schema/mixin"
)

type AuditMixin struct {
	entmixin.Schema
}

func (AuditMixin) Fields() []ent.Field {
	return []ent.Field{
		field.Bool("is_active").
			Default(true),
		field.Time("created_at").
			Default(time.Now).
			Immutable(),
		field.String("created_by").
			MaxLen(100).
			Optional().
			Nillable(),
		field.Time("updated_at").
			Optional().
			Nillable().
			UpdateDefault(time.Now),
		field.String("updated_by").
			MaxLen(100).
			Optional().
			Nillable(),
	}
}
