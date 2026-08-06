# DIMS-BE

> Short description of the project.

## Features

- RESTful API
- PostgreSQL Database
- Ent ORM
- Goose Migration
- Configuration via `.env`
- Structured Logging

---

# Tech Stack

- Go 1.24
- Fiber v2
- PostgreSQL
- Ent ORM
- Goose Migration
- slog

---

# Project Structure

```
.
├── cmd/
│   └── server/
│       └── main.go
│   └── migrate/
│       └── main.go
│   └── seed/       (not implemented yet)
│       └── main.go (not implemented yet)
│
├── ent/
│   ├── schema/
│   └── ...
│
├── internal/
│   ├── app/
│   ├── database/
│   ├── logger/
│   ├── repository/
│   ├── services/ (not implemented yet)
│   └── ...
│
├── migrations/
│
├── .env
├── .env.example
├── go.mod
└── README.md
```

---

# Requirements

- Go >= 1.25
- PostgreSQL >= 16
- Goose
- Ent

---

# Installation

Clone repository

```bash
git clone https://github.com/frashidayat/dims-be.git

cd project
```

Download dependencies

```bash
go mod download
```

---

# Environment Variables

Copy

```bash
cp .env.example .env
```

Example

```env
APP_NAME=My API
APP_ENV=development
APP_HOST=localhost
APP_PORT=3000

DATABASE_URL=postgres://user:password@localhost:5432/mydb?sslmode=disable
```

---

# Database Migration

Run migration

```bash
go run ./cmd/migrate up
```

Rollback

```bash
go run ./cmd/migrate down
```

Migration status

```bash
go run ./cmd/migrate status
```

---

# Generate Ent

After modifying schema

```bash
go generate ./ent
```

---

# Run Application

Development

```bash
go run ./cmd/server
```

Build

```bash
go build -o bin/server ./cmd/server
```

Run binary

```bash
./bin/server
```

---

# API

Example

| Method | Endpoint | Description     |
|---------|----------|-----------------|
| GET | /health | Health Check    |
| GET | /user-counts | Get Users Count |
---

# Logging

This project uses Go's built-in `log/slog`.

Log level can be configured via:

```env
LOG_LEVEL=debug
```

Available values

- debug
- info
- warn
- error

---

# Configuration

Configuration is loaded from `.env`.

Main configuration includes:

- Application
- Database
- JWT (but not implemented yet using middleware)

---

# Development Workflow

1. Create migration
2. Run migration
3. Update Ent schema
4. Generate Ent
5. Implement Repository

---

# Build

```bash
go build ./...
```

---