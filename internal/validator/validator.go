package validator

import (
	"github.com/go-playground/validator/v10"
)

type Validator struct {
	validate *validator.Validate
}

// New membuat instance validator.
func New() *Validator {
	return &Validator{
		validate: validator.New(),
	}
}

// Validate menjalankan validasi terhadap struct berdasarkan tag `validate`.
func (v *Validator) Validate(data any) error {
	return v.validate.Struct(data)
}

// Engine mengembalikan instance validator asli.
//
// Digunakan jika ingin:
//   - RegisterValidation()
//   - RegisterTagNameFunc()
//   - RegisterTranslation()
//   - dll.
func (v *Validator) Engine() *validator.Validate {
	return v.validate
}
