CREATE ROLE data_engineer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE project_analyst WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE IF NOT EXISTS organizations
(
    id         bigserial PRIMARY KEY,
    name       text        NOT NULL,
    domain     text UNIQUE NOT NULL,
    created_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE IF NOT EXISTS projects
(
    id              bigserial PRIMARY KEY,
    organization_id bigint      NOT NULL REFERENCES organizations (id) ON DELETE CASCADE,
    name            text        NOT NULL,
    code            text UNIQUE NOT NULL,
    status          text        NOT NULL CHECK (status IN ('planning', 'active', 'paused', 'completed')),
    budget          numeric(18, 2),
    lead            json,
    created_at      timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE IF NOT EXISTS project_reports
(
    id           bigserial PRIMARY KEY,
    project_id   bigint      NOT NULL REFERENCES projects (id) ON DELETE CASCADE,
    report_date  date        NOT NULL,
    metrics      json        NOT NULL,
    observations text,
    created_by   text        NOT NULL,
    created_at   timestamptz NOT NULL DEFAULT now(),
    UNIQUE (project_id, report_date)
);
CREATE TABLE IF NOT EXISTS resource_allocations
(
    id                bigserial PRIMARY KEY,
    project_id        bigint         NOT NULL REFERENCES projects (id) ON DELETE CASCADE,
    allocation_period daterange      NOT NULL,
    resource_type     text           NOT NULL,
    quantity          integer        NOT NULL CHECK (quantity > 0),
    effective_cost    numeric(14, 2) NOT NULL
);
CREATE TABLE IF NOT EXISTS audit_events
(
    id              bigserial PRIMARY KEY,
    event_time      timestamptz NOT NULL DEFAULT now(),
    user_name       text        NOT NULL,
    organization_id bigint REFERENCES organizations (id),
    project_id      bigint REFERENCES projects (id),
    event_type      text        NOT NULL,
    payload         json
);
CREATE INDEX IF NOT EXISTS idx_projects_org_status ON projects (organization_id, status);
CREATE INDEX IF NOT EXISTS idx_project_reports_project_date ON project_reports (project_id, report_date DESC);
CREATE INDEX IF NOT EXISTS idx_resource_allocations_period ON resource_allocations (project_id, allocation_period);
GRANT SELECT, INSERT, UPDATE, DELETE ON organizations, projects, project_reports, resource_allocations, audit_events TO data_engineer;
GRANT SELECT ON organizations, projects, project_reports TO project_analyst;
GRANT USAGE, SELECT ON SEQUENCE organizations_id_seq, projects_id_seq, project_reports_id_seq, resource_allocations_id_seq, audit_events_id_seq TO data_engineer;
GRANT USAGE, SELECT ON SEQUENCE organizations_id_seq, projects_id_seq, project_reports_id_seq TO project_analyst;
GRANT data_engineer TO project_analyst