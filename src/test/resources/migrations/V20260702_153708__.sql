DROP SCHEMA IF EXISTS app_core CASCADE;
DROP ROLE IF EXISTS app_reader_user;
DROP ROLE IF EXISTS app_writer_user;
DROP ROLE IF EXISTS app_admin_user;

CREATE ROLE app_admin_user
LOGIN
PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE app_writer_user
LOGIN
PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE app_reader_user
LOGIN
PASSWORD 'iAmAHighlySecure!Password!1';

CREATE SCHEMA app_core;

CREATE TABLE app_core.tenant (
    tenant_id BIGSERIAL PRIMARY KEY,
    tenant_code VARCHAR(50) NOT NULL UNIQUE,
    display_name VARCHAR(200) NOT NULL,
    billing_email VARCHAR(320) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'active',
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE app_core.app_user (
    user_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenant(tenant_id) ON DELETE CASCADE,
    username VARCHAR(80) NOT NULL,
    email VARCHAR(320) NOT NULL,
    password_hash TEXT NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    is_service_account BOOLEAN NOT NULL DEFAULT FALSE,
    last_login_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, username),
    UNIQUE (tenant_id, email)
);

CREATE TABLE app_core.project (
    project_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenant(tenant_id) ON DELETE CASCADE,
    project_key VARCHAR(30) NOT NULL,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    lifecycle_state VARCHAR(30) NOT NULL DEFAULT 'planning',
    budget_cents BIGINT NOT NULL DEFAULT 0,
    starts_on DATE,
    ends_on DATE,
    created_by_user_id BIGINT NOT NULL REFERENCES app_core.app_user(user_id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, project_key)
);

CREATE TABLE app_core.project_membership (
    membership_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES app_core.project(project_id) ON DELETE CASCADE,
    user_id BIGINT NOT NULL REFERENCES app_core.app_user(user_id) ON DELETE CASCADE,
    role_name VARCHAR(40) NOT NULL,
    allocation_percent NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    joined_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (project_id, user_id)
);

CREATE TABLE app_core.task (
    task_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES app_core.project(project_id) ON DELETE CASCADE,
    parent_task_id BIGINT REFERENCES app_core.task(task_id) ON DELETE CASCADE,
    assignee_user_id BIGINT REFERENCES app_core.app_user(user_id),
    reporter_user_id BIGINT NOT NULL REFERENCES app_core.app_user(user_id),
    external_ref VARCHAR(100),
    title VARCHAR(300) NOT NULL,
    details TEXT,
    priority SMALLINT NOT NULL DEFAULT 3,
    status VARCHAR(30) NOT NULL DEFAULT 'open',
    estimated_minutes INTEGER NOT NULL DEFAULT 0,
    logged_minutes INTEGER NOT NULL DEFAULT 0,
    due_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (project_id, external_ref)
);

CREATE TABLE app_core.task_comment (
    comment_id BIGSERIAL PRIMARY KEY,
    task_id BIGINT NOT NULL REFERENCES app_core.task(task_id) ON DELETE CASCADE,
    author_user_id BIGINT NOT NULL REFERENCES app_core.app_user(user_id),
    body TEXT NOT NULL,
    is_internal BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE app_core.file_attachment (
    attachment_id BIGSERIAL PRIMARY KEY,
    task_id BIGINT NOT NULL REFERENCES app_core.task(task_id) ON DELETE CASCADE,
    uploaded_by_user_id BIGINT NOT NULL REFERENCES app_core.app_user(user_id),
    file_name VARCHAR(255) NOT NULL,
    media_type VARCHAR(120) NOT NULL,
    byte_size BIGINT NOT NULL,
    storage_path TEXT NOT NULL,
    checksum_sha256 CHAR(64) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE app_core.tag (
    tag_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenant(tenant_id) ON DELETE CASCADE,
    tag_key VARCHAR(50) NOT NULL,
    tag_name VARCHAR(120) NOT NULL,
    color_hex CHAR(7) NOT NULL,
    UNIQUE (tenant_id, tag_key)
);

CREATE TABLE app_core.task_tag (
    task_id BIGINT NOT NULL REFERENCES app_core.task(task_id) ON DELETE CASCADE,
    tag_id BIGINT NOT NULL REFERENCES app_core.tag(tag_id) ON DELETE CASCADE,
    applied_by_user_id BIGINT NOT NULL REFERENCES app_core.app_user(user_id),
    applied_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    PRIMARY KEY (task_id, tag_id)
);

CREATE TABLE app_core.invoice (
    invoice_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenant(tenant_id) ON DELETE CASCADE,
    project_id BIGINT NOT NULL REFERENCES app_core.project(project_id) ON DELETE CASCADE,
    invoice_number VARCHAR(40) NOT NULL,
    issue_date DATE NOT NULL,
    due_date DATE NOT NULL,
    subtotal_cents BIGINT NOT NULL DEFAULT 0,
    tax_cents BIGINT NOT NULL DEFAULT 0,
    discount_cents BIGINT NOT NULL DEFAULT 0,
    total_cents BIGINT NOT NULL DEFAULT 0,
    payment_status VARCHAR(30) NOT NULL DEFAULT 'pending',
    UNIQUE (tenant_id, invoice_number)
);

CREATE TABLE app_core.payment (
    payment_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL REFERENCES app_core.invoice(invoice_id) ON DELETE CASCADE,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenant(tenant_id) ON DELETE CASCADE,
    amount_cents BIGINT NOT NULL,
    paid_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    payment_method VARCHAR(40) NOT NULL,
    processor_reference VARCHAR(120),
    notes TEXT
);

CREATE TABLE app_core.audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenant(tenant_id) ON DELETE CASCADE,
    actor_user_id BIGINT REFERENCES app_core.app_user(user_id),
    entity_name VARCHAR(100) NOT NULL,
    entity_pk VARCHAR(120) NOT NULL,
    action_name VARCHAR(80) NOT NULL,
    change_summary TEXT NOT NULL,
    metadata_text TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_app_user_tenant_active
ON app_core.app_user (tenant_id, is_active);

CREATE INDEX idx_project_tenant_state
ON app_core.project (tenant_id, lifecycle_state);

CREATE INDEX idx_task_project_status_priority
ON app_core.task (project_id, status, priority);

CREATE INDEX idx_task_assignee_due
ON app_core.task (assignee_user_id, due_at);

CREATE INDEX idx_comment_task_created
ON app_core.task_comment (task_id, created_at);

CREATE INDEX idx_invoice_tenant_status_due
ON app_core.invoice (tenant_id, payment_status, due_date);

CREATE INDEX idx_payment_invoice_paid
ON app_core.payment (invoice_id, paid_at);

CREATE INDEX idx_audit_tenant_entity_action
ON app_core.audit_log (tenant_id, entity_name, action_name);

INSERT INTO app_core.tenant (
    tenant_code,
    display_name,
    billing_email,
    status
) VALUES
(
    'ACME',
    'Acme Industrial Holdings',
    'billing@acme.example',
    'active'
),
(
    'NOVA',
    'Nova Research Collective',
    'accounts@nova.example',
    'active'
);

INSERT INTO app_core.app_user (
    tenant_id,
    username,
    email,
    password_hash,
    is_active,
    is_service_account
)
SELECT
    t.tenant_id,
    u.username,
    u.email,
    'hash_' || LOWER(u.username) || '_v1',
    TRUE,
    FALSE
FROM app_core.tenant t
JOIN (
    VALUES
        ('ACME', 'alice.admin', 'alice.admin@acme.example'),
        ('ACME', 'warren.writer', 'warren.writer@acme.example'),
        ('ACME', 'rachel.reader', 'rachel.reader@acme.example'),
        ('NOVA', 'nina.admin', 'nina.admin@nova.example'),
        ('NOVA', 'will.writer', 'will.writer@nova.example'),
        ('NOVA', 'ryan.reader', 'ryan.reader@nova.example')
) AS u(tenant_code, username, email)
ON t.tenant_code = u.tenant_code;

INSERT INTO app_core.project (
    tenant_id,
    project_key,
    name,
    description,
    lifecycle_state,
    budget_cents,
    starts_on,
    ends_on,
    created_by_user_id
)
SELECT
    t.tenant_id,
    p.project_key,
    p.name,
    p.description,
    p.lifecycle_state,
    p.budget_cents,
    p.starts_on,
    p.ends_on,
    cu.user_id
FROM app_core.tenant t
JOIN (
    VALUES
        ('ACME', 'ENG-PLT', 'Platform Revamp', 'Core platform refresh and reliability hardening', 'active', 25000000, DATE '2026-01-01', DATE '2026-10-01', 'alice.admin'),
        ('ACME', 'FIN-AUT', 'Finance Automation', 'Automated invoicing and ledger reconciliation rollout', 'planning', 12000000, DATE '2026-03-01', DATE '2026-12-15', 'alice.admin'),
        ('NOVA', 'LAB-OPS', 'Lab Operations', 'Modernization of laboratory workflow and traceability', 'active', 18000000, DATE '2026-02-15', DATE '2026-11-30', 'nina.admin')
) AS p(tenant_code, project_key, name, description, lifecycle_state, budget_cents, starts_on, ends_on, creator_username)
ON t.tenant_code = p.tenant_code
JOIN app_core.app_user cu
ON cu.tenant_id = t.tenant_id
AND cu.username = p.creator_username;

INSERT INTO app_core.project_membership (
    project_id,
    user_id,
    role_name,
    allocation_percent
)
SELECT
    pr.project_id,
    au.user_id,
    m.role_name,
    m.allocation_percent
FROM (
    VALUES
        ('ENG-PLT', 'alice.admin', 'owner', 100.00),
        ('ENG-PLT', 'warren.writer', 'contributor', 80.00),
        ('FIN-AUT', 'alice.admin', 'owner', 60.00),
        ('FIN-AUT', 'rachel.reader', 'observer', 20.00),
        ('LAB-OPS', 'nina.admin', 'owner', 100.00),
        ('LAB-OPS', 'will.writer', 'contributor', 75.00)
) AS m(project_key, username, role_name, allocation_percent)
JOIN app_core.project pr
ON pr.project_key = m.project_key
JOIN app_core.app_user au
ON au.username = m.username
AND au.tenant_id = pr.tenant_id;

INSERT INTO app_core.task (
    project_id,
    parent_task_id,
    assignee_user_id,
    reporter_user_id,
    external_ref,
    title,
    details,
    priority,
    status,
    estimated_minutes,
    logged_minutes,
    due_at
)
SELECT
    pr.project_id,
    NULL,
    assignee.user_id,
    reporter.user_id,
    tk.external_ref,
    tk.title,
    tk.details,
    tk.priority,
    tk.status,
    tk.estimated_minutes,
    tk.logged_minutes,
    tk.due_at
FROM (
    VALUES
        ('ENG-PLT', 'PLT-1001', 'Design API rate-limiting policy', 'Draft, review, and approval workflow with fallback strategy', 2, 'open', 480, 120, TIMESTAMPTZ '2026-04-12 17:00:00+00', 'warren.writer', 'alice.admin'),
        ('ENG-PLT', 'PLT-1002', 'Refactor authentication middleware', 'Replace legacy token parser and add strict expiration handling', 1, 'in_progress', 960, 300, TIMESTAMPTZ '2026-04-25 17:00:00+00', 'warren.writer', 'alice.admin'),
        ('FIN-AUT', 'FIN-2001', 'Map supplier invoice lifecycle', 'Capture state transitions and exception conditions for edge cases', 3, 'open', 360, 60, TIMESTAMPTZ '2026-05-05 17:00:00+00', 'rachel.reader', 'alice.admin'),
        ('LAB-OPS', 'LAB-3001', 'Implement batch traceability matrix', 'Cross-reference sample batches, runs, and retention windows', 2, 'open', 720, 180, TIMESTAMPTZ '2026-04-30 17:00:00+00', 'will.writer', 'nina.admin')
) AS tk(project_key, external_ref, title, details, priority, status, estimated_minutes, logged_minutes, due_at, assignee_username, reporter_username)
JOIN app_core.project pr
ON pr.project_key = tk.project_key
JOIN app_core.app_user assignee
ON assignee.tenant_id = pr.tenant_id
AND assignee.username = tk.assignee_username
JOIN app_core.app_user reporter
ON reporter.tenant_id = pr.tenant_id
AND reporter.username = tk.reporter_username;

INSERT INTO app_core.tag (
    tenant_id,
    tag_key,
    tag_name,
    color_hex
)
SELECT
    t.tenant_id,
    x.tag_key,
    x.tag_name,
    x.color_hex
FROM app_core.tenant t
JOIN (
    VALUES
        ('ACME', 'risk-high', 'High Risk', '#D32F2F'),
        ('ACME', 'area-platform', 'Platform', '#1976D2'),
        ('NOVA', 'area-lab', 'Laboratory', '#388E3C')
) AS x(tenant_code, tag_key, tag_name, color_hex)
ON t.tenant_code = x.tenant_code;

INSERT INTO app_core.task_tag (
    task_id,
    tag_id,
    applied_by_user_id
)
SELECT
    ta.task_id,
    tg.tag_id,
    applier.user_id
FROM (
    VALUES
        ('PLT-1001', 'risk-high', 'alice.admin'),
        ('PLT-1001', 'area-platform', 'alice.admin'),
        ('LAB-3001', 'area-lab', 'nina.admin')
) AS y(external_ref, tag_key, applier_username)
JOIN app_core.task ta
ON ta.external_ref = y.external_ref
JOIN app_core.project pr
ON pr.project_id = ta.project_id
JOIN app_core.tag tg
ON tg.tenant_id = pr.tenant_id
AND tg.tag_key = y.tag_key
JOIN app_core.app_user applier
ON applier.tenant_id = pr.tenant_id
AND applier.username = y.applier_username;

INSERT INTO app_core.invoice (
    tenant_id,
    project_id,
    invoice_number,
    issue_date,
    due_date,
    subtotal_cents,
    tax_cents,
    discount_cents,
    total_cents,
    payment_status
)
SELECT
    pr.tenant_id,
    pr.project_id,
    inv.invoice_number,
    inv.issue_date,
    inv.due_date,
    inv.subtotal_cents,
    inv.tax_cents,
    inv.discount_cents,
    GREATEST(inv.subtotal_cents + inv.tax_cents - inv.discount_cents, 0),
    inv.payment_status
FROM (
    VALUES
        ('ENG-PLT', 'ACME-2026-0001', DATE '2026-04-01', DATE '2026-04-30', 3500000, 280000, 150000, 'pending'),
        ('LAB-OPS', 'NOVA-2026-0001', DATE '2026-04-03', DATE '2026-05-03', 2200000, 176000, 0, 'pending')
) AS inv(project_key, invoice_number, issue_date, due_date, subtotal_cents, tax_cents, discount_cents, payment_status)
JOIN app_core.project pr
ON pr.project_key = inv.project_key;

INSERT INTO app_core.payment (
    invoice_id,
    tenant_id,
    amount_cents,
    paid_at,
    payment_method,
    processor_reference,
    notes
)
SELECT
    i.invoice_id,
    i.tenant_id,
    CASE
        WHEN i.invoice_number LIKE 'ACME-%'
            THEN 1200000
        ELSE 600000
    END,
    NOW() - INTERVAL '2 days',
    CASE
        WHEN i.invoice_number LIKE '%0001'
            THEN 'bank_transfer'
        ELSE 'card'
    END,
    'ref_' || LOWER(REPLACE(i.invoice_number, '-', '_')) || '_' || TO_CHAR(NOW(), 'YYYYMMDDHH24MISS'),
    'Initial payment captured with method decision derived from invoice identity and operational settlement rules'
FROM app_core.invoice i;

INSERT INTO app_core.audit_log (
    tenant_id,
    actor_user_id,
    entity_name,
    entity_pk,
    action_name,
    change_summary,
    metadata_text
)
SELECT
    pr.tenant_id,
    au.user_id,
    'task',
    t.task_id::TEXT,
    'create',
    'Task creation event: title="' || t.title || '"; status="' || t.status || '"; priority=' || t.priority::TEXT || '; estimate=' || t.estimated_minutes::TEXT || ' minutes; due=' || COALESCE(TO_CHAR(t.due_at, 'YYYY-MM-DD"T"HH24:MI:SSOF'), 'none'),
    'actor=' || au.username || ';project=' || pr.project_key || ';classification=' ||
    CASE
        WHEN t.priority <= 1 AND t.estimated_minutes >= 600 THEN 'critical_and_large'
        WHEN t.priority <= 2 AND t.estimated_minutes >= 300 THEN 'high_or_medium_large'
        WHEN t.priority >= 4 THEN 'low_priority'
        ELSE 'normal'
    END ||
    ';workload_bucket=' ||
    CASE
        WHEN t.logged_minutes = 0 THEN 'not_started'
        WHEN t.logged_minutes < t.estimated_minutes / 2 THEN 'early_progress'
        WHEN t.logged_minutes < t.estimated_minutes THEN 'mid_progress'
        ELSE 'near_or_over_estimate'
    END
FROM app_core.task t
JOIN app_core.project pr
ON pr.project_id = t.project_id
JOIN app_core.app_user au
ON au.user_id = t.reporter_user_id;

REVOKE ALL ON SCHEMA app_core FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA app_core FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA app_core FROM PUBLIC;

GRANT USAGE ON SCHEMA app_core TO app_reader_user;
GRANT USAGE ON SCHEMA app_core TO app_writer_user;
GRANT USAGE ON SCHEMA app_core TO app_admin_user;
GRANT CREATE ON SCHEMA app_core TO app_admin_user;

GRANT SELECT ON ALL TABLES IN SCHEMA app_core TO app_reader_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON app_core.tenant TO app_writer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_core.app_user TO app_writer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_core.project TO app_writer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_core.project_membership TO app_writer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_core.task TO app_writer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_core.task_comment TO app_writer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_core.file_attachment TO app_writer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_core.tag TO app_writer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_core.task_tag TO app_writer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_core.invoice TO app_writer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_core.payment TO app_writer_user;
GRANT SELECT, INSERT ON app_core.audit_log TO app_writer_user;
REVOKE DELETE ON app_core.audit_log FROM app_writer_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app_core TO app_admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app_core TO app_reader_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app_core TO app_writer_user;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA app_core TO app_admin_user;