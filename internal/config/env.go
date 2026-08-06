package config

import (
	"sync"

	"github.com/joho/godotenv"
)

var (
	cfg  *Config
	once sync.Once
)

func Load() (*Config, error) {
	var err error

	once.Do(func() {
		_ = godotenv.Load()

		cfg = &Config{
			App: AppConfig{
				Env:              getEnv("APP_ENV", "development"),
				Name:             getEnv("APP_NAME", "dims-be"),
				Version:          getEnv("APP_VERSION", "0.0.1"),
				Host:             getEnv("APP_HOST", "0.0.0.0"),
				Port:             getEnv("APP_PORT", "3000"),
				RequestBodyLimit: getEnv("REQUEST_BODY_LIMIT", "1mb"),
				TrustProxy:       getBool("TRUST_PROXY", false),
				APIDocsEnabled:   getBool("API_DOCS_ENABLED", true),
			},

			Log: LogConfig{
				Level: getEnv("LOG_LEVEL", "info"),
			},

			Cors: CorsConfig{
				Origins: getStringSlice("CORS_ORIGINS"),
			},

			Rate: RateLimitConfig{
				WindowMS: getInt("RATE_LIMIT_WINDOW_MS", 60000),
				Max:      getInt("RATE_LIMIT_MAX", 100),
			},

			Mongo: MongoConfig{
				URI:      getEnv("MONGODB_URI", ""),
				Database: getEnv("MONGODB_DATABASE", ""),
			},

			Postgres: PostgresConfig{
				URL: getEnv("DATABASE_URL", ""),
			},

			Auth: AuthConfig{
				Strategy:       getEnv("AUTH_STRATEGY", ""),
				APIKeyHeader:   getEnv("AUTH_API_KEY_HEADER", "Authorization"),
				APIKeys:        getStringSlice("AUTH_API_KEYS"),
				APIRoles:       getStringSlice("AUTH_API_KEY_ROLES"),
				APIPermissions: getStringSlice("AUTH_API_KEY_PERMISSIONS"),
			},

			Workflow: WorkflowConfig{
				Enabled:               getBool("WORKFLOW_ENABLED", false),
				InternalRoutesEnabled: getBool("WORKFLOW_INTERNAL_ROUTES_ENABLED", false),
				ServiceStubMode:       getBool("WORKFLOW_SERVICE_STUB_MODE", false),
				TimerDryRun:           getBool("WORKFLOW_TIMER_DRY_RUN", false),
				WriteKillSwitch:       getBool("WORKFLOW_WRITE_KILL_SWITCH", false),

				ExecutorPelaporan:          getEnv("WORKFLOW_EXECUTOR_PELAPORAN", ""),
				ExecutorIntervensiKegiatan: getEnv("WORKFLOW_EXECUTOR_INTERVENSI_KEGIATAN", ""),
				ExecutorProbisDims:         getEnv("WORKFLOW_EXECUTOR_PROBIS_DIMS", ""),

				DatabaseSchema: getEnv("WORKFLOW_DATABASE_SCHEMA", "public"),

				SystemUserID:   getInt("WORKFLOW_ACTOR_SYSTEM_USER_ID", 1),
				SystemUsername: getEnv("WORKFLOW_ACTOR_SYSTEM_USERNAME", "SYSTEM"),
			},

			S3: S3Config{
				Endpoint:  getEnv("S3_ENDPOINT", ""),
				Region:    getEnv("S3_REGION", ""),
				AccessKey: getEnv("S3_ACCESS_KEY", ""),
				SecretKey: getEnv("S3_SECRET_KEY", ""),
				Bucket:    getEnv("S3_BUCKET", ""),
			},
		}
	})

	return cfg, err
}
