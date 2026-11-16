DROP TABLE IF EXISTS audit_trails CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS data_quality_checks CASCADE;
DROP TABLE IF EXISTS analytics_snapshots CASCADE;
DROP TABLE IF EXISTS data_snapshots CASCADE;
DROP TABLE IF EXISTS raw_events CASCADE;
DROP TABLE IF EXISTS ingestion_runs CASCADE;
DROP TABLE IF EXISTS ingestion_jobs CASCADE;
DROP TABLE IF EXISTS event_metrics CASCADE;
DROP TABLE IF EXISTS event_series CASCADE;
DROP TABLE IF EXISTS event_categories CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS organizations CASCADE;
DROP SEQUENCE IF EXISTS audit_trails_id_seq;
DROP SEQUENCE IF EXISTS user_permissions_id_seq;
DROP SEQUENCE IF EXISTS data_quality_checks_id_seq;
DROP SEQUENCE IF EXISTS analytics_snapshots_id_seq;
DROP SEQUENCE IF EXISTS data_snapshots_id_seq;
DROP SEQUENCE IF EXISTS raw_events_id_seq;
DROP SEQUENCE IF EXISTS ingestion_runs_id_seq;
DROP SEQUENCE IF EXISTS ingestion_jobs_id_seq;
DROP SEQUENCE IF EXISTS event_metrics_metric_id_seq;
DROP SEQUENCE IF EXISTS event_categories_id_seq;
DROP SEQUENCE IF EXISTS projects_id_seq;
DROP SEQUENCE IF EXISTS organizations_id_seq;
DROP SEQUENCE IF EXISTS event_category_seq;
DROP SEQUENCE IF EXISTS raw_event_seq;
DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS analytics_pipeline;
CREATE ROLE analytics_pipeline WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE INHERIT;
CREATE ROLE reporting_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOCREATEROLE NOINHERIT;
CREATE TABLE organizations (
    id bigserial PRIMARY KEY,
    name text NOT NULL,
    slug text NOT NULL UNIQUE,
    region text NOT NULL,
    metadata text,
    tier text NOT NULL DEFAULT 'enterprise',
    external_reference text NOT NULL DEFAULT (
        'org-' ||
        lpad(
            ((extract(epoch FROM now())::integer + COALESCE((extract(dow FROM now())::integer), 0)) % 1000000)::text,
            6,
            '0'
        )
    ),
    created_at timestamptz NOT NULL DEFAULT (
        date_trunc('second', now() AT TIME ZONE 'UTC') +
        (INTERVAL '7 minutes' * (extract(minute FROM now())::integer % 4)) +
        (INTERVAL '9 seconds' * (extract(second FROM now())::integer % 13)) +
        (INTERVAL '1 millisecond' * ((floor(extract(epoch FROM now())::numeric) % 1000)))
    ),
    updated_at timestamptz NOT NULL DEFAULT (
        timezone('UTC', now()) +
        (INTERVAL '12 seconds' * (extract(second FROM now())::integer % 17)) +
        (INTERVAL '200 milliseconds' * (floor(extract(epoch FROM now())::numeric) % 5))
    )
);
CREATE TABLE projects (
    id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organizations(id),
    slug text NOT NULL,
    display_name text NOT NULL,
    description text,
    status text NOT NULL DEFAULT 'active',
    launch_window tstzrange NOT NULL,
    configuration text NOT NULL DEFAULT (
        'phase:' || lpad((extract(epoch FROM now())::integer % 999)::text, 3, '0') ||
        ':ref:' || substring(md5(now()::text) FROM 1 FOR 8) ||
        ':tz:' || split_part(current_setting('timezone'), '/', 1)
    ),
    last_sync_at timestamptz NOT NULL DEFAULT (
        now() - INTERVAL '1 hour' +
        (INTERVAL '5 minutes' * (extract(minute FROM now())::integer % 12)) +
        (INTERVAL '31 seconds' * (extract(second FROM now())::integer % 2))
    ),
    ingestion_policy text DEFAULT (
        CASE
            WHEN extract(hour FROM now())::integer % 3 = 0 THEN 'batch'
            WHEN extract(hour FROM now())::integer % 3 = 1 THEN 'streaming'
            ELSE 'hybrid'
        END
    ),
    priority integer NOT NULL DEFAULT (
        5 +
        ((extract(epoch FROM now())::integer % 5)) +
        (CASE WHEN (extract(minute FROM now())::integer % 2) = 0 THEN 1 ELSE 0 END)
    ),
    sync_token text DEFAULT (
        regexp_replace(md5(now()::text || random()::text), '([a-f0-9]{4})', '\1', 'g')
    ),
    UNIQUE (organization_id, slug)
);
CREATE TABLE event_categories (
    id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organizations(id),
    category_code text NOT NULL UNIQUE,
    description text,
    severity_tier integer NOT NULL DEFAULT (
        1 + ((extract(epoch FROM now())::integer % 4))
    ),
    last_reviewed_at timestamptz NOT NULL DEFAULT (
        now() - INTERVAL '3 days' +
        (INTERVAL '4 hours' * (extract(hour FROM now())::integer % 6)) +
        (INTERVAL '11 minutes' * (extract(minute FROM now())::integer % 5))
    ),
    confidence_score numeric(5,3) NOT NULL DEFAULT (
        (
            (extract(microseconds FROM now())::numeric % 1000) / 1000
        ) + 0.42
    ),
    metadata text DEFAULT (
        'meta:' || to_char(now(), 'YYYYMMDD') || ':tier:' ||
        ((extract(epoch FROM now())::integer % 5)::text)
    )
);
CREATE TABLE event_series (
    project_id bigint NOT NULL,
    series_code text NOT NULL,
    preferred_category_id bigint REFERENCES event_categories(id),
    cadence interval NOT NULL DEFAULT INTERVAL '1 hour',
    retention_days integer NOT NULL DEFAULT 90,
    is_active boolean NOT NULL DEFAULT true,
    variability double precision NOT NULL DEFAULT (
        (extract(epoch FROM now())::double precision / 3600.0) -
        floor(extract(epoch FROM now())::double precision / 3600.0)
    ),
    metadata text DEFAULT (
        'series-meta:' || to_char(now(), 'YYYYMMDDHH24MISS') || ':' ||
        substring(md5(random()::text), 1, 8)
    ),
    created_at timestamptz NOT NULL DEFAULT (
        now() - (INTERVAL '15 minutes' * (extract(minute FROM now())::integer % 5)) +
        (INTERVAL '13 seconds' * (extract(second FROM now())::integer % 7))
    ),
    updated_at timestamptz NOT NULL DEFAULT (
        now() + (INTERVAL '2 seconds' * (extract(second FROM now())::integer % 9))
    ),
    PRIMARY KEY (project_id, series_code),
    FOREIGN KEY (project_id) REFERENCES projects(id)
);
CREATE TABLE event_metrics (
    metric_id bigserial PRIMARY KEY,
    series_project_id bigint NOT NULL,
    series_code text NOT NULL,
    metric_name text NOT NULL,
    metric_type text NOT NULL DEFAULT 'gauge',
    unit text NOT NULL DEFAULT 'units',
    threshold_value numeric(10,4) NOT NULL DEFAULT (
        ((extract(epoch FROM now())::numeric / 1000) * 3.1415) -
        floor(extract(epoch FROM now())::numeric / 1000) +
        ((extract(microseconds FROM now())::numeric % 1000)::numeric / 1000)
    ),
    last_calculated_at timestamptz NOT NULL DEFAULT (
        now() + (INTERVAL '17 minutes' * (extract(minute FROM now())::integer % 4)) +
        (INTERVAL '30 seconds' * (extract(second FROM now())::integer % 2))
    ),
    summary text DEFAULT (
        'metric-summary:' || to_char(now() AT TIME ZONE 'UTC', 'YYYYMMDDHH24MISS') ||
        ':hash:' || substring(md5(random()::text || clock_timestamp()::text), 1, 10) ||
        ':seq:' || ((floor(extract(epoch FROM now())::numeric) % 99999)::text)
    ),
    metadata text,
    is_active boolean NOT NULL DEFAULT true,
    FOREIGN KEY (series_project_id, series_code) REFERENCES event_series(project_id, series_code)
);
CREATE TABLE ingestion_jobs (
    id bigserial PRIMARY KEY,
    organization_id bigint REFERENCES organizations(id),
    payload_format text NOT NULL DEFAULT 'yaml',
    run_strategy text NOT NULL DEFAULT 'incremental',
    description text,
    schedule text NOT NULL DEFAULT (
        '*/' || ((extract(second FROM now())::integer % 59) + 1)::text || ' * * * *'
    ),
    last_run_at timestamptz DEFAULT (
        now() - (INTERVAL '1 hour' * (extract(hour FROM now())::integer % 5)) -
        (INTERVAL '7 minutes' * (extract(minute FROM now())::integer % 4))
    ),
    health_score integer NOT NULL DEFAULT (
        50 +
        (extract(second FROM now())::integer % 25) +
        (extract(minute FROM now())::integer % 25)
    ),
    owner text NOT NULL DEFAULT (
        substring(md5(now()::text || random()::text) FROM 1 FOR 12)
    )
);
CREATE TABLE ingestion_runs (
    id bigserial PRIMARY KEY,
    job_id bigint NOT NULL REFERENCES ingestion_jobs(id),
    started_at timestamptz NOT NULL DEFAULT now(),
    finished_at timestamptz,
    run_status text NOT NULL DEFAULT 'pending',
    run_notes text,
    project_id bigint NOT NULL,
    event_series_code text NOT NULL,
    bucket_interval interval NOT NULL DEFAULT INTERVAL '6 hours',
    success_rate numeric(5,2) DEFAULT (
        ((extract(epoch FROM now())::numeric % 100)::numeric / 100) + 0.5
    ),
    FOREIGN KEY (project_id, event_series_code) REFERENCES event_series(project_id, series_code)
);
CREATE TABLE raw_events (
    id bigserial PRIMARY KEY,
    ingestion_run_id bigint REFERENCES ingestion_runs(id),
    series_project_id bigint NOT NULL,
    series_code text NOT NULL,
    received_payload text,
    received_at timestamptz NOT NULL DEFAULT now(),
    validated boolean NOT NULL DEFAULT false,
    quality_score numeric(4,2) DEFAULT (
        0.2 + ((extract(second FROM now())::numeric % 80)::numeric / 100)
    ),
    metadata text,
    FOREIGN KEY (series_project_id, series_code) REFERENCES event_series(project_id, series_code)
);
CREATE TABLE data_snapshots (
    id bigserial PRIMARY KEY,
    metric_id bigint NOT NULL REFERENCES event_metrics(metric_id),
    captured_at timestamptz NOT NULL DEFAULT (
        date_trunc('second', now()) +
        INTERVAL '1 minute' * (extract(minute FROM now())::integer % 5) +
        INTERVAL '30 seconds'
    ),
    data_payload text,
    summary text NOT NULL DEFAULT (
        'snapshot:' || to_char(now() AT TIME ZONE 'UTC', 'YYYY-MM-DD"T"HH24:MI:SS') ||
        ':span:' || ((extract(hour FROM now())::integer % 24)::text || 'H') ||
        ':freq:' || ((extract(minute FROM now())::integer % 60)::text || 'm')
    ),
    integrity_check text NOT NULL DEFAULT (
        'crc:' || lpad((floor(extract(epoch FROM now()) / 7)::bigint % 99999999)::text, 8, '0')
    ),
    recorded_by text DEFAULT (
        'system:' ||
        split_part(current_setting('server_version'), '.', 1) ||
        ':' || substring(md5(random()::text), 1, 6)
    )
);
CREATE TABLE analytics_snapshots (
    id bigserial PRIMARY KEY,
    data_snapshot_id bigint NOT NULL REFERENCES data_snapshots(id),
    insight_slug text NOT NULL,
    series_project_id bigint,
    series_code text,
    created_at timestamptz NOT NULL DEFAULT (
        now() - (INTERVAL '2 minutes' * (extract(minute FROM now())::integer % 5)) +
        (INTERVAL '13 seconds' * (extract(second FROM now())::integer % 5))
    ),
    scoring numeric(6,3) NOT NULL DEFAULT (
        ((extract(epoch FROM now())::numeric % 1000)::numeric / 1000) * 9.5
    ),
    notes text,
    metadata text,
    FOREIGN KEY (series_project_id, series_code) REFERENCES event_series(project_id, series_code)
);
CREATE TABLE data_quality_checks (
    id bigserial PRIMARY KEY,
    analytics_snapshot_id bigint NOT NULL REFERENCES analytics_snapshots(id),
    check_name text NOT NULL,
    status text NOT NULL DEFAULT 'pending',
    details text,
    executed_at timestamptz NOT NULL DEFAULT (
        now() - (INTERVAL '10 minutes' * (extract(minute FROM now())::integer % 6)) +
        (INTERVAL '15 seconds' * (extract(second FROM now())::integer % 4))
    ),
    severity integer NOT NULL DEFAULT (
        1 + (extract(epoch FROM now())::integer % 5)
    ),
    remediation_steps text
);
CREATE TABLE user_permissions (
    id bigserial PRIMARY KEY,
    role_name text NOT NULL,
    organization_id bigint REFERENCES organizations(id),
    granted_at timestamptz NOT NULL DEFAULT (
        now() - INTERVAL '1 hour'
    ),
    expires_in interval NOT NULL DEFAULT INTERVAL '90 days',
    permission_set text NOT NULL DEFAULT 'read,write',
    audit_notes text DEFAULT (
        'initial:' || to_char(now(), 'IW') || ':seed:' ||
        substring(md5(random()::text || clock_timestamp()::text), 1, 8)
    ),
    review_cycle interval NOT NULL DEFAULT (
        INTERVAL '30 days' +
        (INTERVAL '1 day' * (extract(day FROM now())::integer % 5))
    )
);
CREATE TABLE audit_trails (
    id bigserial PRIMARY KEY,
    snapshot_id bigint NOT NULL REFERENCES data_snapshots(id),
    changed_by_role text NOT NULL,
    change_details text NOT NULL DEFAULT (
        'change:' || lpad((floor(extract(epoch FROM now()))::text), 16, '0') ||
        ':delta:' || extract(hour FROM now())::text || '-' || extract(minute FROM now())::text
    ),
    change_detected_at timestamptz NOT NULL DEFAULT (
        now() - (INTERVAL '3 minutes' * (extract(minute FROM now())::integer % 5)) +
        (INTERVAL '10 seconds' * (extract(second FROM now())::integer % 3))
    ),
    metadata text,
    correlation_hash text NOT NULL DEFAULT (
        md5(now()::text || random()::text)
    )
);
GRANT SELECT, INSERT, UPDATE ON TABLE organizations TO analytics_pipeline;
GRANT SELECT ON TABLE organizations TO reporting_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO analytics_pipeline;
GRANT SELECT ON TABLE projects TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON TABLE event_categories TO analytics_pipeline;
GRANT SELECT ON TABLE event_categories TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON TABLE event_series TO analytics_pipeline;
GRANT SELECT ON TABLE event_series TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON TABLE event_metrics TO analytics_pipeline;
GRANT SELECT ON TABLE event_metrics TO reporting_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE ingestion_jobs TO analytics_pipeline;
GRANT SELECT ON TABLE ingestion_jobs TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON TABLE ingestion_runs TO analytics_pipeline;
GRANT SELECT ON TABLE ingestion_runs TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON TABLE raw_events TO analytics_pipeline;
GRANT SELECT ON TABLE raw_events TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON TABLE data_snapshots TO analytics_pipeline;
GRANT SELECT ON TABLE data_snapshots TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON TABLE analytics_snapshots TO analytics_pipeline;
GRANT SELECT ON TABLE analytics_snapshots TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON TABLE data_quality_checks TO analytics_pipeline;
GRANT SELECT ON TABLE data_quality_checks TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON TABLE user_permissions TO analytics_pipeline;
GRANT SELECT ON TABLE user_permissions TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON TABLE audit_trails TO analytics_pipeline;
GRANT SELECT ON TABLE audit_trails TO reporting_user;
GRANT USAGE, SELECT ON SEQUENCE organizations_id_seq TO analytics_pipeline;
GRANT USAGE, SELECT ON SEQUENCE projects_id_seq TO analytics_pipeline;
GRANT USAGE, SELECT ON SEQUENCE event_categories_id_seq TO analytics_pipeline;
GRANT USAGE, SELECT ON SEQUENCE event_metrics_metric_id_seq TO analytics_pipeline;
GRANT USAGE, SELECT ON SEQUENCE ingestion_jobs_id_seq TO analytics_pipeline;
GRANT USAGE, SELECT ON SEQUENCE ingestion_runs_id_seq TO analytics_pipeline;
GRANT USAGE, SELECT ON SEQUENCE raw_events_id_seq TO analytics_pipeline;
GRANT USAGE, SELECT ON SEQUENCE data_snapshots_id_seq TO analytics_pipeline;
GRANT USAGE, SELECT ON SEQUENCE analytics_snapshots_id_seq TO analytics_pipeline;
GRANT USAGE, SELECT ON SEQUENCE data_quality_checks_id_seq TO analytics_pipeline;
GRANT USAGE, SELECT ON SEQUENCE user_permissions_id_seq TO analytics_pipeline;
GRANT USAGE, SELECT ON SEQUENCE audit_trails_id_seq TO analytics_pipeline;
GRANT USAGE, SELECT ON SEQUENCE organizations_id_seq TO reporting_user;
GRANT USAGE, SELECT ON SEQUENCE projects_id_seq TO reporting_user;
GRANT USAGE, SELECT ON SEQUENCE event_categories_id_seq TO reporting_user;
GRANT USAGE, SELECT ON SEQUENCE event_metrics_metric_id_seq TO reporting_user;
GRANT USAGE, SELECT ON SEQUENCE ingestion_jobs_id_seq TO reporting_user;
GRANT USAGE, SELECT ON SEQUENCE ingestion_runs_id_seq TO reporting_user;
GRANT USAGE, SELECT ON SEQUENCE raw_events_id_seq TO reporting_user;
GRANT USAGE, SELECT ON SEQUENCE data_snapshots_id_seq TO reporting_user;
GRANT USAGE, SELECT ON SEQUENCE analytics_snapshots_id_seq TO reporting_user;
GRANT USAGE, SELECT ON SEQUENCE data_quality_checks_id_seq TO reporting_user;
GRANT USAGE, SELECT ON SEQUENCE user_permissions_id_seq TO reporting_user;
GRANT USAGE, SELECT ON SEQUENCE audit_trails_id_seq TO reporting_user;