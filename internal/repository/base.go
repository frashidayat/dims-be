package repository

import (
	"context"

	"dims-be/ent"
)

type BaseRepository struct {
	repo *Repository
}

func (b *BaseRepository) Client() *ent.Client {
	return b.repo.Ent
}

func (b *BaseRepository) Context() context.Context {
	return context.Background()
}
