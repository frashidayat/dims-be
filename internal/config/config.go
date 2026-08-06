package config

type Config struct {
	App      AppConfig
	Log      LogConfig
	Cors     CorsConfig
	Rate     RateLimitConfig
	Mongo    MongoConfig
	Postgres PostgresConfig
	Auth     AuthConfig
	Workflow WorkflowConfig
	S3       S3Config
}

type AppConfig struct {
	Env              string
	Name             string
	Version          string
	Host             string
	Port             string
	RequestBodyLimit string
	TrustProxy       bool
	APIDocsEnabled   bool
}

type LogConfig struct {
	Level string
}

type CorsConfig struct {
	Origins []string
}

type RateLimitConfig struct {
	WindowMS int
	Max      int
}

type MongoConfig struct {
	URI      string
	Database string
}

type PostgresConfig struct {
	URL string
}

type AuthConfig struct {
	Strategy       string
	APIKeyHeader   string
	APIKeys        []string
	APIRoles       []string
	APIPermissions []string
}

type WorkflowConfig struct {
	Enabled               bool
	InternalRoutesEnabled bool
	ServiceStubMode       bool
	TimerDryRun           bool
	WriteKillSwitch       bool

	ExecutorPelaporan          string
	ExecutorIntervensiKegiatan string
	ExecutorProbisDims         string

	DatabaseSchema string

	SystemUserID   int
	SystemUsername string
}

type S3Config struct {
	Endpoint  string
	Region    string
	AccessKey string
	SecretKey string
	Bucket    string
}
