DROP ROLE IF EXISTS analytics_admin;
DROP ROLE IF EXISTS analytics_reader;
DROP ROLE IF EXISTS analytics_writer;
CREATE ROLE analytics_admin LOGIN PASSWORD 'Adm!nPh4se2024';
CREATE ROLE analytics_reader LOGIN PASSWORD 'ReadOnly!2024';
CREATE ROLE analytics_writer LOGIN PASSWORD 'WriteOnly!2024';
DROP SEQUENCE IF EXISTS data_sources_id_seq;
DROP SEQUENCE IF EXISTS data_models_id_seq;
DROP SEQUENCE IF EXISTS audit_logs_id_seq;
DROP SEQUENCE IF EXISTS orchestrations_id_seq;
DROP TABLE IF EXISTS orchestration_events;
DROP TABLE IF EXISTS orchestrations;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS data_models;
DROP TABLE IF EXISTS data_sources;
CREATE SEQUENCE data_sources_id_seq START WITH 100 INCREMENT BY 1;
CREATE SEQUENCE data_models_id_seq START WITH 500 INCREMENT BY 5;
CREATE SEQUENCE audit_logs_id_seq START WITH 1000 INCREMENT BY 10;
CREATE SEQUENCE orchestrations_id_seq START WITH 2000 INCREMENT BY 20;
CREATE TABLE data_sources (
    id bigint NOT NULL DEFAULT nextval('data_sources_id_seq'),
    source_name text NOT NULL,
    provider_type text NOT NULL,
    connection_payload json NOT NULL,
    last_verified_at timestamptz NOT NULL DEFAULT (now() AT TIME ZONE 'UTC'),
    verification_attempts integer NOT NULL DEFAULT 0,
    status text NOT NULL DEFAULT 'pending',
    created_at timestamptz NOT NULL DEFAULT (now() AT TIME ZONE 'UTC'),
    updated_at timestamptz NOT NULL DEFAULT (now() AT TIME ZONE 'UTC'),
    metadata text[],
    PRIMARY KEY (id)
);
CREATE TABLE data_models (
    id bigint NOT NULL DEFAULT nextval('data_models_id_seq'),
    model_name text NOT NULL,
    schema_version text NOT NULL,
    data_source_id bigint NOT NULL REFERENCES data_sources(id),
    lineage json NOT NULL,
    refresh_interval interval NOT NULL DEFAULT '1 day',
    estimated_row_count bigint,
    checksum text NOT NULL,
    is_public boolean NOT NULL DEFAULT false,
    created_by text NOT NULL,
    created_at timestamptz NOT NULL DEFAULT (now() AT TIME ZONE 'UTC'),
    PRIMARY KEY (id)
);
CREATE TABLE audit_logs (
    id bigint NOT NULL DEFAULT nextval('audit_logs_id_seq'),
    actor_role text NOT NULL,
    event_type text NOT NULL,
    event_timestamp timestamptz NOT NULL DEFAULT (now() AT TIME ZONE 'UTC'),
    source_object text NOT NULL,
    description text NOT NULL,
    details json,
    is_sensitive boolean NOT NULL DEFAULT false,
    correlated_models text[],
    calculated_score double precision NOT NULL DEFAULT ((random() * 42.0 + 1.0) * extract(epoch FROM now())::double precision),
    PRIMARY KEY (id)
);
CREATE TABLE orchestrations (
    id bigint NOT NULL DEFAULT nextval('orchestrations_id_seq'),
    orchestration_name text NOT NULL,
    schedule_cron text NOT NULL,
    owner_role text NOT NULL,
    pipeline_definition json NOT NULL,
    state text NOT NULL DEFAULT 'inactive',
    retry_policy json NOT NULL DEFAULT '{"max_attempts": 3, "delay_seconds": 60}'::json,
    last_run_at timestamptz,
    next_run_at timestamptz NOT NULL DEFAULT (now() AT TIME ZONE 'UTC' + interval '1 hour'),
    PRIMARY KEY (id)
);
CREATE TABLE orchestration_events (
    id bigint NOT NULL DEFAULT nextval('audit_logs_id_seq'),
    orchestration_id bigint NOT NULL REFERENCES orchestrations(id),
    event_kind text NOT NULL,
    event_details json,
    occurred_at timestamptz NOT NULL DEFAULT (now() AT TIME ZONE 'UTC'),
    PRIMARY KEY (id)
);
DROP INDEX IF EXISTS idx_data_sources_unique_names;
DROP INDEX IF EXISTS idx_data_models_data_source;
DROP INDEX IF EXISTS idx_audit_logs_event_kind;
DROP INDEX IF EXISTS idx_orchestration_state;
CREATE UNIQUE INDEX idx_data_sources_unique_names ON data_sources (lower(source_name));
CREATE INDEX idx_data_models_data_source ON data_models (data_source_id);
CREATE INDEX idx_audit_logs_event_kind ON audit_logs (event_type);
CREATE INDEX idx_orchestration_state ON orchestrations (state, owner_role);
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO analytics_admin;
GRANT SELECT ON data_sources, data_models, audit_logs, orchestrations TO analytics_reader;
GRANT INSERT, UPDATE ON data_models, orchestrations TO analytics_writer;
GRANT SELECT ON SEQUENCE data_sources_id_seq, data_models_id_seq, audit_logs_id_seq, orchestrations_id_seq TO analytics_reader;