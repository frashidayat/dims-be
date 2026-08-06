-- +goose Up

CREATE TABLE public.app_audit_log
(
    audit_id      bigint                                                NOT NULL,
    module_name   character varying(100)                                NOT NULL,
    module_id     bigint,
    action_code   character varying(50)                                 NOT NULL,
    actor_user_id bigint,
    before_json   jsonb,
    after_json    jsonb,
    occurred_at   timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    role          character varying(100),
    is_active     boolean                     DEFAULT true              NOT NULL,
    created_at    timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by    character varying(100),
    updated_at    timestamp(6) with time zone,
    updated_by    character varying(100),
    deleted_at    timestamp(6) with time zone,
    deleted_by    character varying(100)
);

ALTER TABLE public.app_audit_log OWNER TO postgres;

CREATE SEQUENCE public.app_audit_log_audit_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.app_audit_log_audit_id_seq OWNER TO postgres;

ALTER SEQUENCE public.app_audit_log_audit_id_seq OWNED BY public.app_audit_log.audit_id;

CREATE TABLE public.app_config
(
    config_id   bigint                                                NOT NULL,
    type        character varying(50)                                 NOT NULL,
    code        character varying(50)                                 NOT NULL,
    label       character varying(255),
    value       text,
    description text,
    order_no    integer,
    is_active   boolean                     DEFAULT true              NOT NULL,
    created_at  timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by  character varying(100),
    updated_at  timestamp(6) with time zone,
    updated_by  character varying(100),
    deleted_at  timestamp(6) with time zone,
    deleted_by  character varying(100)
);

ALTER TABLE public.app_config OWNER TO postgres;

CREATE SEQUENCE public.app_config_config_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.app_config_config_id_seq OWNER TO postgres;

ALTER SEQUENCE public.app_config_config_id_seq OWNED BY public.app_config.config_id;

CREATE TABLE public.app_notification
(
    notification_id   bigint                                                NOT NULL,
    title             character varying(255)                                NOT NULL,
    message           text,
    recipient_user_id bigint,
    recipient_role_id bigint,
    work_order_id     bigint,
    task_id           bigint,
    notification_type character varying(50),
    channel           character varying(30)       DEFAULT 'IN_APP'::character varying NOT NULL,
    status            character varying(30)       DEFAULT 'PENDING'::character varying NOT NULL,
    created_at        timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    sent_at           timestamp(6) with time zone,
    read_at           timestamp(6) with time zone,
    is_active         boolean                     DEFAULT true              NOT NULL,
    created_by        character varying(100),
    updated_at        timestamp(6) with time zone,
    updated_by        character varying(100),
    deleted_at        timestamp(6) with time zone,
    deleted_by        character varying(100)
);

ALTER TABLE public.app_notification OWNER TO postgres;

CREATE SEQUENCE public.app_notification_notification_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.app_notification_notification_id_seq OWNER TO postgres;

ALTER SEQUENCE public.app_notification_notification_id_seq OWNED BY public.app_notification.notification_id;

CREATE TABLE public.app_organization_division
(
    org_division_id bigint                                                NOT NULL,
    code            character varying(50)                                 NOT NULL,
    shortname       character varying(50),
    name            character varying(255)                                NOT NULL,
    org_unit_id     bigint                                                NOT NULL,
    is_active       boolean                     DEFAULT true              NOT NULL,
    created_at      timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by      character varying(100),
    updated_at      timestamp(6) with time zone,
    updated_by      character varying(100),
    deleted_at      timestamp(6) with time zone,
    deleted_by      character varying(100)
);


ALTER TABLE public.app_organization_division OWNER TO postgres;

CREATE SEQUENCE public.app_organization_division_org_division_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.app_organization_division_org_division_id_seq OWNER TO postgres;

ALTER SEQUENCE public.app_organization_division_org_division_id_seq OWNED BY public.app_organization_division.org_division_id;

CREATE SEQUENCE public.app_organization_division_org_unit_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.app_organization_division_org_unit_id_seq OWNER TO postgres;

ALTER SEQUENCE public.app_organization_division_org_unit_id_seq OWNED BY public.app_organization_division.org_unit_id;

CREATE TABLE public.app_organization_unit
(
    org_unit_id   bigint                                                NOT NULL,
    code          character varying(50)                                 NOT NULL,
    shortname     character varying(50),
    name          character varying(255)                                NOT NULL,
    type          character varying(50),
    level         smallint,
    parent_org_id bigint,
    is_active     boolean                     DEFAULT true              NOT NULL,
    created_at    timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by    character varying(100),
    updated_at    timestamp(6) with time zone,
    updated_by    character varying(100),
    deleted_at    timestamp(6) with time zone,
    deleted_by    character varying(100)
);

ALTER TABLE public.app_organization_unit OWNER TO postgres;

CREATE SEQUENCE public.app_organization_unit_org_unit_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.app_organization_unit_org_unit_id_seq OWNER TO postgres;

ALTER SEQUENCE public.app_organization_unit_org_unit_id_seq OWNED BY public.app_organization_unit.org_unit_id;

CREATE TABLE public.app_permission
(
    permission_id   bigint                                                NOT NULL,
    permission_code character varying(100)                                NOT NULL,
    permission_name character varying(255)                                NOT NULL,
    module_code     character varying(100),
    description     text,
    is_active       boolean                     DEFAULT true              NOT NULL,
    created_at      timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by      character varying(100),
    updated_at      timestamp(6) with time zone,
    updated_by      character varying(100),
    deleted_at      timestamp(6) with time zone,
    deleted_by      character varying(100)
);

ALTER TABLE public.app_permission OWNER TO postgres;

CREATE SEQUENCE public.app_permission_permission_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.app_permission_permission_id_seq OWNER TO postgres;

ALTER SEQUENCE public.app_permission_permission_id_seq OWNED BY public.app_permission.permission_id;

CREATE TABLE public.app_reference
(
    reference_id bigint                                                NOT NULL,
    type         character varying(50)                                 NOT NULL,
    code         character varying(50)                                 NOT NULL,
    value        text,
    description  text,
    order_no     integer,
    is_active    boolean                     DEFAULT true              NOT NULL,
    created_at   timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by   character varying(100),
    updated_at   timestamp(6) with time zone,
    updated_by   character varying(100),
    deleted_at   timestamp(6) with time zone,
    deleted_by   character varying(100)
);

ALTER TABLE public.app_reference OWNER TO postgres;

CREATE SEQUENCE public.app_reference_reference_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.app_reference_reference_id_seq OWNER TO postgres;

ALTER SEQUENCE public.app_reference_reference_id_seq OWNED BY public.app_reference.reference_id;

CREATE TABLE public.app_role
(
    role_id    bigint                                                NOT NULL,
    code       character varying(50)                                 NOT NULL,
    name       character varying(255)                                NOT NULL,
    is_active  boolean                     DEFAULT true              NOT NULL,
    created_at timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by character varying(100),
    updated_at timestamp(6) with time zone,
    updated_by character varying(100),
    deleted_at timestamp(6) with time zone,
    deleted_by character varying(100)
);

ALTER TABLE public.app_role OWNER TO postgres;

CREATE TABLE public.app_role_permission
(
    role_permission_id bigint                                                NOT NULL,
    role_id            bigint                                                NOT NULL,
    permission_id      bigint                                                NOT NULL,
    is_active          boolean                     DEFAULT true              NOT NULL,
    created_at         timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by         character varying(100),
    updated_at         timestamp(6) with time zone,
    updated_by         character varying(100),
    deleted_at         timestamp(6) with time zone,
    deleted_by         character varying(100)
);

ALTER TABLE public.app_role_permission OWNER TO postgres;

CREATE SEQUENCE public.app_role_permission_role_permission_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.app_role_permission_role_permission_id_seq OWNER TO postgres;

ALTER SEQUENCE public.app_role_permission_role_permission_id_seq OWNED BY public.app_role_permission.role_permission_id;

CREATE SEQUENCE public.app_role_role_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.app_role_role_id_seq OWNER TO postgres;

ALTER SEQUENCE public.app_role_role_id_seq OWNED BY public.app_role.role_id;

CREATE TABLE public.app_user
(
    user_id         bigint                                                NOT NULL,
    nip             character varying(50),
    fullname        character varying(255)                                NOT NULL,
    password        character varying(255),
    email           character varying(255),
    org_unit_id     bigint,
    org_division_id bigint,
    is_active       boolean                     DEFAULT true              NOT NULL,
    created_at      timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by      character varying(100),
    updated_at      timestamp(6) with time zone,
    updated_by      character varying(100),
    deleted_at      timestamp(6) with time zone,
    deleted_by      character varying(100)
);

ALTER TABLE public.app_user OWNER TO postgres;

CREATE TABLE public.app_user_role
(
    user_id              bigint                                                NOT NULL,
    role_id              bigint                                                NOT NULL,
    scope_type           character varying(30)       DEFAULT 'GLOBAL'::character varying NOT NULL,
    effective_start_date date                        DEFAULT CURRENT_DATE      NOT NULL,
    effective_end_date   date,
    is_active            boolean                     DEFAULT true              NOT NULL,
    created_at           timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by           character varying(100),
    updated_at           timestamp(6) with time zone,
    updated_by           character varying(100),
    deleted_at           timestamp(6) with time zone,
    deleted_by           character varying(100)
);

ALTER TABLE public.app_user_role OWNER TO postgres;

CREATE SEQUENCE public.app_user_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.app_user_user_id_seq OWNER TO postgres;

ALTER SEQUENCE public.app_user_user_id_seq OWNED BY public.app_user.user_id;

CREATE TABLE public.bpmn_reference_nodes
(
    process_id   character varying(255)                                NOT NULL,
    lane         character varying(255),
    element_id   character varying(255)                                NOT NULL,
    element_type character varying(100),
    element_name character varying(255),
    is_active    boolean                     DEFAULT true              NOT NULL,
    created_at   timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by   character varying(100),
    updated_at   timestamp(6) with time zone,
    updated_by   character varying(100),
    deleted_at   timestamp(6) with time zone,
    deleted_by   character varying(100)
);

ALTER TABLE public.bpmn_reference_nodes OWNER TO postgres;

CREATE TABLE public.md_form
(
    form_id            bigint                                                NOT NULL,
    form_code          character varying(50)                                 NOT NULL,
    form_name          character varying(250)                                NOT NULL,
    form_description   text,
    current_version_id bigint,
    form_status        character varying(30)       DEFAULT 'DRAFT'::character varying NOT NULL,
    is_active          boolean                     DEFAULT true              NOT NULL,
    created_at         timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by         character varying(100),
    updated_at         timestamp(6) with time zone,
    updated_by         character varying(100),
    deleted_at         timestamp(6) with time zone,
    deleted_by         character varying(100)
);

ALTER TABLE public.md_form OWNER TO postgres;

CREATE TABLE public.md_form_data_source
(
    data_source_id     bigint                                                NOT NULL,
    data_source_code   character varying(50)                                 NOT NULL,
    data_source_name   character varying(255)                                NOT NULL,
    source_type        character varying(50)                                 NOT NULL,
    source_reference   text,
    label_field        character varying(100),
    value_field        character varying(100),
    filter_config_json jsonb,
    cache_enabled      boolean                     DEFAULT false             NOT NULL,
    cache_ttl_seconds  integer,
    is_active          boolean                     DEFAULT true              NOT NULL,
    created_at         timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by         character varying(100),
    updated_at         timestamp(6) with time zone,
    updated_by         character varying(100),
    deleted_at         timestamp(6) with time zone,
    deleted_by         character varying(100)
);

ALTER TABLE public.md_form_data_source OWNER TO postgres;

CREATE SEQUENCE public.md_form_data_source_data_source_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.md_form_data_source_data_source_id_seq OWNER TO postgres;

ALTER SEQUENCE public.md_form_data_source_data_source_id_seq OWNED BY public.md_form_data_source.data_source_id;

CREATE TABLE public.md_form_field
(
    field_id          bigint                                                NOT NULL,
    form_version_id   bigint                                                NOT NULL,
    field_code        character varying(100)                                NOT NULL,
    field_name        character varying(100)                                NOT NULL,
    field_label       character varying(255)                                NOT NULL,
    form_type         character varying(100)                                NOT NULL,
    field_data_type   character varying(50)                                 NOT NULL,
    field_order       integer                                               NOT NULL,
    placeholder       character varying(255),
    help_text         text,
    default_value     text,
    is_required       boolean                     DEFAULT false             NOT NULL,
    is_readonly       boolean                     DEFAULT false             NOT NULL,
    is_disable        boolean                     DEFAULT false             NOT NULL,
    is_hidden         boolean                     DEFAULT false             NOT NULL,
    is_searchable     boolean                     DEFAULT false             NOT NULL,
    is_reportable     boolean                     DEFAULT false             NOT NULL,
    is_sensitive      boolean                     DEFAULT false             NOT NULL,
    validation_string text,
    props_json        jsonb,
    outer_schema_json jsonb,
    is_active         boolean                     DEFAULT true              NOT NULL,
    created_at        timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by        character varying(100),
    updated_at        timestamp(6) with time zone,
    updated_by        character varying(100),
    deleted_at        timestamp(6) with time zone,
    deleted_by        character varying(100)
);

ALTER TABLE public.md_form_field OWNER TO postgres;

CREATE TABLE public.md_form_field_data_source
(
    field_data_source_id bigint                                                NOT NULL,
    field_id             bigint                                                NOT NULL,
    data_source_id       bigint                                                NOT NULL,
    depends_on_field_id  bigint,
    param_mapping_json   jsonb,
    is_active            boolean                     DEFAULT true              NOT NULL,
    created_at           timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by           character varying(100),
    updated_at           timestamp(6) with time zone,
    updated_by           character varying(100),
    deleted_at           timestamp(6) with time zone,
    deleted_by           character varying(100)
);

ALTER TABLE public.md_form_field_data_source OWNER TO postgres;

CREATE SEQUENCE public.md_form_field_data_source_field_data_source_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.md_form_field_data_source_field_data_source_id_seq OWNER TO postgres;

ALTER SEQUENCE public.md_form_field_data_source_field_data_source_id_seq OWNED BY public.md_form_field_data_source.field_data_source_id;

CREATE SEQUENCE public.md_form_field_field_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.md_form_field_field_id_seq OWNER TO postgres;

ALTER SEQUENCE public.md_form_field_field_id_seq OWNED BY public.md_form_field.field_id;

CREATE TABLE public.md_form_field_option
(
    option_id    bigint                                                NOT NULL,
    field_id     bigint                                                NOT NULL,
    option_label character varying(255)                                NOT NULL,
    option_value character varying(255)                                NOT NULL,
    option_order integer,
    is_default   boolean                     DEFAULT false             NOT NULL,
    is_active    boolean                     DEFAULT true              NOT NULL,
    created_at   timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by   character varying(100),
    updated_at   timestamp(6) with time zone,
    updated_by   character varying(100),
    deleted_at   timestamp(6) with time zone,
    deleted_by   character varying(100)
);

ALTER TABLE public.md_form_field_option OWNER TO postgres;

CREATE SEQUENCE public.md_form_field_option_option_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.md_form_field_option_option_id_seq OWNER TO postgres;

ALTER SEQUENCE public.md_form_field_option_option_id_seq OWNED BY public.md_form_field_option.option_id;

CREATE SEQUENCE public.md_form_form_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.md_form_form_id_seq OWNER TO postgres;

ALTER SEQUENCE public.md_form_form_id_seq OWNED BY public.md_form.form_id;

CREATE TABLE public.md_form_permission
(
    form_permission_id bigint                                                NOT NULL,
    form_version_id    bigint                                                NOT NULL,
    field_id           bigint,
    role_id            bigint                                                NOT NULL,
    permission_mode    character varying(20)       DEFAULT 'R'::character varying NOT NULL,
    is_active          boolean                     DEFAULT true              NOT NULL,
    created_at         timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by         character varying(100),
    updated_at         timestamp(6) with time zone,
    updated_by         character varying(100),
    deleted_at         timestamp(6) with time zone,
    deleted_by         character varying(100)
);

ALTER TABLE public.md_form_permission OWNER TO postgres;

CREATE SEQUENCE public.md_form_permission_form_permission_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.md_form_permission_form_permission_id_seq OWNER TO postgres;

ALTER SEQUENCE public.md_form_permission_form_permission_id_seq OWNED BY public.md_form_permission.form_permission_id;

CREATE TABLE public.md_form_validation_rule
(
    validation_rule_id     bigint                                                NOT NULL,
    field_id               bigint                                                NOT NULL,
    rule_code              character varying(100)                                NOT NULL,
    rule_param_json        jsonb,
    error_message          character varying(255),
    validation_order       integer,
    is_backend_validation  boolean                     DEFAULT true              NOT NULL,
    is_frontend_validation boolean                     DEFAULT true              NOT NULL,
    is_active              boolean                     DEFAULT true              NOT NULL,
    created_at             timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by             character varying(100),
    updated_at             timestamp(6) with time zone,
    updated_by             character varying(100),
    deleted_at             timestamp(6) with time zone,
    deleted_by             character varying(100)
);

ALTER TABLE public.md_form_validation_rule OWNER TO postgres;

CREATE SEQUENCE public.md_form_validation_rule_validation_rule_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.md_form_validation_rule_validation_rule_id_seq OWNER TO postgres;

ALTER SEQUENCE public.md_form_validation_rule_validation_rule_id_seq OWNED BY public.md_form_validation_rule.validation_rule_id;

CREATE TABLE public.md_form_version
(
    form_version_id    bigint                                                NOT NULL,
    form_id            bigint                                                NOT NULL,
    version_no         integer                                               NOT NULL,
    version_label      character varying(255),
    form_schema_json   jsonb,
    initial_value_json jsonb,
    config_json        jsonb,
    schema_hash        character varying(128),
    status             character varying(30)       DEFAULT 'DRAFT'::character varying NOT NULL,
    effective_start_at timestamp(6) with time zone,
    effective_end_at   timestamp(6) with time zone,
    is_active          boolean                     DEFAULT true              NOT NULL,
    created_at         timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by         character varying(100),
    updated_at         timestamp(6) with time zone,
    updated_by         character varying(100),
    deleted_at         timestamp(6) with time zone,
    deleted_by         character varying(100)
);

ALTER TABLE public.md_form_version OWNER TO postgres;

CREATE SEQUENCE public.md_form_version_form_version_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.md_form_version_form_version_id_seq OWNER TO postgres;

ALTER SEQUENCE public.md_form_version_form_version_id_seq OWNED BY public.md_form_version.form_version_id;

CREATE TABLE public.md_form_visibility_rule
(
    visibility_rule_id bigint                                                NOT NULL,
    form_version_id    bigint                                                NOT NULL,
    target_type        character varying(50)                                 NOT NULL,
    target_id          bigint                                                NOT NULL,
    rule_type          character varying(50)                                 NOT NULL,
    condition_json     jsonb                                                 NOT NULL,
    effect_json        jsonb                                                 NOT NULL,
    is_active          boolean                     DEFAULT true              NOT NULL,
    created_at         timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by         character varying(100),
    updated_at         timestamp(6) with time zone,
    updated_by         character varying(100),
    deleted_at         timestamp(6) with time zone,
    deleted_by         character varying(100)
);

ALTER TABLE public.md_form_visibility_rule OWNER TO postgres;

CREATE SEQUENCE public.md_form_visibility_rule_visibility_rule_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.md_form_visibility_rule_visibility_rule_id_seq OWNER TO postgres;

ALTER SEQUENCE public.md_form_visibility_rule_visibility_rule_id_seq OWNED BY public.md_form_visibility_rule.visibility_rule_id;

CREATE TABLE public.mst_probis
(
    probis_id                 bigint                                                NOT NULL,
    probis_code               character varying(50)                                 NOT NULL,
    probis_name               character varying(255)                                NOT NULL,
    src                       character varying(255),
    probis_status             character varying(30)       DEFAULT 'DRAFT'::character varying NOT NULL,
    probis_description        text,
    tag                       character varying(255),
    probis_current_version_id bigint,
    probis_owner_org_id       bigint,
    is_active                 boolean                     DEFAULT true              NOT NULL,
    created_at                timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by                character varying(100),
    updated_at                timestamp(6) with time zone,
    updated_by                character varying(100),
    deleted_at                timestamp(6) with time zone,
    deleted_by                character varying(100)
);

ALTER TABLE public.mst_probis OWNER TO postgres;

CREATE TABLE public.mst_probis_permission_org
(
    probis_permission_id bigint                                                NOT NULL,
    probis_id            bigint,
    probis_org_id        bigint,
    permission_mode      character varying(20)       DEFAULT 'R'::character varying NOT NULL,
    is_active            boolean                     DEFAULT true              NOT NULL,
    created_at           timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by           character varying(100),
    updated_at           timestamp(6) with time zone,
    updated_by           character varying(100),
    deleted_at           timestamp(6) with time zone,
    deleted_by           character varying(100)
);

ALTER TABLE public.mst_probis_permission_org OWNER TO postgres;

CREATE SEQUENCE public.mst_probis_permission_org_probis_permission_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.mst_probis_permission_org_probis_permission_id_seq OWNER TO postgres;

ALTER SEQUENCE public.mst_probis_permission_org_probis_permission_id_seq OWNED BY public.mst_probis_permission_org.probis_permission_id;

CREATE SEQUENCE public.mst_probis_probis_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.mst_probis_probis_id_seq OWNER TO postgres;

ALTER SEQUENCE public.mst_probis_probis_id_seq OWNED BY public.mst_probis.probis_id;

CREATE TABLE public.mst_probis_relation
(
    probis_relation_id bigint                                                NOT NULL,
    parent_probis_id   bigint                                                NOT NULL,
    child_probis_id    bigint                                                NOT NULL,
    relation_type      character varying(50)                                 NOT NULL,
    start_date         date,
    end_date           date,
    is_active          boolean                     DEFAULT true              NOT NULL,
    created_at         timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by         character varying(100),
    updated_at         timestamp(6) with time zone,
    updated_by         character varying(100),
    deleted_at         timestamp(6) with time zone,
    deleted_by         character varying(100)
);

ALTER TABLE public.mst_probis_relation OWNER TO postgres;

CREATE SEQUENCE public.mst_probis_relation_probis_relation_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.mst_probis_relation_probis_relation_id_seq OWNER TO postgres;

ALTER SEQUENCE public.mst_probis_relation_probis_relation_id_seq OWNED BY public.mst_probis_relation.probis_relation_id;

CREATE TABLE public.mst_probis_stage
(
    stage_id          bigint                                                NOT NULL,
    probis_version_id bigint,
    stage_code        character varying(100)                                NOT NULL,
    stage_name        character varying(255)                                NOT NULL,
    stage_order       integer                                               NOT NULL,
    stage_type        character varying(100),
    actor_role_code   character varying(100),
    stage_desc        text,
    metadata_json     jsonb,
    expire_in         character varying(25),
    is_active         boolean                     DEFAULT true              NOT NULL,
    created_at        timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by        character varying(100),
    updated_at        timestamp(6) with time zone,
    updated_by        character varying(100),
    deleted_at        timestamp(6) with time zone,
    deleted_by        character varying(100)
);

ALTER TABLE public.mst_probis_stage OWNER TO postgres;

CREATE SEQUENCE public.mst_probis_stage_stage_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.mst_probis_stage_stage_id_seq OWNER TO postgres;

ALTER SEQUENCE public.mst_probis_stage_stage_id_seq OWNED BY public.mst_probis_stage.stage_id;

CREATE TABLE public.mst_probis_version
(
    probis_version_id      bigint                                                NOT NULL,
    probis_id              bigint,
    version_no             integer                                               NOT NULL,
    version_effective_date date,
    version_status         character varying(30)       DEFAULT 'DRAFT'::character varying NOT NULL,
    version_published_by   character varying(100),
    version_published_at   timestamp(6) with time zone,
    is_active              boolean                     DEFAULT true              NOT NULL,
    created_at             timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by             character varying(100),
    updated_at             timestamp(6) with time zone,
    updated_by             character varying(100),
    deleted_at             timestamp(6) with time zone,
    deleted_by             character varying(100)
);

ALTER TABLE public.mst_probis_version OWNER TO postgres;

CREATE SEQUENCE public.mst_probis_version_probis_version_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.mst_probis_version_probis_version_id_seq OWNER TO postgres;

ALTER SEQUENCE public.mst_probis_version_probis_version_id_seq OWNED BY public.mst_probis_version.probis_version_id;

CREATE TABLE public.wf_hi_flow
(
    flow_id          bigint                                                NOT NULL,
    instance_id      bigint                                                NOT NULL,
    work_order_id    bigint                                                NOT NULL,
    task_id          bigint,
    event_type       character varying(50)                                 NOT NULL,
    action_code      character varying(100),
    from_state_id    bigint,
    to_state_id      bigint,
    from_task_id     bigint,
    sequence_id      bigint,
    actor_user_id    bigint,
    actor_role_id    bigint,
    actor_org_id     bigint,
    assignee_user_id bigint,
    assignee_role_id bigint,
    comment          text,
    event_data_json  jsonb,
    is_active        boolean                     DEFAULT true              NOT NULL,
    created_at       timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by       character varying(100),
    updated_at       timestamp(6) with time zone,
    updated_by       character varying(100),
    deleted_at       timestamp(6) with time zone,
    deleted_by       character varying(100)
);

ALTER TABLE public.wf_hi_flow OWNER TO postgres;

CREATE TABLE public.wf_trx_instance
(
    instance_id          bigint                                                NOT NULL,
    workflow_id          bigint                                                NOT NULL,
    workflow_version_id  bigint                                                NOT NULL,
    work_order_id        bigint                                                NOT NULL,
    current_state_id     bigint,
    current_stage_id     bigint,
    instance_status      character varying(50)       DEFAULT 'RUNNING'::character varying NOT NULL,
    started_at           timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    complete_at          timestamp(6) with time zone,
    is_active            boolean                     DEFAULT true              NOT NULL,
    created_at           timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by           character varying(100),
    updated_at           timestamp(6) with time zone,
    updated_by           character varying(100),
    deleted_at           timestamp(6) with time zone,
    deleted_by           character varying(100),
    "mstProbisProbis_id" bigint
);

ALTER TABLE public.wf_trx_instance OWNER TO postgres;

CREATE TABLE public.wf_trx_task
(
    task_id          bigint                                                NOT NULL,
    instance_id      bigint                                                NOT NULL,
    work_order_id    bigint                                                NOT NULL,
    state_id         bigint                                                NOT NULL,
    stage_id         bigint,
    task_code        character varying(100)                                NOT NULL,
    task_name        character varying(255)                                NOT NULL,
    assigned_role_id bigint,
    assigned_user_id bigint,
    assigned_org_id  bigint,
    task_status      character varying(50)       DEFAULT 'OPEN'::character varying NOT NULL,
    claimed_at       timestamp(6) with time zone,
    completed_at     timestamp(6) with time zone,
    is_active        boolean                     DEFAULT true              NOT NULL,
    created_at       timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by       character varying(100),
    updated_at       timestamp(6) with time zone,
    updated_by       character varying(100),
    deleted_at       timestamp(6) with time zone,
    deleted_by       character varying(100)
);

ALTER TABLE public.wf_trx_task OWNER TO postgres;

CREATE TABLE public.wf_workflow_version
(
    workflow_version_id  bigint                                                NOT NULL,
    probis_version_id    bigint                                                NOT NULL,
    workflow_id          bigint                                                NOT NULL,
    version_no           character varying(5)                                  NOT NULL,
    status               character varying(30)       DEFAULT 'DRAFT'::character varying NOT NULL,
    definition_json      jsonb,
    effective_start_date date,
    effective_end_date   date,
    published_by_user_id bigint,
    published_at         timestamp(6) with time zone,
    is_active            boolean                     DEFAULT true              NOT NULL,
    created_at           timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by           character varying(100),
    updated_at           timestamp(6) with time zone,
    updated_by           character varying(100),
    deleted_at           timestamp(6) with time zone,
    deleted_by           character varying(100)
);

ALTER TABLE public.wf_workflow_version OWNER TO postgres;

CREATE VIEW public.view_probis_member AS
WITH member_candidates AS (SELECT ppo.probis_id,
                                  p.probis_name,
                                  lower((p.probis_code)::text) AS probis_code,
                                  p.probis_status,
                                  u.user_id,
                                  (
                                      CASE
                                          WHEN ((ppo.permission_mode)::text = 'OWNER'::text)
        THEN 'owner'::text
        ELSE 'viewer'::text
END
)::character varying(20) AS type,
                CASE
                    WHEN ((ppo.permission_mode)::text = 'OWNER'::text) THEN 30
                    ELSE 10
END
AS type_priority
           FROM ((public.mst_probis_permission_org ppo
             JOIN public.mst_probis p ON ((p.probis_id = ppo.probis_id)))
             JOIN public.app_user u ON (((u.org_division_id = ppo.probis_org_id) AND (u.is_active = true) AND (u.deleted_at IS NULL))))
          WHERE ((ppo.is_active = true) AND (ppo.deleted_at IS NULL))
        UNION ALL
SELECT pv.probis_id,
       p.probis_name,
       lower((p.probis_code)::text) AS probis_code,
       p.probis_status,
       t.assigned_user_id           AS user_id,
       'contributor'::character varying(20) AS type,
            20 AS type_priority
FROM ((((public.wf_trx_task t
    JOIN public.wf_trx_instance i ON ((i.instance_id = t.instance_id)))
    JOIN public.wf_workflow_version wv ON ((wv.workflow_version_id = i.workflow_version_id)))
    JOIN public.mst_probis_version pv ON ((pv.probis_version_id = wv.probis_version_id)))
    JOIN public.mst_probis p ON ((p.probis_id = pv.probis_id)))
WHERE ((t.assigned_user_id IS NOT NULL) AND (t.deleted_at IS NULL) AND (i.deleted_at IS NULL))
UNION ALL
SELECT pv.probis_id,
       p.probis_name,
       lower((p.probis_code)::text) AS probis_code,
       p.probis_status,
       h.actor_user_id              AS user_id,
       'contributor'::character varying(20) AS type,
            20 AS type_priority
FROM ((((public.wf_hi_flow h
    JOIN public.wf_trx_instance i ON ((i.instance_id = h.instance_id)))
    JOIN public.wf_workflow_version wv ON ((wv.workflow_version_id = i.workflow_version_id)))
    JOIN public.mst_probis_version pv ON ((pv.probis_version_id = wv.probis_version_id)))
    JOIN public.mst_probis p ON ((p.probis_id = pv.probis_id)))
WHERE ((h.actor_user_id IS NOT NULL)
  AND (h.deleted_at IS NULL)
  AND (i.deleted_at IS NULL))
    )
    , ranked_member AS (
SELECT mc.probis_id, mc.probis_name, mc.probis_code, mc.probis_status, 'ti ti-book-2'::text AS probis_icon, mc.user_id, mc.type, mc.type_priority, row_number() OVER (PARTITION BY mc.probis_id, mc.user_id ORDER BY mc.type_priority DESC, mc.type) AS row_no
FROM member_candidates mc
    )
SELECT probis_id,
       probis_name,
       probis_code,
       probis_status,
       probis_icon,
       user_id,
       type
FROM ranked_member
WHERE (row_no = 1);


ALTER
VIEW public.view_probis_member OWNER TO postgres;


CREATE TABLE public.wf_action
(
    action_id     bigint                                                NOT NULL,
    action_code   character varying(25)                                 NOT NULL,
    action_name   character varying(255)                                NOT NULL,
    action_type   character varying(100),
    requires_note boolean                     DEFAULT false             NOT NULL,
    is_active     boolean                     DEFAULT true              NOT NULL,
    created_at    timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by    character varying(100),
    updated_at    timestamp(6) with time zone,
    updated_by    character varying(100),
    deleted_at    timestamp(6) with time zone,
    deleted_by    character varying(100),
    style_json    jsonb
);

ALTER TABLE public.wf_action OWNER TO postgres;

CREATE SEQUENCE public.wf_action_action_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.wf_action_action_id_seq OWNER TO postgres;

ALTER SEQUENCE public.wf_action_action_id_seq OWNED BY public.wf_action.action_id;

CREATE TABLE public.wf_assignment_rule
(
    assignment_rule_id  bigint                                                NOT NULL,
    workflow_version_id bigint                                                NOT NULL,
    state_id            bigint                                                NOT NULL,
    role_id             bigint,
    resolver_type       character varying(100),
    resolver_json       jsonb,
    rule_code           character varying(100),
    is_active           boolean                     DEFAULT true              NOT NULL,
    created_at          timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by          character varying(100),
    updated_at          timestamp(6) with time zone,
    updated_by          character varying(100),
    deleted_at          timestamp(6) with time zone,
    deleted_by          character varying(100)
);

ALTER TABLE public.wf_assignment_rule OWNER TO postgres;

CREATE SEQUENCE public.wf_assignment_rule_assignment_rule_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.wf_assignment_rule_assignment_rule_id_seq OWNER TO postgres;

ALTER SEQUENCE public.wf_assignment_rule_assignment_rule_id_seq OWNED BY public.wf_assignment_rule.assignment_rule_id;

CREATE TABLE public.wf_bpmn_artifact
(
    bpmn_artifact_id    bigint                                                NOT NULL,
    workflow_version_id bigint                                                NOT NULL,
    probis_version_id   bigint                                                NOT NULL,
    file_name           character varying(250)                                NOT NULL,
    bucket_name         character varying(100),
    object_key          character varying(500),
    checksum_sha256     character varying(100),
    parsed_status       character varying(30),
    parsed_result_json  jsonb,
    uploaded_by         bigint,
    uploaded_at         timestamp(6) with time zone,
    is_active           boolean                     DEFAULT true              NOT NULL,
    created_at          timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by          character varying(100),
    updated_at          timestamp(6) with time zone,
    updated_by          character varying(100),
    deleted_at          timestamp(6) with time zone,
    deleted_by          character varying(100)
);

ALTER TABLE public.wf_bpmn_artifact OWNER TO postgres;

CREATE SEQUENCE public.wf_bpmn_artifact_bpmn_artifact_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.wf_bpmn_artifact_bpmn_artifact_id_seq OWNER TO postgres;

ALTER SEQUENCE public.wf_bpmn_artifact_bpmn_artifact_id_seq OWNED BY public.wf_bpmn_artifact.bpmn_artifact_id;

CREATE TABLE public.wf_bpmn_mapping
(
    bpmn_mapping_id   bigint                                                NOT NULL,
    bpmn_artifact_id  bigint                                                NOT NULL,
    bpmn_element_id   character varying(255)                                NOT NULL,
    bpmn_element_type character varying(100),
    bpmn_element_name character varying(255),
    state_id          bigint,
    transition_id     bigint,
    mapping_json      jsonb,
    is_active         boolean                     DEFAULT true              NOT NULL,
    created_at        timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by        character varying(100),
    updated_at        timestamp(6) with time zone,
    updated_by        character varying(100),
    deleted_at        timestamp(6) with time zone,
    deleted_by        character varying(100)
);

ALTER TABLE public.wf_bpmn_mapping OWNER TO postgres;

CREATE SEQUENCE public.wf_bpmn_mapping_bpmn_mapping_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.wf_bpmn_mapping_bpmn_mapping_id_seq OWNER TO postgres;

ALTER SEQUENCE public.wf_bpmn_mapping_bpmn_mapping_id_seq OWNED BY public.wf_bpmn_mapping.bpmn_mapping_id;

CREATE TABLE public.wf_document_requirement
(
    doc_requirement_id  bigint                                                NOT NULL,
    workflow_version_id bigint                                                NOT NULL,
    state_id            bigint                                                NOT NULL,
    document_type_code  character varying(50)                                 NOT NULL,
    document_name       character varying(150)                                NOT NULL,
    is_required         boolean                     DEFAULT false             NOT NULL,
    max_file_size_mb    integer,
    allowed_extension   character varying(255),
    is_active           boolean                     DEFAULT true              NOT NULL,
    created_at          timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by          character varying(100),
    updated_at          timestamp(6) with time zone,
    updated_by          character varying(100),
    deleted_at          timestamp(6) with time zone,
    deleted_by          character varying(100)
);

ALTER TABLE public.wf_document_requirement OWNER TO postgres;

CREATE SEQUENCE public.wf_document_requirement_doc_requirement_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.wf_document_requirement_doc_requirement_id_seq OWNER TO postgres;

ALTER SEQUENCE public.wf_document_requirement_doc_requirement_id_seq OWNED BY public.wf_document_requirement.doc_requirement_id;

CREATE SEQUENCE public.wf_hi_flow_flow_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.wf_hi_flow_flow_id_seq OWNER TO postgres;

ALTER SEQUENCE public.wf_hi_flow_flow_id_seq OWNED BY public.wf_hi_flow.flow_id;

CREATE TABLE public.wf_sequence
(
    sequence_id         bigint                                                NOT NULL,
    workflow_version_id bigint                                                NOT NULL,
    source_state_id     bigint                                                NOT NULL,
    target_state_id     bigint                                                NOT NULL,
    expression_json     jsonb,
    bpmn_sequence_id    character varying(250),
    condition_label     character varying(255),
    display_order       integer,
    is_active           boolean                     DEFAULT true              NOT NULL,
    created_at          timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by          character varying(100),
    updated_at          timestamp(6) with time zone,
    updated_by          character varying(100),
    deleted_at          timestamp(6) with time zone,
    deleted_by          character varying(100)
);

ALTER TABLE public.wf_sequence OWNER TO postgres;

CREATE SEQUENCE public.wf_sequence_sequence_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.wf_sequence_sequence_id_seq OWNER TO postgres;

ALTER SEQUENCE public.wf_sequence_sequence_id_seq OWNED BY public.wf_sequence.sequence_id;

CREATE TABLE public.wf_sla_policy
(
    sla_policy_id             bigint                                                NOT NULL,
    workflow_version_id       bigint                                                NOT NULL,
    state_id                  bigint                                                NOT NULL,
    sla_hours                 integer                                               NOT NULL,
    calendar_type             character varying(20)       DEFAULT 'WORKDAY'::character varying NOT NULL,
    warning_threshold_percent smallint,
    breach_action             character varying(50),
    is_active                 boolean                     DEFAULT true              NOT NULL,
    created_at                timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by                character varying(100),
    updated_at                timestamp(6) with time zone,
    updated_by                character varying(100),
    deleted_at                timestamp(6) with time zone,
    deleted_by                character varying(100)
);

ALTER TABLE public.wf_sla_policy OWNER TO postgres;

CREATE SEQUENCE public.wf_sla_policy_sla_policy_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.wf_sla_policy_sla_policy_id_seq OWNER TO postgres;

ALTER SEQUENCE public.wf_sla_policy_sla_policy_id_seq OWNED BY public.wf_sla_policy.sla_policy_id;

CREATE TABLE public.wf_state
(
    state_id            bigint                                                NOT NULL,
    workflow_version_id bigint                                                NOT NULL,
    state_code          character varying(125)                                NOT NULL,
    state_name          character varying(255)                                NOT NULL,
    stage_id            bigint,
    state_type          character varying(100),
    is_initial          boolean                     DEFAULT false             NOT NULL,
    is_final            boolean                     DEFAULT false             NOT NULL,
    actor_role_id       bigint,
    actor_org_type      character varying(20),
    sla_hours           integer,
    allow_claim         boolean                     DEFAULT false             NOT NULL,
    allow_reassign      boolean                     DEFAULT false             NOT NULL,
    display_order       integer,
    bpmn_element_id     character varying(255),
    metadata_json       jsonb,
    is_active           boolean                     DEFAULT true              NOT NULL,
    created_at          timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by          character varying(100),
    updated_at          timestamp(6) with time zone,
    updated_by          character varying(100),
    deleted_at          timestamp(6) with time zone,
    deleted_by          character varying(100)
);

ALTER TABLE public.wf_state OWNER TO postgres;

CREATE TABLE public.wf_state_form_mapping
(
    state_form_mapping_id bigint                                                NOT NULL,
    workflow_version_id   bigint                                                NOT NULL,
    state_id              bigint                                                NOT NULL,
    form_version_id       bigint                                                NOT NULL,
    mapping_type          character varying(30)       DEFAULT 'EDIT'::character varying NOT NULL,
    is_required           boolean                     DEFAULT false             NOT NULL,
    display_order         integer,
    is_active             boolean                     DEFAULT true              NOT NULL,
    created_at            timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by            character varying(100),
    updated_at            timestamp(6) with time zone,
    updated_by            character varying(100),
    deleted_at            timestamp(6) with time zone,
    deleted_by            character varying(100)
);

ALTER TABLE public.wf_state_form_mapping OWNER TO postgres;

CREATE SEQUENCE public.wf_state_form_mapping_state_form_mapping_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.wf_state_form_mapping_state_form_mapping_id_seq OWNER TO postgres;

ALTER SEQUENCE public.wf_state_form_mapping_state_form_mapping_id_seq OWNED BY public.wf_state_form_mapping.state_form_mapping_id;

CREATE SEQUENCE public.wf_state_state_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.wf_state_state_id_seq OWNER TO postgres;

ALTER SEQUENCE public.wf_state_state_id_seq OWNED BY public.wf_state.state_id;

CREATE TABLE public.wf_transition
(
    transition_id       bigint                                                NOT NULL,
    workflow_version_id bigint                                                NOT NULL,
    transition_code     character varying(105)                                NOT NULL,
    transition_name     character varying(255)                                NOT NULL,
    transition_type     character varying(50),
    from_state_id       bigint                                                NOT NULL,
    action_id           bigint,
    to_state_id         bigint                                                NOT NULL,
    allowed_role_id     bigint,
    guard_rule_json     jsonb,
    post_action_json    jsonb,
    is_auto_transition  boolean                     DEFAULT false             NOT NULL,
    is_event_transition boolean                     DEFAULT false             NOT NULL,
    display_order       smallint,
    is_active           boolean                     DEFAULT true              NOT NULL,
    created_at          timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by          character varying(100),
    updated_at          timestamp(6) with time zone,
    updated_by          character varying(100),
    deleted_at          timestamp(6) with time zone,
    deleted_by          character varying(100)
);

ALTER TABLE public.wf_transition OWNER TO postgres;

CREATE SEQUENCE public.wf_transition_transition_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.wf_transition_transition_id_seq OWNER TO postgres;

ALTER SEQUENCE public.wf_transition_transition_id_seq OWNED BY public.wf_transition.transition_id;

CREATE SEQUENCE public.wf_trx_instance_instance_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.wf_trx_instance_instance_id_seq OWNER TO postgres;

ALTER SEQUENCE public.wf_trx_instance_instance_id_seq OWNED BY public.wf_trx_instance.instance_id;

CREATE SEQUENCE public.wf_trx_task_task_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.wf_trx_task_task_id_seq OWNER TO postgres;

ALTER SEQUENCE public.wf_trx_task_task_id_seq OWNED BY public.wf_trx_task.task_id;

CREATE TABLE public.wf_workflow
(
    workflow_id        bigint                                                NOT NULL,
    workflow_code      character varying(100)                                NOT NULL,
    workflow_name      character varying(255)                                NOT NULL,
    description        text,
    current_version_id bigint,
    status             character varying(15)       DEFAULT 'DRAFT'::character varying NOT NULL,
    is_active          boolean                     DEFAULT true              NOT NULL,
    created_at         timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by         character varying(100),
    updated_at         timestamp(6) with time zone,
    updated_by         character varying(100),
    deleted_at         timestamp(6) with time zone,
    deleted_by         character varying(100)
);

ALTER TABLE public.wf_workflow OWNER TO postgres;

CREATE SEQUENCE public.wf_workflow_version_workflow_version_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.wf_workflow_version_workflow_version_id_seq OWNER TO postgres;

ALTER SEQUENCE public.wf_workflow_version_workflow_version_id_seq OWNED BY public.wf_workflow_version.workflow_version_id;

CREATE SEQUENCE public.wf_workflow_workflow_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.wf_workflow_workflow_id_seq OWNER TO postgres;

ALTER SEQUENCE public.wf_workflow_workflow_id_seq OWNED BY public.wf_workflow.workflow_id;

CREATE TABLE public.work_order
(
    work_order_id             bigint                                                NOT NULL,
    instance_id               bigint,
    current_state_id          bigint,
    current_stage_id          bigint,
    work_order_no             character varying(50)                                 NOT NULL,
    work_order_title          character varying(255)                                NOT NULL,
    work_order_type           character varying(150),
    work_order_category       character varying(150),
    initiator_user_id         bigint,
    initiator_org_division_id bigint,
    owner_user_id             bigint,
    owner_org_division_id     bigint,
    priority                  character varying(50),
    work_order_status         character varying(30)       DEFAULT 'DRAFT'::character varying NOT NULL,
    is_active                 boolean                     DEFAULT true              NOT NULL,
    created_at                timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by                character varying(100),
    updated_at                timestamp(6) with time zone,
    updated_by                character varying(100),
    deleted_at                timestamp(6) with time zone,
    deleted_by                character varying(100),
    probis_version_id         bigint                                                NOT NULL,
    workflow_version_id       bigint
);

ALTER TABLE public.work_order OWNER TO postgres;

CREATE TABLE public.work_order_attachment
(
    attachment_id   bigint                                                NOT NULL,
    work_order_id   bigint                                                NOT NULL,
    instance_id     bigint,
    task_id         bigint,
    submission_id   bigint,
    attachment_type character varying(50),
    file_name       character varying(255)                                NOT NULL,
    mime_type       character varying(150),
    file_size_bytes bigint,
    bucket_name     character varying(150),
    object_key      character varying(500),
    uploaded_by     bigint,
    uploaded_at     timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    is_active       boolean                     DEFAULT true              NOT NULL,
    created_at      timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by      character varying(100),
    updated_at      timestamp(6) with time zone,
    updated_by      character varying(100),
    deleted_at      timestamp(6) with time zone,
    deleted_by      character varying(100)
);

ALTER TABLE public.work_order_attachment OWNER TO postgres;

CREATE SEQUENCE public.work_order_attachment_attachment_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.work_order_attachment_attachment_id_seq OWNER TO postgres;

ALTER SEQUENCE public.work_order_attachment_attachment_id_seq OWNED BY public.work_order_attachment.attachment_id;

CREATE TABLE public.work_order_form
(
    submission_id          bigint                                                NOT NULL,
    work_order_id          bigint                                                NOT NULL,
    instance_id            bigint,
    task_id                bigint,
    state_id               bigint,
    stage_id               bigint,
    form_id                bigint                                                NOT NULL,
    form_version_id        bigint                                                NOT NULL,
    submission_no          integer                     DEFAULT 1                 NOT NULL,
    submission_status      character varying(30)       DEFAULT 'DRAFT'::character varying NOT NULL,
    submission_type        character varying(30)       DEFAULT 'CREATE'::character varying NOT NULL,
    data_json              jsonb                       DEFAULT '{}'::jsonb NOT NULL,
    metadata_snapshot_json jsonb,
    is_active              boolean                     DEFAULT true              NOT NULL,
    created_at             timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by             character varying(100),
    updated_at             timestamp(6) with time zone,
    updated_by             character varying(100),
    deleted_at             timestamp(6) with time zone,
    deleted_by             character varying(100)
);

ALTER TABLE public.work_order_form OWNER TO postgres;

CREATE SEQUENCE public.work_order_form_submission_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.work_order_form_submission_id_seq OWNER TO postgres;

ALTER SEQUENCE public.work_order_form_submission_id_seq OWNED BY public.work_order_form.submission_id;

CREATE TABLE public.work_order_value
(
    submission_value_id bigint                                                NOT NULL,
    submission_id       bigint                                                NOT NULL,
    work_order_id       bigint                                                NOT NULL,
    form_version_id     bigint                                                NOT NULL,
    field_id            bigint,
    field_key           character varying(100)                                NOT NULL,
    value_text          text,
    value_number        numeric(30, 10),
    value_date          date,
    value_timestamp     timestamp(6) with time zone,
    value_boolean       boolean,
    value_json          jsonb,
    attachment_id       bigint,
    is_active           boolean                     DEFAULT true              NOT NULL,
    created_at          timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by          character varying(100),
    updated_at          timestamp(6) with time zone,
    updated_by          character varying(100),
    deleted_at          timestamp(6) with time zone,
    deleted_by          character varying(100)
);

ALTER TABLE public.work_order_value OWNER TO postgres;

CREATE SEQUENCE public.work_order_value_submission_value_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.work_order_value_submission_value_id_seq OWNER TO postgres;

ALTER SEQUENCE public.work_order_value_submission_value_id_seq OWNED BY public.work_order_value.submission_value_id;

CREATE SEQUENCE public.work_order_work_order_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;

ALTER SEQUENCE public.work_order_work_order_id_seq OWNER TO postgres;

ALTER SEQUENCE public.work_order_work_order_id_seq OWNED BY public.work_order.work_order_id;

ALTER TABLE ONLY public.app_audit_log ALTER COLUMN audit_id SET DEFAULT nextval('public.app_audit_log_audit_id_seq'::regclass);

ALTER TABLE ONLY public.app_config ALTER COLUMN config_id SET DEFAULT nextval('public.app_config_config_id_seq'::regclass);

ALTER TABLE ONLY public.app_notification ALTER COLUMN notification_id SET DEFAULT nextval('public.app_notification_notification_id_seq'::regclass);

ALTER TABLE ONLY public.app_organization_division ALTER COLUMN org_division_id SET DEFAULT nextval('public.app_organization_division_org_division_id_seq'::regclass);

ALTER TABLE ONLY public.app_organization_division ALTER COLUMN org_unit_id SET DEFAULT nextval('public.app_organization_division_org_unit_id_seq'::regclass);

ALTER TABLE ONLY public.app_organization_unit ALTER COLUMN org_unit_id SET DEFAULT nextval('public.app_organization_unit_org_unit_id_seq'::regclass);

ALTER TABLE ONLY public.app_permission ALTER COLUMN permission_id SET DEFAULT nextval('public.app_permission_permission_id_seq'::regclass);

ALTER TABLE ONLY public.app_reference ALTER COLUMN reference_id SET DEFAULT nextval('public.app_reference_reference_id_seq'::regclass);

ALTER TABLE ONLY public.app_role ALTER COLUMN role_id SET DEFAULT nextval('public.app_role_role_id_seq'::regclass);

ALTER TABLE ONLY public.app_role_permission ALTER COLUMN role_permission_id SET DEFAULT nextval('public.app_role_permission_role_permission_id_seq'::regclass);

ALTER TABLE ONLY public.app_user ALTER COLUMN user_id SET DEFAULT nextval('public.app_user_user_id_seq'::regclass);

ALTER TABLE ONLY public.md_form ALTER COLUMN form_id SET DEFAULT nextval('public.md_form_form_id_seq'::regclass);

ALTER TABLE ONLY public.md_form_data_source ALTER COLUMN data_source_id SET DEFAULT nextval('public.md_form_data_source_data_source_id_seq'::regclass);

ALTER TABLE ONLY public.md_form_field ALTER COLUMN field_id SET DEFAULT nextval('public.md_form_field_field_id_seq'::regclass);

ALTER TABLE ONLY public.md_form_field_data_source ALTER COLUMN field_data_source_id SET DEFAULT nextval('public.md_form_field_data_source_field_data_source_id_seq'::regclass);

ALTER TABLE ONLY public.md_form_field_option ALTER COLUMN option_id SET DEFAULT nextval('public.md_form_field_option_option_id_seq'::regclass);

ALTER TABLE ONLY public.md_form_permission ALTER COLUMN form_permission_id SET DEFAULT nextval('public.md_form_permission_form_permission_id_seq'::regclass);

ALTER TABLE ONLY public.md_form_validation_rule ALTER COLUMN validation_rule_id SET DEFAULT nextval('public.md_form_validation_rule_validation_rule_id_seq'::regclass);

ALTER TABLE ONLY public.md_form_version ALTER COLUMN form_version_id SET DEFAULT nextval('public.md_form_version_form_version_id_seq'::regclass);

ALTER TABLE ONLY public.md_form_visibility_rule ALTER COLUMN visibility_rule_id SET DEFAULT nextval('public.md_form_visibility_rule_visibility_rule_id_seq'::regclass);

ALTER TABLE ONLY public.mst_probis ALTER COLUMN probis_id SET DEFAULT nextval('public.mst_probis_probis_id_seq'::regclass);

ALTER TABLE ONLY public.mst_probis_permission_org ALTER COLUMN probis_permission_id SET DEFAULT nextval('public.mst_probis_permission_org_probis_permission_id_seq'::regclass);

ALTER TABLE ONLY public.mst_probis_relation ALTER COLUMN probis_relation_id SET DEFAULT nextval('public.mst_probis_relation_probis_relation_id_seq'::regclass);

ALTER TABLE ONLY public.mst_probis_stage ALTER COLUMN stage_id SET DEFAULT nextval('public.mst_probis_stage_stage_id_seq'::regclass);

ALTER TABLE ONLY public.mst_probis_version ALTER COLUMN probis_version_id SET DEFAULT nextval('public.mst_probis_version_probis_version_id_seq'::regclass);

ALTER TABLE ONLY public.wf_action ALTER COLUMN action_id SET DEFAULT nextval('public.wf_action_action_id_seq'::regclass);

ALTER TABLE ONLY public.wf_assignment_rule ALTER COLUMN assignment_rule_id SET DEFAULT nextval('public.wf_assignment_rule_assignment_rule_id_seq'::regclass);

ALTER TABLE ONLY public.wf_bpmn_artifact ALTER COLUMN bpmn_artifact_id SET DEFAULT nextval('public.wf_bpmn_artifact_bpmn_artifact_id_seq'::regclass);

ALTER TABLE ONLY public.wf_bpmn_mapping ALTER COLUMN bpmn_mapping_id SET DEFAULT nextval('public.wf_bpmn_mapping_bpmn_mapping_id_seq'::regclass);

ALTER TABLE ONLY public.wf_document_requirement ALTER COLUMN doc_requirement_id SET DEFAULT nextval('public.wf_document_requirement_doc_requirement_id_seq'::regclass);

ALTER TABLE ONLY public.wf_hi_flow ALTER COLUMN flow_id SET DEFAULT nextval('public.wf_hi_flow_flow_id_seq'::regclass);

ALTER TABLE ONLY public.wf_sequence ALTER COLUMN sequence_id SET DEFAULT nextval('public.wf_sequence_sequence_id_seq'::regclass);

ALTER TABLE ONLY public.wf_sla_policy ALTER COLUMN sla_policy_id SET DEFAULT nextval('public.wf_sla_policy_sla_policy_id_seq'::regclass);

ALTER TABLE ONLY public.wf_state ALTER COLUMN state_id SET DEFAULT nextval('public.wf_state_state_id_seq'::regclass);

ALTER TABLE ONLY public.wf_state_form_mapping ALTER COLUMN state_form_mapping_id SET DEFAULT nextval('public.wf_state_form_mapping_state_form_mapping_id_seq'::regclass);

ALTER TABLE ONLY public.wf_transition ALTER COLUMN transition_id SET DEFAULT nextval('public.wf_transition_transition_id_seq'::regclass);

ALTER TABLE ONLY public.wf_trx_instance ALTER COLUMN instance_id SET DEFAULT nextval('public.wf_trx_instance_instance_id_seq'::regclass);

ALTER TABLE ONLY public.wf_trx_task ALTER COLUMN task_id SET DEFAULT nextval('public.wf_trx_task_task_id_seq'::regclass);

ALTER TABLE ONLY public.wf_workflow ALTER COLUMN workflow_id SET DEFAULT nextval('public.wf_workflow_workflow_id_seq'::regclass);

ALTER TABLE ONLY public.wf_workflow_version ALTER COLUMN workflow_version_id SET DEFAULT nextval('public.wf_workflow_version_workflow_version_id_seq'::regclass);

ALTER TABLE ONLY public.work_order ALTER COLUMN work_order_id SET DEFAULT nextval('public.work_order_work_order_id_seq'::regclass);

ALTER TABLE ONLY public.work_order_attachment ALTER COLUMN attachment_id SET DEFAULT nextval('public.work_order_attachment_attachment_id_seq'::regclass);

ALTER TABLE ONLY public.work_order_form ALTER COLUMN submission_id SET DEFAULT nextval('public.work_order_form_submission_id_seq'::regclass);

ALTER TABLE ONLY public.work_order_value ALTER COLUMN submission_value_id SET DEFAULT nextval('public.work_order_value_submission_value_id_seq'::regclass);

SELECT pg_catalog.setval('public.app_audit_log_audit_id_seq', 1, false);

SELECT pg_catalog.setval('public.app_config_config_id_seq', 1, false);

SELECT pg_catalog.setval('public.app_notification_notification_id_seq', 1, false);

SELECT pg_catalog.setval('public.app_organization_division_org_division_id_seq', 1, false);

SELECT pg_catalog.setval('public.app_organization_division_org_unit_id_seq', 1, false);

SELECT pg_catalog.setval('public.app_organization_unit_org_unit_id_seq', 1, false);

SELECT pg_catalog.setval('public.app_permission_permission_id_seq', 1, false);

SELECT pg_catalog.setval('public.app_reference_reference_id_seq', 1, false);

SELECT pg_catalog.setval('public.app_role_permission_role_permission_id_seq', 1, false);

SELECT pg_catalog.setval('public.app_role_role_id_seq', 1, false);

SELECT pg_catalog.setval('public.app_user_user_id_seq', 1, false);

SELECT pg_catalog.setval('public.md_form_data_source_data_source_id_seq', 1, false);

SELECT pg_catalog.setval('public.md_form_field_data_source_field_data_source_id_seq', 1, false);

SELECT pg_catalog.setval('public.md_form_field_field_id_seq', 1, false);

SELECT pg_catalog.setval('public.md_form_field_option_option_id_seq', 1, false);

SELECT pg_catalog.setval('public.md_form_form_id_seq', 1, false);

SELECT pg_catalog.setval('public.md_form_permission_form_permission_id_seq', 1, false);

SELECT pg_catalog.setval('public.md_form_validation_rule_validation_rule_id_seq', 1, false);

SELECT pg_catalog.setval('public.md_form_version_form_version_id_seq', 1, false);

SELECT pg_catalog.setval('public.md_form_visibility_rule_visibility_rule_id_seq', 1, false);

SELECT pg_catalog.setval('public.mst_probis_permission_org_probis_permission_id_seq', 1, false);

SELECT pg_catalog.setval('public.mst_probis_probis_id_seq', 1, false);

SELECT pg_catalog.setval('public.mst_probis_relation_probis_relation_id_seq', 1, false);

SELECT pg_catalog.setval('public.mst_probis_stage_stage_id_seq', 1, false);

SELECT pg_catalog.setval('public.mst_probis_version_probis_version_id_seq', 1, false);

SELECT pg_catalog.setval('public.wf_action_action_id_seq', 1, false);

SELECT pg_catalog.setval('public.wf_assignment_rule_assignment_rule_id_seq', 1, false);

SELECT pg_catalog.setval('public.wf_bpmn_artifact_bpmn_artifact_id_seq', 1, false);

SELECT pg_catalog.setval('public.wf_bpmn_mapping_bpmn_mapping_id_seq', 1, false);

SELECT pg_catalog.setval('public.wf_document_requirement_doc_requirement_id_seq', 1, false);

SELECT pg_catalog.setval('public.wf_hi_flow_flow_id_seq', 1, false);

SELECT pg_catalog.setval('public.wf_sequence_sequence_id_seq', 1, false);

SELECT pg_catalog.setval('public.wf_sla_policy_sla_policy_id_seq', 1, false);

SELECT pg_catalog.setval('public.wf_state_form_mapping_state_form_mapping_id_seq', 1, false);

SELECT pg_catalog.setval('public.wf_state_state_id_seq', 1, false);

SELECT pg_catalog.setval('public.wf_transition_transition_id_seq', 1, false);

SELECT pg_catalog.setval('public.wf_trx_instance_instance_id_seq', 1, false);

SELECT pg_catalog.setval('public.wf_trx_task_task_id_seq', 1, false);

SELECT pg_catalog.setval('public.wf_workflow_version_workflow_version_id_seq', 1, false);

SELECT pg_catalog.setval('public.wf_workflow_workflow_id_seq', 1, false);

SELECT pg_catalog.setval('public.work_order_attachment_attachment_id_seq', 1, false);

SELECT pg_catalog.setval('public.work_order_form_submission_id_seq', 1, false);

SELECT pg_catalog.setval('public.work_order_value_submission_value_id_seq', 1, false);

SELECT pg_catalog.setval('public.work_order_work_order_id_seq', 1, false);

ALTER TABLE ONLY public.app_audit_log
    ADD CONSTRAINT app_audit_log_pkey PRIMARY KEY (audit_id);

ALTER TABLE ONLY public.app_config
    ADD CONSTRAINT app_config_pkey PRIMARY KEY (config_id);

ALTER TABLE ONLY public.app_notification
    ADD CONSTRAINT app_notification_pkey PRIMARY KEY (notification_id);

ALTER TABLE ONLY public.app_organization_division
    ADD CONSTRAINT app_organization_division_pkey PRIMARY KEY (org_division_id);

ALTER TABLE ONLY public.app_organization_unit
    ADD CONSTRAINT app_organization_unit_pkey PRIMARY KEY (org_unit_id);

ALTER TABLE ONLY public.app_permission
    ADD CONSTRAINT app_permission_pkey PRIMARY KEY (permission_id);

ALTER TABLE ONLY public.app_reference
    ADD CONSTRAINT app_reference_pkey PRIMARY KEY (reference_id);

ALTER TABLE ONLY public.app_role_permission
    ADD CONSTRAINT app_role_permission_pkey PRIMARY KEY (role_permission_id);

ALTER TABLE ONLY public.app_role
    ADD CONSTRAINT app_role_pkey PRIMARY KEY (role_id);

ALTER TABLE ONLY public.app_user
    ADD CONSTRAINT app_user_pkey PRIMARY KEY (user_id);

ALTER TABLE ONLY public.md_form_data_source
    ADD CONSTRAINT md_form_data_source_pkey PRIMARY KEY (data_source_id);

ALTER TABLE ONLY public.md_form_field_data_source
    ADD CONSTRAINT md_form_field_data_source_pkey PRIMARY KEY (field_data_source_id);

ALTER TABLE ONLY public.md_form_field_option
    ADD CONSTRAINT md_form_field_option_pkey PRIMARY KEY (option_id);

ALTER TABLE ONLY public.md_form_field
    ADD CONSTRAINT md_form_field_pkey PRIMARY KEY (field_id);

ALTER TABLE ONLY public.md_form_permission
    ADD CONSTRAINT md_form_permission_pkey PRIMARY KEY (form_permission_id);

ALTER TABLE ONLY public.md_form
    ADD CONSTRAINT md_form_pkey PRIMARY KEY (form_id);

ALTER TABLE ONLY public.md_form_validation_rule
    ADD CONSTRAINT md_form_validation_rule_pkey PRIMARY KEY (validation_rule_id);

ALTER TABLE ONLY public.md_form_version
    ADD CONSTRAINT md_form_version_pkey PRIMARY KEY (form_version_id);

ALTER TABLE ONLY public.md_form_visibility_rule
    ADD CONSTRAINT md_form_visibility_rule_pkey PRIMARY KEY (visibility_rule_id);

ALTER TABLE ONLY public.mst_probis_permission_org
    ADD CONSTRAINT mst_probis_permission_org_pkey PRIMARY KEY (probis_permission_id);

ALTER TABLE ONLY public.mst_probis
    ADD CONSTRAINT mst_probis_pkey PRIMARY KEY (probis_id);

ALTER TABLE ONLY public.mst_probis_relation
    ADD CONSTRAINT mst_probis_relation_pkey PRIMARY KEY (probis_relation_id);

ALTER TABLE ONLY public.mst_probis_stage
    ADD CONSTRAINT mst_probis_stage_pkey PRIMARY KEY (stage_id);

ALTER TABLE ONLY public.mst_probis_version
    ADD CONSTRAINT mst_probis_version_pkey PRIMARY KEY (probis_version_id);

ALTER TABLE ONLY public.app_user_role
    ADD CONSTRAINT pk_app_user_role PRIMARY KEY (user_id, role_id, scope_type, effective_start_date);

ALTER TABLE ONLY public.bpmn_reference_nodes
    ADD CONSTRAINT pk_bpmn_reference_nodes PRIMARY KEY (process_id, element_id);

ALTER TABLE ONLY public.wf_action
    ADD CONSTRAINT wf_action_pkey PRIMARY KEY (action_id);

ALTER TABLE ONLY public.wf_assignment_rule
    ADD CONSTRAINT wf_assignment_rule_pkey PRIMARY KEY (assignment_rule_id);

ALTER TABLE ONLY public.wf_bpmn_artifact
    ADD CONSTRAINT wf_bpmn_artifact_pkey PRIMARY KEY (bpmn_artifact_id);

ALTER TABLE ONLY public.wf_bpmn_mapping
    ADD CONSTRAINT wf_bpmn_mapping_pkey PRIMARY KEY (bpmn_mapping_id);

ALTER TABLE ONLY public.wf_document_requirement
    ADD CONSTRAINT wf_document_requirement_pkey PRIMARY KEY (doc_requirement_id);

ALTER TABLE ONLY public.wf_hi_flow
    ADD CONSTRAINT wf_hi_flow_pkey PRIMARY KEY (flow_id);

ALTER TABLE ONLY public.wf_sequence
    ADD CONSTRAINT wf_sequence_pkey PRIMARY KEY (sequence_id);

ALTER TABLE ONLY public.wf_sla_policy
    ADD CONSTRAINT wf_sla_policy_pkey PRIMARY KEY (sla_policy_id);

ALTER TABLE ONLY public.wf_state_form_mapping
    ADD CONSTRAINT wf_state_form_mapping_pkey PRIMARY KEY (state_form_mapping_id);

ALTER TABLE ONLY public.wf_state
    ADD CONSTRAINT wf_state_pkey PRIMARY KEY (state_id);

ALTER TABLE ONLY public.wf_transition
    ADD CONSTRAINT wf_transition_pkey PRIMARY KEY (transition_id);

ALTER TABLE ONLY public.wf_trx_instance
    ADD CONSTRAINT wf_trx_instance_pkey PRIMARY KEY (instance_id);

ALTER TABLE ONLY public.wf_trx_task
    ADD CONSTRAINT wf_trx_task_pkey PRIMARY KEY (task_id);

ALTER TABLE ONLY public.wf_workflow
    ADD CONSTRAINT wf_workflow_pkey PRIMARY KEY (workflow_id);

ALTER TABLE ONLY public.wf_workflow_version
    ADD CONSTRAINT wf_workflow_version_pkey PRIMARY KEY (workflow_version_id);

ALTER TABLE ONLY public.work_order_attachment
    ADD CONSTRAINT work_order_attachment_pkey PRIMARY KEY (attachment_id);

ALTER TABLE ONLY public.work_order_form
    ADD CONSTRAINT work_order_form_pkey PRIMARY KEY (submission_id);

ALTER TABLE ONLY public.work_order
    ADD CONSTRAINT work_order_pkey PRIMARY KEY (work_order_id);

ALTER TABLE ONLY public.work_order_value
    ADD CONSTRAINT work_order_value_pkey PRIMARY KEY (submission_value_id);

CREATE INDEX idx_app_audit_actor ON public.app_audit_log USING btree (actor_user_id, occurred_at DESC);

CREATE INDEX idx_app_audit_after_gin ON public.app_audit_log USING gin (after_json);

CREATE INDEX idx_app_audit_before_gin ON public.app_audit_log USING gin (before_json);

CREATE INDEX idx_app_audit_module ON public.app_audit_log USING btree (module_name, module_id, occurred_at DESC);

CREATE INDEX idx_app_notification_recipient_status ON public.app_notification USING btree (recipient_user_id, status, created_at DESC);

CREATE INDEX idx_app_notification_work_order ON public.app_notification USING btree (work_order_id);

CREATE INDEX idx_app_org_division_unit ON public.app_organization_division USING btree (org_unit_id);

CREATE INDEX idx_app_org_unit_parent ON public.app_organization_unit USING btree (parent_org_id);

CREATE INDEX idx_app_user_org ON public.app_user USING btree (org_unit_id, org_division_id);

CREATE INDEX idx_app_user_role_role ON public.app_user_role USING btree (role_id);

CREATE INDEX idx_md_form_field_props_gin ON public.md_form_field USING gin (props_json);

CREATE INDEX idx_md_form_field_reportable ON public.md_form_field USING btree (form_version_id, is_reportable, is_searchable);

CREATE INDEX idx_md_form_field_version_order ON public.md_form_field USING btree (form_version_id, field_order);

CREATE INDEX idx_md_form_version_form_status ON public.md_form_version USING btree (form_id, status);

CREATE INDEX idx_md_form_version_schema_gin ON public.md_form_version USING gin (form_schema_json);

CREATE INDEX idx_md_form_visibility_condition_gin ON public.md_form_visibility_rule USING gin (condition_json);

CREATE INDEX idx_mst_probis_owner ON public.mst_probis USING btree (probis_owner_org_id);

CREATE INDEX idx_mst_probis_relation_child ON public.mst_probis_relation USING btree (child_probis_id, relation_type);

CREATE INDEX idx_mst_probis_relation_parent ON public.mst_probis_relation USING btree (parent_probis_id, relation_type);

CREATE INDEX idx_mst_probis_stage_metadata_gin ON public.mst_probis_stage USING gin (metadata_json);

CREATE INDEX idx_mst_probis_stage_version_order ON public.mst_probis_stage USING btree (probis_version_id, stage_order);

CREATE INDEX idx_mst_probis_version_probis ON public.mst_probis_version USING btree (probis_id, version_status);

CREATE INDEX idx_trx_submission_value_field_text ON public.work_order_value USING btree (field_key, value_text);

CREATE INDEX idx_trx_submission_value_json_gin ON public.work_order_value USING gin (value_json);

CREATE INDEX idx_trx_submission_value_work_order_field ON public.work_order_value USING btree (work_order_id, field_key);

CREATE INDEX idx_wf_assignment_state_role ON public.wf_assignment_rule USING btree (state_id, role_id);

CREATE INDEX idx_wf_bpmn_mapping_state ON public.wf_bpmn_mapping USING btree (state_id);

CREATE INDEX idx_wf_bpmn_mapping_transition ON public.wf_bpmn_mapping USING btree (transition_id);

CREATE INDEX idx_wf_doc_req_state ON public.wf_document_requirement USING btree (state_id, document_type_code);

CREATE INDEX idx_wf_hi_flow_event_json_gin ON public.wf_hi_flow USING gin (event_data_json);

CREATE INDEX idx_wf_hi_flow_instance_created ON public.wf_hi_flow USING btree (instance_id, created_at, flow_id);

CREATE INDEX idx_wf_hi_flow_work_order_created ON public.wf_hi_flow USING btree (work_order_id, created_at, flow_id);

CREATE INDEX idx_wf_instance_status ON public.wf_trx_instance USING btree (instance_status, started_at DESC);

CREATE INDEX idx_wf_instance_version ON public.wf_trx_instance USING btree (workflow_version_id);

CREATE INDEX idx_wf_sequence_source ON public.wf_sequence USING btree (source_state_id);

CREATE INDEX idx_wf_state_form_mapping_state ON public.wf_state_form_mapping USING btree (state_id, display_order);

CREATE INDEX idx_wf_state_metadata_gin ON public.wf_state USING gin (metadata_json);

CREATE INDEX idx_wf_state_stage ON public.wf_state USING btree (stage_id);

CREATE INDEX idx_wf_state_version_order ON public.wf_state USING btree (workflow_version_id, display_order);

CREATE INDEX idx_wf_task_need_action ON public.wf_trx_task USING btree (task_status, assigned_user_id, assigned_role_id, assigned_org_id, created_at DESC);

CREATE INDEX idx_wf_task_work_order_status ON public.wf_trx_task USING btree (work_order_id, task_status);

CREATE INDEX idx_wf_transition_from_action ON public.wf_transition USING btree (from_state_id, action_id);

CREATE INDEX idx_wf_transition_guard_gin ON public.wf_transition USING gin (guard_rule_json);

CREATE INDEX idx_wf_transition_to_state ON public.wf_transition USING btree (to_state_id);

CREATE INDEX idx_wf_workflow_version_workflow ON public.wf_workflow_version USING btree (workflow_id, status);

CREATE INDEX idx_work_order_attachment_submission ON public.work_order_attachment USING btree (submission_id);

CREATE INDEX idx_work_order_attachment_work_order ON public.work_order_attachment USING btree (work_order_id, attachment_type);

CREATE INDEX idx_work_order_current_stage ON public.work_order USING btree (current_stage_id);

CREATE INDEX idx_work_order_current_state ON public.work_order USING btree (current_state_id);

CREATE INDEX idx_work_order_form_data_gin ON public.work_order_form USING gin (data_json);

CREATE INDEX idx_work_order_form_work_order ON public.work_order_form USING btree (work_order_id, form_version_id, submission_status);

CREATE INDEX idx_work_order_initiator_org ON public.work_order USING btree (initiator_org_division_id, created_at DESC);

CREATE INDEX idx_work_order_status_created ON public.work_order USING btree (work_order_status, created_at DESC);

CREATE INDEX idx_work_order_type_category ON public.work_order USING btree (work_order_type, work_order_category);

CREATE UNIQUE INDEX uq_app_config_type_code ON public.app_config USING btree (type, code);

CREATE UNIQUE INDEX uq_app_org_division_code ON public.app_organization_division USING btree (code);

CREATE UNIQUE INDEX uq_app_org_unit_code ON public.app_organization_division USING btree (code);

CREATE UNIQUE INDEX uq_app_permission_code ON public.app_permission USING btree (permission_code);

CREATE UNIQUE INDEX uq_app_reference_type_code ON public.app_reference USING btree (type, code);

CREATE UNIQUE INDEX uq_app_role_code ON public.app_role USING btree (code);

CREATE UNIQUE INDEX uq_app_role_permission ON public.app_role_permission USING btree (role_id, permission_id);

CREATE UNIQUE INDEX uq_app_user_email ON public.app_user USING btree (email);

CREATE UNIQUE INDEX uq_app_user_nip ON public.app_user USING btree (nip);

CREATE UNIQUE INDEX uq_md_form_code ON public.md_form USING btree (form_code);

CREATE UNIQUE INDEX uq_md_form_data_source_code ON public.md_form_data_source USING btree (data_source_code);

CREATE UNIQUE INDEX uq_md_form_field_code ON public.md_form_field USING btree (form_version_id, field_code);

CREATE UNIQUE INDEX uq_md_form_field_data_source ON public.md_form_field_data_source USING btree (field_id, data_source_id);

CREATE UNIQUE INDEX uq_md_form_option ON public.md_form_field_option USING btree (field_id, option_value);

CREATE UNIQUE INDEX uq_md_form_version ON public.md_form_version USING btree (form_id, version_no);

CREATE UNIQUE INDEX uq_mst_probis_code ON public.mst_probis USING btree (probis_code);

CREATE UNIQUE INDEX uq_mst_probis_permission_org ON public.mst_probis_permission_org USING btree (probis_id, probis_org_id);

CREATE UNIQUE INDEX uq_mst_probis_relation ON public.mst_probis_relation USING btree (parent_probis_id, child_probis_id, relation_type, start_date);

CREATE UNIQUE INDEX uq_mst_probis_stage_code ON public.mst_probis_stage USING btree (probis_version_id, stage_code);

CREATE UNIQUE INDEX uq_mst_probis_version ON public.mst_probis_version USING btree (probis_id, version_no);

CREATE UNIQUE INDEX uq_trx_submission_value ON public.work_order_value USING btree (submission_id, field_key);

CREATE UNIQUE INDEX uq_wf_action_code ON public.wf_action USING btree (action_code);

CREATE UNIQUE INDEX uq_wf_assignment_rule ON public.wf_assignment_rule USING btree (workflow_version_id, state_id, rule_code);

CREATE UNIQUE INDEX uq_wf_bpmn_mapping ON public.wf_bpmn_mapping USING btree (bpmn_artifact_id, bpmn_element_id);

CREATE UNIQUE INDEX uq_wf_doc_requirement ON public.wf_document_requirement USING btree (workflow_version_id, state_id, document_type_code);

CREATE UNIQUE INDEX uq_wf_sla_policy ON public.wf_sla_policy USING btree (workflow_version_id, state_id);

CREATE UNIQUE INDEX uq_wf_state_code ON public.wf_state USING btree (workflow_version_id, state_code);

CREATE UNIQUE INDEX uq_wf_state_form_mapping ON public.wf_state_form_mapping USING btree (workflow_version_id, state_id, form_version_id, mapping_type);

CREATE UNIQUE INDEX uq_wf_transition_code ON public.wf_transition USING btree (workflow_version_id, transition_code);

CREATE UNIQUE INDEX uq_wf_trx_instance_work_order ON public.wf_trx_instance USING btree (work_order_id);

CREATE UNIQUE INDEX uq_wf_trx_task_code ON public.wf_trx_task USING btree (task_code);

CREATE UNIQUE INDEX uq_wf_workflow_code ON public.wf_workflow USING btree (workflow_code);

CREATE UNIQUE INDEX uq_wf_workflow_version ON public.wf_workflow_version USING btree (workflow_id, version_no);

CREATE UNIQUE INDEX uq_work_order_form_no ON public.work_order_form USING btree (work_order_id, form_version_id, submission_no);

CREATE UNIQUE INDEX uq_work_order_no ON public.work_order USING btree (work_order_no);

ALTER TABLE ONLY public.app_audit_log
    ADD CONSTRAINT fk_app_audit_actor FOREIGN KEY (actor_user_id) REFERENCES public.app_user(user_id);

ALTER TABLE ONLY public.app_notification
    ADD CONSTRAINT fk_app_notification_role FOREIGN KEY (recipient_role_id) REFERENCES public.app_role(role_id);

ALTER TABLE ONLY public.app_notification
    ADD CONSTRAINT fk_app_notification_task FOREIGN KEY (task_id) REFERENCES public.wf_trx_task(task_id);

ALTER TABLE ONLY public.app_notification
    ADD CONSTRAINT fk_app_notification_user FOREIGN KEY (recipient_user_id) REFERENCES public.app_user(user_id);

ALTER TABLE ONLY public.app_notification
    ADD CONSTRAINT fk_app_notification_work_order FOREIGN KEY (work_order_id) REFERENCES public.work_order(work_order_id);

ALTER TABLE ONLY public.app_organization_unit
    ADD CONSTRAINT fk_app_org_unit_parent FOREIGN KEY (parent_org_id) REFERENCES public.app_organization_unit(org_unit_id);

ALTER TABLE ONLY public.app_role_permission
    ADD CONSTRAINT fk_app_role_permission_permission FOREIGN KEY (permission_id) REFERENCES public.app_permission(permission_id);

ALTER TABLE ONLY public.app_role_permission
    ADD CONSTRAINT fk_app_role_permission_role FOREIGN KEY (role_id) REFERENCES public.app_role(role_id);

ALTER TABLE ONLY public.app_user
    ADD CONSTRAINT fk_app_user_org_division FOREIGN KEY (org_division_id) REFERENCES public.app_organization_division(org_division_id);

ALTER TABLE ONLY public.app_user_role
    ADD CONSTRAINT fk_app_user_role_role FOREIGN KEY (role_id) REFERENCES public.app_role(role_id);

ALTER TABLE ONLY public.app_user_role
    ADD CONSTRAINT fk_app_user_role_user FOREIGN KEY (user_id) REFERENCES public.app_user(user_id);

ALTER TABLE ONLY public.md_form
    ADD CONSTRAINT fk_md_form_current_version FOREIGN KEY (current_version_id) REFERENCES public.md_form_version(form_version_id);

ALTER TABLE ONLY public.md_form_field_data_source
    ADD CONSTRAINT fk_md_form_field_ds_depends FOREIGN KEY (depends_on_field_id) REFERENCES public.md_form_field(field_id);

ALTER TABLE ONLY public.md_form_field_data_source
    ADD CONSTRAINT fk_md_form_field_ds_field FOREIGN KEY (field_id) REFERENCES public.md_form_field(field_id);

ALTER TABLE ONLY public.md_form_field_data_source
    ADD CONSTRAINT fk_md_form_field_ds_source FOREIGN KEY (data_source_id) REFERENCES public.md_form_data_source(data_source_id);

ALTER TABLE ONLY public.md_form_field
    ADD CONSTRAINT fk_md_form_field_version FOREIGN KEY (form_version_id) REFERENCES public.md_form_version(form_version_id);

ALTER TABLE ONLY public.md_form_field_option
    ADD CONSTRAINT fk_md_form_option_field FOREIGN KEY (field_id) REFERENCES public.md_form_field(field_id);

ALTER TABLE ONLY public.md_form_permission
    ADD CONSTRAINT fk_md_form_permission_field FOREIGN KEY (field_id) REFERENCES public.md_form_field(field_id);

ALTER TABLE ONLY public.md_form_permission
    ADD CONSTRAINT fk_md_form_permission_role FOREIGN KEY (role_id) REFERENCES public.app_role(role_id);

ALTER TABLE ONLY public.md_form_permission
    ADD CONSTRAINT fk_md_form_permission_version FOREIGN KEY (form_version_id) REFERENCES public.md_form_version(form_version_id);

ALTER TABLE ONLY public.md_form_validation_rule
    ADD CONSTRAINT fk_md_form_validation_field FOREIGN KEY (field_id) REFERENCES public.md_form_field(field_id);

ALTER TABLE ONLY public.md_form_version
    ADD CONSTRAINT fk_md_form_version_form FOREIGN KEY (form_id) REFERENCES public.md_form(form_id);

ALTER TABLE ONLY public.md_form_visibility_rule
    ADD CONSTRAINT fk_md_form_visibility_version FOREIGN KEY (form_version_id) REFERENCES public.md_form_version(form_version_id);

ALTER TABLE ONLY public.mst_probis
    ADD CONSTRAINT fk_mst_probis_current_version FOREIGN KEY (probis_current_version_id) REFERENCES public.mst_probis_version(probis_version_id);

ALTER TABLE ONLY public.mst_probis
    ADD CONSTRAINT fk_mst_probis_owner_org FOREIGN KEY (probis_owner_org_id) REFERENCES public.app_organization_division(org_division_id);

ALTER TABLE ONLY public.mst_probis_permission_org
    ADD CONSTRAINT fk_mst_probis_permission_org FOREIGN KEY (probis_org_id) REFERENCES public.app_organization_division(org_division_id);

ALTER TABLE ONLY public.mst_probis_permission_org
    ADD CONSTRAINT fk_mst_probis_permission_probis FOREIGN KEY (probis_id) REFERENCES public.mst_probis(probis_id);

ALTER TABLE ONLY public.mst_probis_relation
    ADD CONSTRAINT fk_mst_probis_relation_child FOREIGN KEY (child_probis_id) REFERENCES public.mst_probis(probis_id);

ALTER TABLE ONLY public.mst_probis_relation
    ADD CONSTRAINT fk_mst_probis_relation_parent FOREIGN KEY (parent_probis_id) REFERENCES public.mst_probis(probis_id);

ALTER TABLE ONLY public.mst_probis_stage
    ADD CONSTRAINT fk_mst_probis_stage_version FOREIGN KEY (probis_version_id) REFERENCES public.mst_probis_version(probis_version_id);

ALTER TABLE ONLY public.mst_probis_version
    ADD CONSTRAINT fk_mst_probis_version_probis FOREIGN KEY (probis_id) REFERENCES public.mst_probis(probis_id);

ALTER TABLE ONLY public.work_order_value
    ADD CONSTRAINT fk_trx_submission_value_attachment FOREIGN KEY (attachment_id) REFERENCES public.work_order_attachment(attachment_id);

ALTER TABLE ONLY public.work_order_value
    ADD CONSTRAINT fk_trx_submission_value_field FOREIGN KEY (field_id) REFERENCES public.md_form_field(field_id);

ALTER TABLE ONLY public.work_order_value
    ADD CONSTRAINT fk_trx_submission_value_form_version FOREIGN KEY (form_version_id) REFERENCES public.md_form_version(form_version_id);

ALTER TABLE ONLY public.work_order_value
    ADD CONSTRAINT fk_trx_submission_value_submission FOREIGN KEY (submission_id) REFERENCES public.work_order_form(submission_id);

ALTER TABLE ONLY public.work_order_value
    ADD CONSTRAINT fk_trx_submission_value_work_order FOREIGN KEY (work_order_id) REFERENCES public.work_order(work_order_id);

ALTER TABLE ONLY public.wf_assignment_rule
    ADD CONSTRAINT fk_wf_assignment_role FOREIGN KEY (role_id) REFERENCES public.app_role(role_id);

ALTER TABLE ONLY public.wf_assignment_rule
    ADD CONSTRAINT fk_wf_assignment_state FOREIGN KEY (state_id) REFERENCES public.wf_state(state_id);

ALTER TABLE ONLY public.wf_assignment_rule
    ADD CONSTRAINT fk_wf_assignment_workflow_version FOREIGN KEY (workflow_version_id) REFERENCES public.wf_workflow_version(workflow_version_id);

ALTER TABLE ONLY public.wf_bpmn_artifact
    ADD CONSTRAINT fk_wf_bpmn_artifact_probis_version FOREIGN KEY (probis_version_id) REFERENCES public.mst_probis_version(probis_version_id);

ALTER TABLE ONLY public.wf_bpmn_artifact
    ADD CONSTRAINT fk_wf_bpmn_artifact_uploaded_by FOREIGN KEY (uploaded_by) REFERENCES public.app_user(user_id);

ALTER TABLE ONLY public.wf_bpmn_artifact
    ADD CONSTRAINT fk_wf_bpmn_artifact_workflow_version FOREIGN KEY (workflow_version_id) REFERENCES public.wf_workflow_version(workflow_version_id);

ALTER TABLE ONLY public.wf_bpmn_mapping
    ADD CONSTRAINT fk_wf_bpmn_mapping_artifact FOREIGN KEY (bpmn_artifact_id) REFERENCES public.wf_bpmn_artifact(bpmn_artifact_id);

ALTER TABLE ONLY public.wf_bpmn_mapping
    ADD CONSTRAINT fk_wf_bpmn_mapping_state FOREIGN KEY (state_id) REFERENCES public.wf_state(state_id);

ALTER TABLE ONLY public.wf_bpmn_mapping
    ADD CONSTRAINT fk_wf_bpmn_mapping_transition FOREIGN KEY (transition_id) REFERENCES public.wf_transition(transition_id);

ALTER TABLE ONLY public.wf_document_requirement
    ADD CONSTRAINT fk_wf_doc_req_state FOREIGN KEY (state_id) REFERENCES public.wf_state(state_id);

ALTER TABLE ONLY public.wf_document_requirement
    ADD CONSTRAINT fk_wf_doc_req_workflow_version FOREIGN KEY (workflow_version_id) REFERENCES public.wf_workflow_version(workflow_version_id);

ALTER TABLE ONLY public.wf_hi_flow
    ADD CONSTRAINT fk_wf_hi_actor_role FOREIGN KEY (actor_role_id) REFERENCES public.app_role(role_id);

ALTER TABLE ONLY public.wf_hi_flow
    ADD CONSTRAINT fk_wf_hi_actor_user FOREIGN KEY (actor_user_id) REFERENCES public.app_user(user_id);

ALTER TABLE ONLY public.wf_hi_flow
    ADD CONSTRAINT fk_wf_hi_assignee_role FOREIGN KEY (assignee_role_id) REFERENCES public.app_role(role_id);

ALTER TABLE ONLY public.wf_hi_flow
    ADD CONSTRAINT fk_wf_hi_assignee_user FOREIGN KEY (assignee_user_id) REFERENCES public.app_user(user_id);

ALTER TABLE ONLY public.wf_hi_flow
    ADD CONSTRAINT fk_wf_hi_from_state FOREIGN KEY (from_state_id) REFERENCES public.wf_state(state_id);

ALTER TABLE ONLY public.wf_hi_flow
    ADD CONSTRAINT fk_wf_hi_from_task FOREIGN KEY (from_task_id) REFERENCES public.wf_trx_task(task_id);

ALTER TABLE ONLY public.wf_hi_flow
    ADD CONSTRAINT fk_wf_hi_instance FOREIGN KEY (instance_id) REFERENCES public.wf_trx_instance(instance_id);

ALTER TABLE ONLY public.wf_hi_flow
    ADD CONSTRAINT fk_wf_hi_sequence FOREIGN KEY (sequence_id) REFERENCES public.wf_sequence(sequence_id);

ALTER TABLE ONLY public.wf_hi_flow
    ADD CONSTRAINT fk_wf_hi_task FOREIGN KEY (task_id) REFERENCES public.wf_trx_task(task_id);

ALTER TABLE ONLY public.wf_hi_flow
    ADD CONSTRAINT fk_wf_hi_to_state FOREIGN KEY (to_state_id) REFERENCES public.wf_state(state_id);

ALTER TABLE ONLY public.wf_hi_flow
    ADD CONSTRAINT fk_wf_hi_work_order FOREIGN KEY (work_order_id) REFERENCES public.work_order(work_order_id);

ALTER TABLE ONLY public.wf_trx_instance
    ADD CONSTRAINT fk_wf_instance_current_stage FOREIGN KEY (current_stage_id) REFERENCES public.mst_probis_stage(stage_id);

ALTER TABLE ONLY public.wf_trx_instance
    ADD CONSTRAINT fk_wf_instance_current_state FOREIGN KEY (current_state_id) REFERENCES public.wf_state(state_id);

ALTER TABLE ONLY public.wf_trx_instance
    ADD CONSTRAINT fk_wf_instance_work_order FOREIGN KEY (work_order_id) REFERENCES public.work_order(work_order_id);

ALTER TABLE ONLY public.wf_trx_instance
    ADD CONSTRAINT fk_wf_instance_workflow FOREIGN KEY (workflow_id) REFERENCES public.wf_workflow(workflow_id);

ALTER TABLE ONLY public.wf_trx_instance
    ADD CONSTRAINT fk_wf_instance_workflow_version FOREIGN KEY (workflow_version_id) REFERENCES public.wf_workflow_version(workflow_version_id);

ALTER TABLE ONLY public.wf_sequence
    ADD CONSTRAINT fk_wf_sequence_source_state FOREIGN KEY (source_state_id) REFERENCES public.wf_state(state_id);

ALTER TABLE ONLY public.wf_sequence
    ADD CONSTRAINT fk_wf_sequence_target_state FOREIGN KEY (target_state_id) REFERENCES public.wf_state(state_id);

ALTER TABLE ONLY public.wf_sequence
    ADD CONSTRAINT fk_wf_sequence_workflow_version FOREIGN KEY (workflow_version_id) REFERENCES public.wf_workflow_version(workflow_version_id);

ALTER TABLE ONLY public.wf_sla_policy
    ADD CONSTRAINT fk_wf_sla_state FOREIGN KEY (state_id) REFERENCES public.wf_state(state_id);

ALTER TABLE ONLY public.wf_sla_policy
    ADD CONSTRAINT fk_wf_sla_workflow_version FOREIGN KEY (workflow_version_id) REFERENCES public.wf_workflow_version(workflow_version_id);

ALTER TABLE ONLY public.wf_state
    ADD CONSTRAINT fk_wf_state_actor_role FOREIGN KEY (actor_role_id) REFERENCES public.app_role(role_id);

ALTER TABLE ONLY public.wf_state_form_mapping
    ADD CONSTRAINT fk_wf_state_form_form_version FOREIGN KEY (form_version_id) REFERENCES public.md_form_version(form_version_id);

ALTER TABLE ONLY public.wf_state_form_mapping
    ADD CONSTRAINT fk_wf_state_form_state FOREIGN KEY (state_id) REFERENCES public.wf_state(state_id);

ALTER TABLE ONLY public.wf_state_form_mapping
    ADD CONSTRAINT fk_wf_state_form_workflow_version FOREIGN KEY (workflow_version_id) REFERENCES public.wf_workflow_version(workflow_version_id);

ALTER TABLE ONLY public.wf_state
    ADD CONSTRAINT fk_wf_state_stage FOREIGN KEY (stage_id) REFERENCES public.mst_probis_stage(stage_id);

ALTER TABLE ONLY public.wf_state
    ADD CONSTRAINT fk_wf_state_workflow_version FOREIGN KEY (workflow_version_id) REFERENCES public.wf_workflow_version(workflow_version_id);

ALTER TABLE ONLY public.wf_trx_task
    ADD CONSTRAINT fk_wf_task_assigned_role FOREIGN KEY (assigned_role_id) REFERENCES public.app_role(role_id);

ALTER TABLE ONLY public.wf_trx_task
    ADD CONSTRAINT fk_wf_task_assigned_user FOREIGN KEY (assigned_user_id) REFERENCES public.app_user(user_id);

ALTER TABLE ONLY public.wf_trx_task
    ADD CONSTRAINT fk_wf_task_instance FOREIGN KEY (instance_id) REFERENCES public.wf_trx_instance(instance_id);

ALTER TABLE ONLY public.wf_trx_task
    ADD CONSTRAINT fk_wf_task_stage FOREIGN KEY (stage_id) REFERENCES public.mst_probis_stage(stage_id);

ALTER TABLE ONLY public.wf_trx_task
    ADD CONSTRAINT fk_wf_task_state FOREIGN KEY (state_id) REFERENCES public.wf_state(state_id);

ALTER TABLE ONLY public.wf_trx_task
    ADD CONSTRAINT fk_wf_task_work_order FOREIGN KEY (work_order_id) REFERENCES public.work_order(work_order_id);

ALTER TABLE ONLY public.wf_transition
    ADD CONSTRAINT fk_wf_transition_action FOREIGN KEY (action_id) REFERENCES public.wf_action(action_id);

ALTER TABLE ONLY public.wf_transition
    ADD CONSTRAINT fk_wf_transition_allowed_role FOREIGN KEY (allowed_role_id) REFERENCES public.app_role(role_id);

ALTER TABLE ONLY public.wf_transition
    ADD CONSTRAINT fk_wf_transition_from_state FOREIGN KEY (from_state_id) REFERENCES public.wf_state(state_id);

ALTER TABLE ONLY public.wf_transition
    ADD CONSTRAINT fk_wf_transition_to_state FOREIGN KEY (to_state_id) REFERENCES public.wf_state(state_id);

ALTER TABLE ONLY public.wf_transition
    ADD CONSTRAINT fk_wf_transition_workflow_version FOREIGN KEY (workflow_version_id) REFERENCES public.wf_workflow_version(workflow_version_id);

ALTER TABLE ONLY public.wf_workflow
    ADD CONSTRAINT fk_wf_workflow_current_version FOREIGN KEY (current_version_id) REFERENCES public.wf_workflow_version(workflow_version_id);

ALTER TABLE ONLY public.wf_workflow_version
    ADD CONSTRAINT fk_wf_workflow_version_probis_version FOREIGN KEY (probis_version_id) REFERENCES public.mst_probis_version(probis_version_id);

ALTER TABLE ONLY public.wf_workflow_version
    ADD CONSTRAINT fk_wf_workflow_version_published_by FOREIGN KEY (published_by_user_id) REFERENCES public.app_user(user_id);

ALTER TABLE ONLY public.wf_workflow_version
    ADD CONSTRAINT fk_wf_workflow_version_workflow FOREIGN KEY (workflow_id) REFERENCES public.wf_workflow(workflow_id);

ALTER TABLE ONLY public.work_order_attachment
    ADD CONSTRAINT fk_work_order_attachment_instance FOREIGN KEY (instance_id) REFERENCES public.wf_trx_instance(instance_id);

ALTER TABLE ONLY public.work_order_attachment
    ADD CONSTRAINT fk_work_order_attachment_submission FOREIGN KEY (submission_id) REFERENCES public.work_order_form(submission_id);

ALTER TABLE ONLY public.work_order_attachment
    ADD CONSTRAINT fk_work_order_attachment_task FOREIGN KEY (task_id) REFERENCES public.wf_trx_task(task_id);

ALTER TABLE ONLY public.work_order_attachment
    ADD CONSTRAINT fk_work_order_attachment_uploaded_by FOREIGN KEY (uploaded_by) REFERENCES public.app_user(user_id);

ALTER TABLE ONLY public.work_order_attachment
    ADD CONSTRAINT fk_work_order_attachment_work_order FOREIGN KEY (work_order_id) REFERENCES public.work_order(work_order_id);

ALTER TABLE ONLY public.work_order
    ADD CONSTRAINT fk_work_order_current_stage FOREIGN KEY (current_stage_id) REFERENCES public.mst_probis_stage(stage_id);

ALTER TABLE ONLY public.work_order
    ADD CONSTRAINT fk_work_order_current_state FOREIGN KEY (current_state_id) REFERENCES public.wf_state(state_id);

ALTER TABLE ONLY public.work_order_form
    ADD CONSTRAINT fk_work_order_form_form FOREIGN KEY (form_id) REFERENCES public.md_form(form_id);

ALTER TABLE ONLY public.work_order_form
    ADD CONSTRAINT fk_work_order_form_form_version FOREIGN KEY (form_version_id) REFERENCES public.md_form_version(form_version_id);

ALTER TABLE ONLY public.work_order_form
    ADD CONSTRAINT fk_work_order_form_instance FOREIGN KEY (instance_id) REFERENCES public.wf_trx_instance(instance_id);

ALTER TABLE ONLY public.work_order_form
    ADD CONSTRAINT fk_work_order_form_stage FOREIGN KEY (stage_id) REFERENCES public.mst_probis_stage(stage_id);

ALTER TABLE ONLY public.work_order_form
    ADD CONSTRAINT fk_work_order_form_state FOREIGN KEY (state_id) REFERENCES public.wf_state(state_id);

ALTER TABLE ONLY public.work_order_form
    ADD CONSTRAINT fk_work_order_form_task FOREIGN KEY (task_id) REFERENCES public.wf_trx_task(task_id);

ALTER TABLE ONLY public.work_order_form
    ADD CONSTRAINT fk_work_order_form_work_order FOREIGN KEY (work_order_id) REFERENCES public.work_order(work_order_id);

ALTER TABLE ONLY public.work_order
    ADD CONSTRAINT fk_work_order_initiator_user FOREIGN KEY (initiator_user_id) REFERENCES public.app_user(user_id);

ALTER TABLE ONLY public.work_order
    ADD CONSTRAINT fk_work_order_instance FOREIGN KEY (instance_id) REFERENCES public.wf_trx_instance(instance_id);

ALTER TABLE ONLY public.work_order
    ADD CONSTRAINT fk_work_order_owner_user FOREIGN KEY (owner_user_id) REFERENCES public.app_user(user_id);

ALTER TABLE ONLY public.work_order
    ADD CONSTRAINT fk_work_order_probis_version FOREIGN KEY (probis_version_id) REFERENCES public.mst_probis_version(probis_version_id);

ALTER TABLE ONLY public.work_order
    ADD CONSTRAINT fk_work_order_workflow_version FOREIGN KEY (workflow_version_id) REFERENCES public.wf_workflow_version(workflow_version_id);

ALTER TABLE ONLY public.wf_trx_instance
    ADD CONSTRAINT "wf_trx_instance_mstProbisProbis_id_fkey" FOREIGN KEY ("mstProbisProbis_id") REFERENCES public.mst_probis(probis_id) ON
UPDATE CASCADE
ON
DELETE
SET NULL;

REVOKE USAGE ON SCHEMA public FROM PUBLIC;

-- +goose Down

DROP VIEW IF EXISTS public.view_probis_member CASCADE;

DROP TABLE IF EXISTS public.work_order_value CASCADE;
DROP TABLE IF EXISTS public.work_order_form CASCADE;
DROP TABLE IF EXISTS public.work_order_attachment CASCADE;
DROP TABLE IF EXISTS public.work_order CASCADE;
DROP TABLE IF EXISTS public.wf_workflow CASCADE;
DROP TABLE IF EXISTS public.wf_transition CASCADE;
DROP TABLE IF EXISTS public.wf_state_form_mapping CASCADE;
DROP TABLE IF EXISTS public.wf_state CASCADE;
DROP TABLE IF EXISTS public.wf_sla_policy CASCADE;
DROP TABLE IF EXISTS public.wf_sequence CASCADE;
DROP TABLE IF EXISTS public.wf_document_requirement CASCADE;
DROP TABLE IF EXISTS public.wf_bpmn_mapping CASCADE;
DROP TABLE IF EXISTS public.wf_bpmn_artifact CASCADE;
DROP TABLE IF EXISTS public.wf_assignment_rule CASCADE;
DROP TABLE IF EXISTS public.wf_action CASCADE;
DROP TABLE IF EXISTS public.wf_workflow_version CASCADE;
DROP TABLE IF EXISTS public.wf_trx_task CASCADE;
DROP TABLE IF EXISTS public.wf_trx_instance CASCADE;
DROP TABLE IF EXISTS public.wf_hi_flow CASCADE;
DROP TABLE IF EXISTS public.mst_probis_version CASCADE;
DROP TABLE IF EXISTS public.mst_probis_stage CASCADE;
DROP TABLE IF EXISTS public.mst_probis_relation CASCADE;
DROP TABLE IF EXISTS public.mst_probis_permission_org CASCADE;
DROP TABLE IF EXISTS public.mst_probis CASCADE;
DROP TABLE IF EXISTS public.md_form_visibility_rule CASCADE;
DROP TABLE IF EXISTS public.md_form_version CASCADE;
DROP TABLE IF EXISTS public.md_form_validation_rule CASCADE;
DROP TABLE IF EXISTS public.md_form_permission CASCADE;
DROP TABLE IF EXISTS public.md_form_field_option CASCADE;
DROP TABLE IF EXISTS public.md_form_field_data_source CASCADE;
DROP TABLE IF EXISTS public.md_form_field CASCADE;
DROP TABLE IF EXISTS public.md_form_data_source CASCADE;
DROP TABLE IF EXISTS public.md_form CASCADE;
DROP TABLE IF EXISTS public.bpmn_reference_nodes CASCADE;
DROP TABLE IF EXISTS public.app_user_role CASCADE;
DROP TABLE IF EXISTS public.app_user CASCADE;
DROP TABLE IF EXISTS public.app_role_permission CASCADE;
DROP TABLE IF EXISTS public.app_role CASCADE;
DROP TABLE IF EXISTS public.app_reference CASCADE;
DROP TABLE IF EXISTS public.app_permission CASCADE;
DROP TABLE IF EXISTS public.app_organization_unit CASCADE;
DROP TABLE IF EXISTS public.app_organization_division CASCADE;
DROP TABLE IF EXISTS public.app_notification CASCADE;
DROP TABLE IF EXISTS public.app_config CASCADE;
DROP TABLE IF EXISTS public.app_audit_log CASCADE;