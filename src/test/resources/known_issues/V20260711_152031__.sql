DROP TABLE IF EXISTS policy_adaptations CASCADE;
DROP TABLE IF EXISTS strategy_nodes CASCADE;
DROP TABLE IF EXISTS aggregate_metrics CASCADE;
DROP TABLE IF EXISTS collaborative_logs CASCADE;
DROP TABLE IF EXISTS legacies CASCADE;
DROP TABLE IF EXISTS resource_cycles CASCADE;
DROP TABLE IF EXISTS project_overtures CASCADE;
DROP TABLE IF EXISTS contributors CASCADE;
DROP SEQUENCE IF EXISTS policy_adaptations_seq;
DROP SEQUENCE IF EXISTS strategy_nodes_seq;
DROP SEQUENCE IF EXISTS aggregate_metrics_seq;
DROP SEQUENCE IF EXISTS collaborative_logs_seq;
DROP SEQUENCE IF EXISTS legacies_seq;
DROP SEQUENCE IF EXISTS resource_cycles_seq;
DROP SEQUENCE IF EXISTS project_overtures_seq;
DROP SEQUENCE IF EXISTS contributors_seq;
DROP ROLE IF EXISTS reporting_reader;
DROP ROLE IF EXISTS reporting_writer;
CREATE ROLE reporting_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE reporting_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE SEQUENCE contributors_seq START 1000 INCREMENT 1 MINVALUE 1000 CACHE 20;
CREATE SEQUENCE project_overtures_seq START 5000 INCREMENT 5 MINVALUE 5000 CACHE 25;
CREATE SEQUENCE resource_cycles_seq START 10000 INCREMENT 10 MINVALUE 10000 CACHE 25;
CREATE SEQUENCE legacies_seq START 15000 INCREMENT 5 MINVALUE 15000 CACHE 15;
CREATE SEQUENCE collaborative_logs_seq START 20000 INCREMENT 1 MINVALUE 20000 CACHE 20;
CREATE SEQUENCE aggregate_metrics_seq START 25000 INCREMENT 10 MINVALUE 25000 CACHE 30;
CREATE SEQUENCE strategy_nodes_seq START 30000 INCREMENT 5 MINVALUE 30000 CACHE 20;
CREATE SEQUENCE policy_adaptations_seq START 35000 INCREMENT 10 MINVALUE 35000 CACHE 25;
CREATE TABLE contributors (
    contributor_id BIGINT PRIMARY KEY DEFAULT nextval('contributors_seq'::regclass),
    full_identity TEXT NOT NULL,
    role_affiliation TEXT NOT NULL,
    profile_blurb TEXT NOT NULL DEFAULT (
        'Contributor ' || substring(md5(random()::text) FROM 1 FOR 6) || ' navigates ' ||
        to_char(clock_timestamp() at time zone 'UTC', 'YYYY-MM-DD')
    ),
    contact_email TEXT UNIQUE NOT NULL,
    last_sync TIMESTAMPTZ NOT NULL DEFAULT (clock_timestamp() at time zone 'UTC'),
    reputation_points DOUBLE PRECISION NOT NULL DEFAULT round(((random() * 3200 + 100)::numeric), 2),
    engagement_tags TEXT[] NOT NULL DEFAULT array_cat(ARRAY['alpha'], ARRAY['beta','gamma']),
    metadata_deep TEXT NOT NULL DEFAULT (
        'Meta-' ||
        substring(md5(concat_ws('|', (clock_timestamp() at time zone 'UTC')::text, random()::text)) FROM 1 FOR 14) ||
        '-' || lpad((extract(epoch from clock_timestamp() at time zone 'UTC')::BIGINT % 9999)::text, 4, '0')
    ),
    preferred_shifts TEXT[] NOT NULL DEFAULT array_cat(ARRAY['day'], ARRAY['night','weekend']),
    preferred_locale TEXT NOT NULL DEFAULT 'en_US'
);
CREATE TABLE project_overtures (
    overture_id BIGINT PRIMARY KEY DEFAULT nextval('project_overtures_seq'::regclass),
    title TEXT NOT NULL,
    summary TEXT NOT NULL DEFAULT (
        'Summary ' ||
        substring(md5(concat_ws('-', now()::text, random()::text, clock_timestamp()::text)) FROM 1 FOR 12) ||
        ' in ' || to_char(clock_timestamp() at time zone 'UTC', 'TZ')
    ),
    created_by BIGINT NOT NULL REFERENCES contributors(contributor_id),
    launch_code TEXT NOT NULL DEFAULT (
        'LC-' || to_char(clock_timestamp() at time zone 'UTC', 'YYYYMMDDHH24MISS') ||
        '-' || substring(md5(random()::text) FROM 1 FOR 6)
    ),
    current_phase TEXT NOT NULL DEFAULT 'initiation',
    priority_score DOUBLE PRECISION NOT NULL DEFAULT random(),
    visibility_mask TEXT NOT NULL DEFAULT (
        'VIS-' ||
        substring(
            md5(concat_ws('~', random()::text, now()::text, extract(epoch from clock_timestamp() at time zone 'UTC')::text)) FROM 1 FOR 9
        )
    ),
    stakeholder_contacts TEXT[] NOT NULL DEFAULT array_cat(ARRAY['lead'], ARRAY['advisor','sponsor']),
    document_location TEXT NOT NULL DEFAULT (
        '/projects/' || to_char(clock_timestamp() at time zone 'UTC', 'YYYYMM') || '/docs/' ||
        substring(md5(random()::text), 1, 4)
    ),
    archival_ready BOOLEAN NOT NULL DEFAULT false,
    resilience_score INTEGER NOT NULL DEFAULT ((floor(random() * 100 + 1))::INT),
    guideline_hash TEXT NOT NULL DEFAULT (
        'G-' ||
        substring(
            md5(concat_ws(':', random()::text, now()::text, to_char(clock_timestamp() at time zone 'UTC', 'YYYYMMDD'))) FROM 1 FOR 12
        )
    ),
    published_at TIMESTAMPTZ NOT NULL DEFAULT (now() at time zone 'UTC')
);
CREATE TABLE resource_cycles (
    cycle_id BIGINT PRIMARY KEY DEFAULT nextval('resource_cycles_seq'::regclass),
    overture_id BIGINT NOT NULL REFERENCES project_overtures(overture_id),
    cycle_name TEXT NOT NULL DEFAULT (
        'Cycle ' ||
        substring(
            md5(concat_ws(',', now()::text, random()::text, clock_timestamp()::text)) FROM 1 FOR 9
        )
    ),
    start_checkpoint TIMESTAMPTZ NOT NULL DEFAULT (now() at time zone 'UTC'),
    end_checkpoint TIMESTAMPTZ,
    effort_budget NUMERIC(14,2) NOT NULL DEFAULT round(((random() * 50000 + 1000)::numeric), 2),
    resource_pool TEXT[] NOT NULL DEFAULT array_cat(ARRAY['engineers'], ARRAY['designers','quality']),
    status_flags TEXT NOT NULL DEFAULT (
        'FLAGS-' || substring(md5(random()::text || (clock_timestamp() at time zone 'UTC')::text) FROM 1 FOR 8)
    ),
    tracing_reference TEXT NOT NULL DEFAULT (
        concat(
            'TRC-', to_char(clock_timestamp() at time zone 'UTC', 'MMDDHH24MI'), '-', substring(md5(random()::text), 1, 4), '-',
            substring(md5((clock_timestamp() at time zone 'UTC')::text), 1, 4)
        )
    ),
    estimated_completion TIMESTAMPTZ NOT NULL DEFAULT (now() at time zone 'UTC' + interval '30 days'),
    adjustment_notes TEXT NOT NULL DEFAULT (
        'Adjustments logged at ' || to_char(now() at time zone 'UTC', 'YYYY-MM-DD"T"HH24:MI:SS"Z"') ||
        ' recorded by ' || substring(md5(random()::text), 1, 5)
    )
);
CREATE TABLE legacies (
    legacy_id BIGINT PRIMARY KEY DEFAULT nextval('legacies_seq'::regclass),
    cycle_id BIGINT NOT NULL REFERENCES resource_cycles(cycle_id),
    summary TEXT NOT NULL,
    flagged BOOLEAN NOT NULL DEFAULT (random() > 0.5),
    responsible_team TEXT NOT NULL DEFAULT (
        'Team ' || substring(md5(random()::text || now()::text), 1, 4)
    ),
    artifact_location TEXT NOT NULL DEFAULT (
        '/archive/' || to_char(now() at time zone 'UTC', 'YYYYMM') || '/' ||
        substring(md5(random()::text || substring(clock_timestamp()::text, 1, 8)), 1, 6)
    ),
    impact_score INTEGER NOT NULL DEFAULT ((floor(random() * 50 + 1))::INT),
    notes TEXT NOT NULL DEFAULT (
        'Notes ' ||
        substring(
            md5(concat_ws('-', random()::text, clock_timestamp() at time zone 'UTC'::text, now()::text)) FROM 1 FOR 18
        )
    ),
    documented_at TIMESTAMPTZ NOT NULL DEFAULT (now() at time zone 'UTC'),
    consecutive_cycles INTEGER NOT NULL DEFAULT ((floor(random() * 5 + 1))::INT)
);
CREATE TABLE collaborative_logs (
    log_id BIGINT PRIMARY KEY DEFAULT nextval('collaborative_logs_seq'::regclass),
    overture_id BIGINT NOT NULL REFERENCES project_overtures(overture_id),
    contributor_id BIGINT NOT NULL REFERENCES contributors(contributor_id),
    log_timestamp TIMESTAMPTZ NOT NULL DEFAULT (now() at time zone 'UTC'),
    log_text TEXT NOT NULL DEFAULT (
        'Log entry ' || to_char(now() at time zone 'UTC', 'YYYYMMDDHH24MISS') || ' for ' ||
        substring(md5(random()::text) FROM 1 FOR 6)
    ),
    lineage_hash TEXT NOT NULL DEFAULT (
        substring(md5(concat_ws('::', now()::text, random()::text, to_char(now() at time zone 'UTC', 'YYYY-MM-DD'))) FROM 1 FOR 12)
    ),
    state_snapshot TEXT NOT NULL DEFAULT ('snapshot-' || substring(md5(random()::text) FROM 1 FOR 5)),
    importance DOUBLE PRECISION NOT NULL DEFAULT random(),
    project_reference TEXT NOT NULL DEFAULT (
        'PX-' || to_char(now() at time zone 'UTC', 'DDD') || '-' ||
        substring(
            md5(concat_ws('-', random()::text, to_char(clock_timestamp() at time zone 'UTC', 'HH24MI'), now()::text)) FROM 1 FOR 5
        )
    )
);
CREATE TABLE aggregate_metrics (
    metric_id BIGINT PRIMARY KEY DEFAULT nextval('aggregate_metrics_seq'::regclass),
    cycle_id BIGINT NOT NULL REFERENCES resource_cycles(cycle_id),
    overture_id BIGINT NOT NULL REFERENCES project_overtures(overture_id),
    metric_name TEXT NOT NULL,
    metric_value DOUBLE PRECISION NOT NULL DEFAULT (random() * 100),
    collected_at TIMESTAMPTZ NOT NULL DEFAULT (now() at time zone 'UTC'),
    distribution TEXT NOT NULL DEFAULT (
        'DISTR-' || substring(
            md5(concat_ws('-', random()::text, to_char(clock_timestamp() at time zone 'UTC', 'YYYYMMDDHH24MISS'), now()::text)) FROM 1 FOR 7
        )
    ),
    notes TEXT NOT NULL DEFAULT (
        'Aggregated ' || to_char(clock_timestamp() at time zone 'UTC', 'MMDDHH24') || '-' || substring(md5(random()::text) FROM 1 FOR 5)
    ),
    evaluation_point TEXT NOT NULL DEFAULT (
        'Evaluation as of ' || to_char(now() at time zone 'UTC', 'YYYY-MM-DD"T"HH24:MI:SS"Z"')
    )
);
CREATE TABLE strategy_nodes (
    strategy_id BIGINT PRIMARY KEY DEFAULT nextval('strategy_nodes_seq'::regclass),
    overture_id BIGINT NOT NULL REFERENCES project_overtures(overture_id),
    legacy_id BIGINT NOT NULL REFERENCES legacies(legacy_id),
    node_name TEXT NOT NULL,
    formation_notes TEXT NOT NULL DEFAULT (
        'Node formed during ' || to_char(now() at time zone 'UTC', 'YYYY-MM-DD HH24:MI') ||
        ' with context ' || substring(md5(random()::text || now()::text) FROM 1 FOR 8)
    ),
    signal_strength DOUBLE PRECISION NOT NULL DEFAULT (0.5 + random() * 0.5),
    alignment_tags TEXT[] NOT NULL DEFAULT array_cat(ARRAY['core'], ARRAY['adaptive','resilience','forward']),
    readiness BOOLEAN NOT NULL DEFAULT (random() > 0.3),
    checksum TEXT NOT NULL DEFAULT (
        'CHK-' || substring(md5(concat_ws(';', random()::text, now()::text, clock_timestamp() at time zone 'UTC'::text)) FROM 1 FOR 8)
    ),
    monitoring_window INTERVAL NOT NULL DEFAULT interval '14 days'
);
CREATE TABLE policy_adaptations (
    adaptation_id BIGINT PRIMARY KEY DEFAULT nextval('policy_adaptations_seq'::regclass),
    cycle_id BIGINT NOT NULL REFERENCES resource_cycles(cycle_id),
    overture_id BIGINT NOT NULL REFERENCES project_overtures(overture_id),
    adaptation_label TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT (now() at time zone 'UTC'),
    rationale TEXT NOT NULL DEFAULT (
        'Rationale recorded at ' || to_char(clock_timestamp() at time zone 'UTC', 'YYYY-MM-DD"T"HH24:MI:SS"Z"') ||
        ' by ' || substring(md5(random()::text) FROM 1 FOR 6)
    ),
    applied BOOLEAN NOT NULL DEFAULT false,
    compliance_score DOUBLE PRECISION NOT NULL DEFAULT round(((random() * 20 + 80)::numeric), 2),
    reference_guid TEXT NOT NULL DEFAULT (
        'GUID-' ||
        substring(
            md5(concat_ws(':', random()::text, now()::text, to_char(clock_timestamp() at time zone 'UTC', 'YYYYMMDD'))) FROM 1 FOR 11
        )
    ),
    adaptation_notes TEXT NOT NULL DEFAULT (
        'Adaptation detail ' || substring(md5(random()::text) FROM 1 FOR 10) ||
        ' logged at ' || to_char(now() at time zone 'UTC', 'HH24:MI:SS')
    )
);
REVOKE ALL ON TABLE contributors FROM PUBLIC;
REVOKE ALL ON TABLE project_overtures FROM PUBLIC;
REVOKE ALL ON TABLE resource_cycles FROM PUBLIC;
REVOKE ALL ON TABLE legacies FROM PUBLIC;
REVOKE ALL ON TABLE collaborative_logs FROM PUBLIC;
REVOKE ALL ON TABLE aggregate_metrics FROM PUBLIC;
REVOKE ALL ON TABLE strategy_nodes FROM PUBLIC;
REVOKE ALL ON TABLE policy_adaptations FROM PUBLIC;
GRANT SELECT ON TABLE contributors TO reporting_reader;
GRANT SELECT, INSERT, UPDATE ON TABLE contributors TO reporting_writer;
GRANT USAGE ON SEQUENCE contributors_seq TO reporting_reader;
GRANT USAGE ON SEQUENCE contributors_seq TO reporting_writer;
GRANT SELECT ON TABLE project_overtures TO reporting_reader;
GRANT SELECT, INSERT, UPDATE ON TABLE project_overtures TO reporting_writer;
GRANT USAGE ON SEQUENCE project_overtures_seq TO reporting_reader;
GRANT USAGE ON SEQUENCE project_overtures_seq TO reporting_writer;
GRANT SELECT ON TABLE resource_cycles TO reporting_reader;
GRANT SELECT, INSERT ON TABLE resource_cycles TO reporting_writer;
GRANT USAGE ON SEQUENCE resource_cycles_seq TO reporting_reader;
GRANT USAGE ON SEQUENCE resource_cycles_seq TO reporting_writer;
GRANT SELECT ON TABLE legacies TO reporting_reader;
GRANT SELECT, INSERT ON TABLE legacies TO reporting_writer;
GRANT USAGE ON SEQUENCE legacies_seq TO reporting_reader;
GRANT USAGE ON SEQUENCE legacies_seq TO reporting_writer;
GRANT SELECT ON TABLE collaborative_logs TO reporting_reader;
GRANT SELECT, INSERT ON TABLE collaborative_logs TO reporting_writer;
GRANT USAGE ON SEQUENCE collaborative_logs_seq TO reporting_reader;
GRANT USAGE ON SEQUENCE collaborative_logs_seq TO reporting_writer;
GRANT SELECT ON TABLE aggregate_metrics TO reporting_reader;
GRANT SELECT, INSERT ON TABLE aggregate_metrics TO reporting_writer;
GRANT USAGE ON SEQUENCE aggregate_metrics_seq TO reporting_reader;
GRANT USAGE ON SEQUENCE aggregate_metrics_seq TO reporting_writer;
GRANT SELECT ON TABLE strategy_nodes TO reporting_reader;
GRANT SELECT, INSERT ON TABLE strategy_nodes TO reporting_writer;
GRANT USAGE ON SEQUENCE strategy_nodes_seq TO reporting_reader;
GRANT USAGE ON SEQUENCE strategy_nodes_seq TO reporting_writer;
GRANT SELECT ON TABLE policy_adaptations TO reporting_reader;
GRANT SELECT, INSERT ON TABLE policy_adaptations TO reporting_writer;
GRANT USAGE ON SEQUENCE policy_adaptations_seq TO reporting_reader;
GRANT USAGE ON SEQUENCE policy_adaptations_seq TO reporting_writer;