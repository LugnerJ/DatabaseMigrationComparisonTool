DROP TABLE IF EXISTS project_user_preferences;
DROP TABLE IF EXISTS project_users;
DROP TABLE IF EXISTS project_metrics;
DROP TABLE IF EXISTS project_events;
DROP TABLE IF EXISTS export_requests;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS organization_contacts;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organizations;
DROP SEQUENCE IF EXISTS project_user_pref_id_seq;
DROP SEQUENCE IF EXISTS project_user_token_seq;
DROP SEQUENCE IF EXISTS project_user_id_seq;
DROP SEQUENCE IF EXISTS project_metrics_id_seq;
DROP SEQUENCE IF EXISTS project_event_key_seq;
DROP SEQUENCE IF EXISTS project_event_id_seq;
DROP SEQUENCE IF EXISTS export_request_key_seq;
DROP SEQUENCE IF EXISTS export_request_id_seq;
DROP SEQUENCE IF EXISTS audit_log_id_seq;
DROP SEQUENCE IF EXISTS organization_contact_id_seq;
DROP SEQUENCE IF EXISTS project_code_seq;
DROP SEQUENCE IF EXISTS project_id_seq;
DROP SEQUENCE IF EXISTS org_id_seq;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
CREATE ROLE app_admin
  WITH
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    INHERIT;
CREATE ROLE app_reader
  WITH
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    INHERIT;
CREATE ROLE app_writer
  WITH
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    INHERIT;
CREATE SEQUENCE org_id_seq
  START WITH 1000
  INCREMENT BY 1
  MINVALUE 1000
  CACHE 50;
CREATE SEQUENCE project_id_seq
  START WITH 10000
  INCREMENT BY 5
  MINVALUE 10000
  CACHE 25;
CREATE SEQUENCE project_code_seq
  START WITH 1
  INCREMENT BY 1
  MINVALUE 1
  CACHE 10;
CREATE SEQUENCE project_event_id_seq
  START WITH 50000
  INCREMENT BY 10
  MINVALUE 50000
  CACHE 40;
CREATE SEQUENCE project_event_key_seq
  START WITH 1
  INCREMENT BY 1
  MINVALUE 1
  CACHE 20;
CREATE SEQUENCE export_request_id_seq
  START WITH 30000
  INCREMENT BY 3
  MINVALUE 30000
  CACHE 15;
CREATE SEQUENCE export_request_key_seq
  START WITH 1
  INCREMENT BY 2
  MINVALUE 1
  CACHE 10;
CREATE SEQUENCE audit_log_id_seq
  START WITH 70000
  INCREMENT BY 7
  MINVALUE 70000
  CACHE 5;
CREATE SEQUENCE organization_contact_id_seq
  START WITH 2000
  INCREMENT BY 1
  MINVALUE 2000
  CACHE 10;
CREATE SEQUENCE project_metrics_id_seq
  START WITH 80000
  INCREMENT BY 4
  MINVALUE 80000
  CACHE 10;
CREATE SEQUENCE project_user_id_seq
  START WITH 20000
  INCREMENT BY 2
  MINVALUE 20000
  CACHE 20;
CREATE SEQUENCE project_user_token_seq
  START WITH 1
  INCREMENT BY 3
  MINVALUE 1
  CACHE 20;
CREATE SEQUENCE project_user_pref_id_seq
  START WITH 90000
  INCREMENT BY 2
  MINVALUE 90000
  CACHE 10;
CREATE TABLE organizations (
    id bigint NOT NULL DEFAULT nextval('org_id_seq'),
    name text NOT NULL,
    domain text,
    industry text NOT NULL DEFAULT 'technology',
    created_at timestamp with time zone NOT NULL DEFAULT now(),
    metadata json NOT NULL DEFAULT ('{}')::json,
    active boolean NOT NULL DEFAULT TRUE,
    region text NOT NULL DEFAULT 'global',
    founded_year smallint NOT NULL DEFAULT extract(year FROM current_date)::smallint,
    notes text NOT NULL DEFAULT 'Operations has not yet supplied formal briefing for the organization record.',
    PRIMARY KEY (id),
    UNIQUE (domain),
    CHECK (length(name) > 1 AND length(name) < 255),
    CHECK (industry IN ('technology','engineering','media','healthcare','finance','research')),
    CHECK (region IN ('global','north-america','europe','asia-pacific','latin-america')),
    CHECK ((domain IS NULL OR length(domain) > 0) AND (domain IS NULL OR position('@' IN domain) = 0))
);
CREATE TABLE organization_contacts (
    id bigint NOT NULL DEFAULT nextval('organization_contact_id_seq'),
    organization_id bigint NOT NULL REFERENCES organizations(id),
    contact_type text NOT NULL,
    contact_value text NOT NULL,
    is_primary boolean NOT NULL DEFAULT FALSE,
    added_at timestamp with time zone NOT NULL DEFAULT now(),
    notes text NOT NULL DEFAULT 'Automated contact created during system bootstrap evaluation.',
    PRIMARY KEY (id),
    UNIQUE (organization_id, contact_type, contact_value),
    CHECK (contact_type IN ('phone','email','manager','slack')),
    CHECK (length(contact_value) > 5)
);
CREATE TABLE projects (
    id bigint NOT NULL DEFAULT nextval('project_id_seq'),
    organization_id bigint NOT NULL REFERENCES organizations(id),
    project_code text NOT NULL DEFAULT concat('PRJ-', to_char(nextval('project_code_seq'), 'FM000000')),
    title text NOT NULL,
    summary text NOT NULL DEFAULT 'New project summary is pending and will be updated once detailed briefing is posted by the operations team, enabling multi-discipline stakeholders to align their statements of work.',
    status text NOT NULL DEFAULT 'draft',
    priority smallint NOT NULL DEFAULT 3,
    budget numeric(18,2) NOT NULL DEFAULT 0.00,
    threshold numeric(18,2) NOT NULL DEFAULT 0.00,
    metadata json NOT NULL DEFAULT ('{}')::json,
    phase text NOT NULL DEFAULT 'initiation',
    start_date date NOT NULL DEFAULT (current_date + 1),
    deadline date NOT NULL DEFAULT (current_date + (CASE WHEN extract(isodow FROM current_date) IN (6,7) THEN 35 ELSE 50 END)),
    created_at timestamp with time zone NOT NULL DEFAULT now(),
    updated_at timestamp with time zone NOT NULL DEFAULT now(),
    deleted_at timestamp with time zone,
    PRIMARY KEY (id),
    UNIQUE (project_code),
    CHECK (priority BETWEEN 1 AND 5),
    CHECK (budget >= 0 AND threshold >= 0),
    CHECK (threshold <= budget + 100000),
    CHECK (status IN ('draft','planning','in_progress','paused','completed','archived')),
    CHECK (phase IN ('initiation','planning','execution','monitoring','closure'))
);
CREATE TABLE project_metrics (
    id bigint NOT NULL DEFAULT nextval('project_metrics_id_seq'),
    project_id bigint NOT NULL REFERENCES projects(id),
    metric_type text NOT NULL,
    metric_value numeric(12,4) NOT NULL DEFAULT 0.0000,
    measurement_time timestamp with time zone NOT NULL DEFAULT now(),
    value_comment text NOT NULL DEFAULT 'Awaiting analyst notes for this measure based on the latest pipeline digest.',
    PRIMARY KEY (id),
    CHECK (metric_value >= 0),
    CHECK (metric_type IN ('velocity','quality','risk','cost','engagement'))
);
CREATE TABLE project_events (
    id bigint NOT NULL DEFAULT nextval('project_event_id_seq'),
    project_id bigint NOT NULL REFERENCES projects(id),
    event_time timestamp with time zone NOT NULL DEFAULT now(),
    event_type text NOT NULL,
    event_payload text NOT NULL DEFAULT 'event_payload_not_set',
    score numeric(7,3) NOT NULL DEFAULT round(((cos(random() * pi()) + 1) * 25 + 10)::numeric, 3),
    event_key text NOT NULL DEFAULT substring(md5(clock_timestamp()::text || random()::text || nextval('project_event_key_seq')::text), 1, 32),
    processed boolean NOT NULL DEFAULT FALSE,
    PRIMARY KEY (id),
    CHECK (length(event_type) > 0)
);
CREATE TABLE export_requests (
    id bigint NOT NULL DEFAULT nextval('export_request_id_seq'),
    organization_id bigint NOT NULL REFERENCES organizations(id),
    project_id bigint REFERENCES projects(id),
    status text NOT NULL DEFAULT 'queued',
    requested_by text NOT NULL,
    priority smallint NOT NULL DEFAULT 2,
    initiated_at timestamp with time zone NOT NULL DEFAULT now(),
    expires_at timestamp with time zone NOT NULL DEFAULT (now() + interval '30 days'),
    request_key text NOT NULL DEFAULT substring(md5(clock_timestamp()::text || random()::text || nextval('export_request_key_seq')::text), 1, 32),
    parameters json NOT NULL DEFAULT ('[]')::json,
    notes text NOT NULL DEFAULT 'No additional notes provided.',
    PRIMARY KEY (id),
    CHECK (priority BETWEEN 1 AND 5),
    CHECK (status IN ('queued','processing','completed','failed','cancelled'))
);
CREATE TABLE audit_logs (
    id bigint NOT NULL DEFAULT nextval('audit_log_id_seq'),
    project_event_id bigint NOT NULL REFERENCES project_events(id),
    recorded_at timestamp with time zone NOT NULL DEFAULT now(),
    actor text NOT NULL,
    action text NOT NULL,
    details text NOT NULL DEFAULT 'Details will be added by the system integrator once the event is enriched with diagnostic traces.',
    severity smallint NOT NULL DEFAULT 3,
    resolved boolean NOT NULL DEFAULT FALSE,
    PRIMARY KEY (id),
    CHECK (severity BETWEEN 0 AND 9)
);
CREATE TABLE project_users (
    id bigint NOT NULL DEFAULT nextval('project_user_id_seq'),
    project_id bigint NOT NULL REFERENCES projects(id),
    user_login text NOT NULL,
    role text NOT NULL DEFAULT 'viewer',
    assigned_at timestamp with time zone NOT NULL DEFAULT now(),
    expires_at timestamp with time zone,
    session_token text NOT NULL DEFAULT substring(md5(clock_timestamp()::text || random()::text || nextval('project_user_token_seq')::text), 1, 24),
    active boolean NOT NULL DEFAULT TRUE,
    timezone text NOT NULL DEFAULT 'UTC',
    language text NOT NULL DEFAULT 'en-US',
    preferences_summary text NOT NULL DEFAULT 'Initial profile without any overrides.',
    PRIMARY KEY (id),
    UNIQUE (project_id, user_login),
    CHECK (role IN ('viewer','editor','owner','manager'))
);
CREATE TABLE project_user_preferences (
    id bigint NOT NULL DEFAULT nextval('project_user_pref_id_seq'),
    project_user_id bigint NOT NULL REFERENCES project_users(id),
    preference_data json NOT NULL DEFAULT ('{}')::json,
    updated_at timestamp with time zone NOT NULL DEFAULT now(),
    freshness_interval interval NOT NULL DEFAULT '7 days',
    PRIMARY KEY (id),
    UNIQUE (project_user_id),
    CHECK (freshness_interval >= interval '1 day')
);
CREATE INDEX organizations_domain_idx ON organizations (domain);
CREATE INDEX organizations_active_idx ON organizations (active, industry);
CREATE INDEX organizations_created_idx ON organizations (created_at DESC);
CREATE INDEX organization_contacts_org_idx ON organization_contacts (organization_id);
CREATE INDEX projects_org_idx ON projects (organization_id);
CREATE INDEX projects_status_priority_idx ON projects (status, priority);
CREATE INDEX projects_deadline_idx ON projects (deadline);
CREATE INDEX project_metrics_project_idx ON project_metrics (project_id);
CREATE INDEX project_events_project_idx ON project_events (project_id);
CREATE INDEX project_events_score_idx ON project_events (score);
CREATE INDEX export_requests_org_idx ON export_requests (organization_id);
CREATE INDEX export_requests_status_idx ON export_requests (status);
CREATE INDEX audit_logs_event_idx ON audit_logs (project_event_id);
CREATE INDEX project_users_project_login_idx ON project_users (project_id, user_login);
CREATE INDEX project_user_preferences_user_idx ON project_user_preferences (project_user_id);
INSERT INTO organizations (name, domain, industry, metadata, region, active, founded_year)
VALUES
    ('Catalyst Research', 'catalyst.example.com', 'research', ('{"vertical":"pharma","tier":2}')::json, 'north-america', TRUE, 2010),
    ('Summit Engineering', 'summit.example.net', 'engineering', ('{"vertical":"energy","tier":1}')::json, 'europe', TRUE, 2012),
    ('Lighthouse Media', 'lighthouse.media', 'media', ('{"vertical":"media","tier":3}')::json, 'asia-pacific', FALSE, 2015),
    ('Harbor Finance', 'harbor.finance', 'finance', ('{"vertical":"finance","tier":1}')::json, 'global', TRUE, 2008);
WITH orgs AS (
    SELECT id, domain, industry
    FROM organizations
)
INSERT INTO organization_contacts (organization_id, contact_type, contact_value, is_primary)
SELECT
    o.id,
    CASE
        WHEN o.industry = 'engineering' THEN 'manager'
        WHEN o.industry = 'finance' THEN 'phone'
        WHEN o.industry = 'media' THEN 'slack'
        ELSE 'email'
    END,
    CASE
        WHEN o.industry = 'engineering' THEN concat('lead+', substring(o.domain FROM 1 FOR 8), '@operations.example.com')
        WHEN o.industry = 'finance' THEN concat('1-800-1', to_char(o.id, 'FM0000'))
        WHEN o.industry = 'media' THEN concat('slack-', to_char(o.id, 'FM000'))
        ELSE concat('contact-', substring(o.domain FROM 1 FOR 5), '@support.example.org')
    END,
    CASE
        WHEN o.industry = 'media' THEN TRUE
        ELSE FALSE
    END
FROM orgs o;
WITH candidate_orgs AS (
    SELECT id
    FROM organizations
    WHERE name IN ('Catalyst Research','Summit Engineering','Harbor Finance')
)
INSERT INTO projects (organization_id, title, status, priority, budget, threshold, metadata, phase)
SELECT
    o.id,
    CASE
        WHEN o.id % 3 = 0 THEN 'Global Risk Quantification Program'
        WHEN o.id % 3 = 1 THEN 'Longevity Monitoring Program'
        ELSE 'Hydroacoustic Signal Analysis'
    END,
    CASE
        WHEN o.id % 3 = 0 THEN 'in_progress'
        WHEN o.id % 3 = 1 THEN 'planning'
        ELSE 'draft'
    END,
    GREATEST(1, LEAST(5, (o.id % 5) + 1)),
    (o.id * 12345.67)::numeric(18,2),
    (o.id * 5432.10)::numeric(18,2),
    ('{"phase":["' || CASE WHEN o.id % 3 = 0 THEN 'alpha' WHEN o.id % 3 = 1 THEN 'beta' ELSE 'gamma' END || '"]}')::json,
    CASE
        WHEN o.id % 3 = 0 THEN 'execution'
        WHEN o.id % 3 = 1 THEN 'planning'
        ELSE 'initiation'
    END
FROM candidate_orgs o;
WITH active_projects AS (
    SELECT id FROM projects WHERE status IN ('planning','in_progress','draft')
)
INSERT INTO project_metrics (project_id, metric_type, metric_value, measurement_time)
SELECT
    ap.id,
    mt.metric_type,
    (mt.metric_bias + floor(random() * mt.metric_bias * 2 + 1))::numeric / 100,
    now() - ((mt.metric_bias * 3) || ' minutes')::interval
FROM active_projects ap
CROSS JOIN LATERAL (
    VALUES
        ('velocity', 60),
        ('quality', 85),
        ('risk', 25),
        ('cost', 40),
        ('engagement', 55)
) AS mt(metric_type, metric_bias);
INSERT INTO project_events (project_id, event_type, event_payload)
SELECT
    p.id,
    CASE
        WHEN p.priority <= 2 THEN 'priority_review'
        WHEN p.status = 'in_progress' THEN 'milestone_complete'
        ELSE 'baseline_review'
    END,
    concat('Auto-generated payload for ', p.project_code, ' at ', now()::text, ' with default level ', p.priority)
FROM projects p;
INSERT INTO export_requests (organization_id, project_id, requested_by, status, parameters)
SELECT
    o.id,
    (
        SELECT qp.id
        FROM projects qp
        WHERE qp.organization_id = o.id
        ORDER BY qp.id
        LIMIT 1
    ),
    'system@platform.example',
    CASE
        WHEN o.active THEN 'queued'
        ELSE 'processing'
    END,
    ('[{"format":"csv"},{"include_meta":' || CASE WHEN o.active THEN 'true' ELSE 'false' END || '}]')::json
FROM organizations o
WHERE o.active;
INSERT INTO audit_logs (project_event_id, actor, action, details, severity)
SELECT
    e.id,
    'system_auditor',
    'event_registered',
    format(
        '{"event_time":"%s","event_type":"%s","payload_summary":"%s"}',
        e.event_time,
        e.event_type,
        left(e.event_payload, 40)
    ),
    CASE
        WHEN e.score > 40 THEN 2
        ELSE 3
    END
FROM project_events e
WHERE e.processed = FALSE;
INSERT INTO project_users (project_id, user_login, role)
SELECT
    p.id,
    concat('lead_', to_char(p.id, 'FM000')),
    'owner'
FROM projects p
WHERE p.priority = 1;
INSERT INTO project_users (project_id, user_login, role)
SELECT
    p.id,
    concat('collab_', to_char(p.id, 'FM000')),
    'editor'
FROM projects p
WHERE p.priority > 1;
INSERT INTO project_user_preferences (project_user_id, preference_data, freshness_interval)
SELECT
    pu.id,
    ('{"alerts":["email","slack"],"timezone":"' || pu.timezone || '"}')::json,
    CASE
        WHEN pu.role = 'owner' THEN interval '3 days'
        ELSE interval '7 days'
    END
FROM project_users pu;
GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO app_writer;
GRANT SELECT ON organizations TO app_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON organization_contacts TO app_writer;
GRANT SELECT ON organization_contacts TO app_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_writer;
GRANT SELECT ON projects TO app_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_metrics TO app_writer;
GRANT SELECT ON project_metrics TO app_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_events TO app_writer;
GRANT SELECT ON project_events TO app_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON export_requests TO app_writer;
GRANT SELECT ON export_requests TO app_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_writer;
GRANT SELECT ON audit_logs TO app_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_users TO app_writer;
GRANT SELECT ON project_users TO app_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_user_preferences TO app_writer;
GRANT SELECT ON project_user_preferences TO app_reader;
GRANT ALL PRIVILEGES ON organizations TO app_admin;
GRANT ALL PRIVILEGES ON organization_contacts TO app_admin;
GRANT ALL PRIVILEGES ON projects TO app_admin;
GRANT ALL PRIVILEGES ON project_metrics TO app_admin;
GRANT ALL PRIVILEGES ON project_events TO app_admin;
GRANT ALL PRIVILEGES ON export_requests TO app_admin;
GRANT ALL PRIVILEGES ON audit_logs TO app_admin;
GRANT ALL PRIVILEGES ON project_users TO app_admin;
GRANT ALL PRIVILEGES ON project_user_preferences TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE org_id_seq, project_id_seq, project_code_seq, project_event_id_seq, project_event_key_seq, export_request_id_seq, export_request_key_seq, audit_log_id_seq, organization_contact_id_seq, project_metrics_id_seq, project_user_id_seq, project_user_token_seq, project_user_pref_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE org_id_seq, project_id_seq, project_code_seq, project_event_id_seq, project_event_key_seq, export_request_id_seq, export_request_key_seq, audit_log_id_seq, organization_contact_id_seq, project_metrics_id_seq, project_user_id_seq, project_user_token_seq, project_user_pref_id_seq TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON export_requests TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_events TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_users TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON organization_contacts TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_metrics TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_user_preferences TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON export_requests TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_events TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_users TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON organization_contacts TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_metrics TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_user_preferences TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON export_requests TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_events TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_admin