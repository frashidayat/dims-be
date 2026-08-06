package logger

import (
	"log/slog"
	"os"
	"strings"

	"dims-be/internal/config"
)

func New(cfg *config.Config) *slog.Logger {
	var level slog.Level

	switch strings.ToLower(cfg.Log.Level) {
	case "debug":
		level = slog.LevelDebug
	case "warn":
		level = slog.LevelWarn
	case "error":
		level = slog.LevelError
	default:
		level = slog.LevelInfo
	}

	handler := slog.NewTextHandler(os.Stdout, &slog.HandlerOptions{
		Level: level,
	})

	return slog.New(handler)
}
