package mixin

import (
	"entgo.io/ent"
	"entgo.io/ent/schema/field"
	entmixin "entgo.io/ent/schema/mixin"
)

type SoftDeleteMixin struct {
	entmixin.Schema
}

func (SoftDeleteMixin) Fields() []ent.Field {
	return []ent.Field{
		field.Time("deleted_at").
			Optional().
			Nillable(),
		field.String("deleted_by").
			MaxLen(100).
			Optional().
			Nillable(),
	}
}
