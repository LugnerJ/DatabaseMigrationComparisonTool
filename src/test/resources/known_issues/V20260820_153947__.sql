DROP VIEW IF EXISTS migration_complex.billing_summary;
DROP VIEW IF EXISTS migration_complex.project_summary;
DROP TABLE IF EXISTS migration_complex.project_tags;
DROP TABLE IF EXISTS migration_complex.tags;
DROP TABLE IF EXISTS migration_complex.invoice_lines;
DROP TABLE IF EXISTS migration_complex.invoices;
DROP TABLE IF EXISTS migration_complex.audit_events;
DROP TABLE IF EXISTS migration_complex.comments;
DROP TABLE IF EXISTS migration_complex.work_items;
DROP TABLE IF EXISTS migration_complex.project_members;
DROP TABLE IF EXISTS migration_complex.projects;
DROP TABLE IF EXISTS migration_complex.app_users;
DROP TABLE IF EXISTS migration_complex.organizations;

DROP ROLE IF EXISTS migration_reader;
DROP ROLE IF EXISTS migration_writer;
DROP ROLE IF EXISTS migration_auditor;

CREATE SCHEMA IF NOT EXISTS migration_complex;

CREATE ROLE migration_reader NOLOGIN;
CREATE ROLE migration_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_auditor LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE migration_complex.organizations
(
    organization_id bigint PRIMARY KEY,
    organization_code varchar(40) NOT NULL UNIQUE,
    organization_name varchar(200) NOT NULL,
    industry varchar(120),
    is_active boolean NOT NULL DEFAULT true,
    established_on date,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organizations_code_nonempty
        CHECK (length(trim(organization_code)) > 0),
    CONSTRAINT organizations_name_nonempty
        CHECK (length(trim(organization_name)) > 0)
);

CREATE TABLE migration_complex.app_users
(
    user_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL,
    external_reference varchar(160) NOT NULL UNIQUE,
    username varchar(120) NOT NULL UNIQUE,
    display_name varchar(200) NOT NULL,
    email_address varchar(320) NOT NULL UNIQUE,
    user_status varchar(30) NOT NULL DEFAULT 'active',
    last_login_at timestamptz,
    preferences text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT app_users_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES migration_complex.organizations (organization_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT app_users_status_check
        CHECK (user_status IN ('active', 'inactive', 'suspended', 'pending')),
    CONSTRAINT app_users_email_check
        CHECK (position('@' IN email_address) > 1)
);

CREATE TABLE migration_complex.projects
(
    project_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL,
    project_key varchar(40) NOT NULL,
    project_name varchar(200) NOT NULL,
    project_description text,
    lifecycle_status varchar(30) NOT NULL DEFAULT 'planning',
    priority smallint NOT NULL DEFAULT 3,
    budget numeric(18,2) NOT NULL DEFAULT 0.00,
    start_date date,
    target_date date,
    completed_date date,
    created_by bigint NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT projects_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES migration_complex.organizations (organization_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT projects_creator_fk
        FOREIGN KEY (created_by)
        REFERENCES migration_complex.app_users (user_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT projects_key_unique
        UNIQUE (organization_id, project_key),
    CONSTRAINT projects_status_check
        CHECK (lifecycle_status IN ('planning', 'active', 'paused', 'completed', 'archived')),
    CONSTRAINT projects_priority_check
        CHECK (priority BETWEEN 1 AND 5),
    CONSTRAINT projects_budget_check
        CHECK (budget >= 0),
    CONSTRAINT projects_date_order_check
        CHECK (target_date IS NULL OR start_date IS NULL OR target_date >= start_date),
    CONSTRAINT projects_completion_check
        CHECK (completed_date IS NULL OR lifecycle_status = 'completed')
);

CREATE TABLE migration_complex.project_members
(
    project_id bigint NOT NULL,
    user_id bigint NOT NULL,
    membership_role varchar(40) NOT NULL DEFAULT 'member',
    allocation_percent numeric(5,2) NOT NULL DEFAULT 100.00,
    joined_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    left_at timestamptz,
    PRIMARY KEY (project_id, user_id),
    CONSTRAINT project_members_project_fk
        FOREIGN KEY (project_id)
        REFERENCES migration_complex.projects (project_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT project_members_user_fk
        FOREIGN KEY (user_id)
        REFERENCES migration_complex.app_users (user_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT project_members_role_check
        CHECK (membership_role IN ('owner', 'manager', 'member', 'observer')),
    CONSTRAINT project_members_allocation_check
        CHECK (allocation_percent > 0 AND allocation_percent <= 100),
    CONSTRAINT project_members_leave_check
        CHECK (left_at IS NULL OR left_at >= joined_at)
);

CREATE TABLE migration_complex.work_items
(
    work_item_id bigint PRIMARY KEY,
    project_id bigint NOT NULL,
    assigned_user_id bigint,
    parent_work_item_id bigint,
    item_code varchar(50) NOT NULL,
    title varchar(300) NOT NULL,
    item_description text,
    item_type varchar(30) NOT NULL DEFAULT 'task',
    item_status varchar(30) NOT NULL DEFAULT 'open',
    severity varchar(20) NOT NULL DEFAULT 'normal',
    estimated_hours numeric(10,2),
    actual_hours numeric(10,2) NOT NULL DEFAULT 0.00,
    due_date date,
    resolved_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT work_items_project_fk
        FOREIGN KEY (project_id)
        REFERENCES migration_complex.projects (project_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT work_items_assignee_fk
        FOREIGN KEY (assigned_user_id)
        REFERENCES migration_complex.app_users (user_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT work_items_parent_fk
        FOREIGN KEY (parent_work_item_id)
        REFERENCES migration_complex.work_items (work_item_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT work_items_code_unique
        UNIQUE (project_id, item_code),
    CONSTRAINT work_items_type_check
        CHECK (item_type IN ('task', 'bug', 'feature', 'risk', 'milestone')),
    CONSTRAINT work_items_status_check
        CHECK (item_status IN ('open', 'in_progress', 'blocked', 'resolved', 'closed')),
    CONSTRAINT work_items_severity_check
        CHECK (severity IN ('low', 'normal', 'high', 'critical')),
    CONSTRAINT work_items_estimate_check
        CHECK (estimated_hours IS NULL OR estimated_hours >= 0),
    CONSTRAINT work_items_actual_check
        CHECK (actual_hours >= 0),
    CONSTRAINT work_items_resolution_check
        CHECK (resolved_at IS NULL OR item_status IN ('resolved', 'closed'))
);

CREATE TABLE migration_complex.comments
(
    comment_id bigint PRIMARY KEY,
    work_item_id bigint NOT NULL,
    author_user_id bigint NOT NULL,
    comment_body text NOT NULL,
    is_internal boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    edited_at timestamptz,
    CONSTRAINT comments_work_item_fk
        FOREIGN KEY (work_item_id)
        REFERENCES migration_complex.work_items (work_item_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT comments_author_fk
        FOREIGN KEY (author_user_id)
        REFERENCES migration_complex.app_users (user_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT comments_body_check
        CHECK (length(trim(comment_body)) > 0),
    CONSTRAINT comments_edit_check
        CHECK (edited_at IS NULL OR edited_at >= created_at)
);

CREATE TABLE migration_complex.audit_events
(
    audit_event_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL,
    actor_user_id bigint,
    event_category varchar(60) NOT NULL,
    event_action varchar(80) NOT NULL,
    entity_type varchar(80) NOT NULL,
    entity_id bigint,
    event_summary text NOT NULL,
    client_address varchar(80),
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES migration_complex.organizations (organization_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT audit_events_actor_fk
        FOREIGN KEY (actor_user_id)
        REFERENCES migration_complex.app_users (user_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT audit_events_summary_check
        CHECK (length(trim(event_summary)) > 0)
);

CREATE TABLE migration_complex.invoices
(
    invoice_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL,
    invoice_number varchar(60) NOT NULL,
    invoice_status varchar(30) NOT NULL DEFAULT 'draft',
    issue_date date NOT NULL DEFAULT CURRENT_DATE,
    due_date date,
    currency_code varchar(3) NOT NULL DEFAULT 'USD',
    subtotal numeric(18,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    paid_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES migration_complex.organizations (organization_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT invoices_number_unique
        UNIQUE (organization_id, invoice_number),
    CONSTRAINT invoices_status_check
        CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void')),
    CONSTRAINT invoices_currency_check
        CHECK (currency_code = upper(currency_code) AND length(currency_code) = 3),
    CONSTRAINT invoices_due_date_check
        CHECK (due_date IS NULL OR due_date >= issue_date),
    CONSTRAINT invoices_amounts_check
        CHECK (subtotal >= 0 AND tax_amount >= 0 AND total_amount >= 0 AND paid_amount >= 0),
    CONSTRAINT invoices_total_check
        CHECK (total_amount = subtotal + tax_amount),
    CONSTRAINT invoices_paid_limit_check
        CHECK (paid_amount <= total_amount)
);

CREATE TABLE migration_complex.invoice_lines
(
    invoice_line_id bigint PRIMARY KEY,
    invoice_id bigint NOT NULL,
    project_id bigint,
    line_number integer NOT NULL,
    description varchar(500) NOT NULL,
    quantity numeric(12,3) NOT NULL DEFAULT 1.000,
    unit_price numeric(18,2) NOT NULL DEFAULT 0.00,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    line_total numeric(18,2) NOT NULL DEFAULT 0.00,
    CONSTRAINT invoice_lines_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES migration_complex.invoices (invoice_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT invoice_lines_project_fk
        FOREIGN KEY (project_id)
        REFERENCES migration_complex.projects (project_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT invoice_lines_number_unique
        UNIQUE (invoice_id, line_number),
    CONSTRAINT invoice_lines_number_check
        CHECK (line_number > 0),
    CONSTRAINT invoice_lines_quantity_check
        CHECK (quantity > 0),
    CONSTRAINT invoice_lines_price_check
        CHECK (unit_price >= 0 AND discount_amount >= 0),
    CONSTRAINT invoice_lines_total_check
        CHECK (line_total = round(quantity * unit_price - discount_amount, 2)),
    CONSTRAINT invoice_lines_description_check
        CHECK (length(trim(description)) > 0)
);

CREATE TABLE migration_complex.tags
(
    tag_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL,
    tag_name varchar(80) NOT NULL,
    tag_color varchar(20),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tags_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES migration_complex.organizations (organization_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT tags_name_unique
        UNIQUE (organization_id, tag_name),
    CONSTRAINT tags_name_check
        CHECK (length(trim(tag_name)) > 0)
);

CREATE TABLE migration_complex.project_tags
(
    project_id bigint NOT NULL,
    tag_id bigint NOT NULL,
    applied_by bigint NOT NULL,
    applied_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, tag_id),
    CONSTRAINT project_tags_project_fk
        FOREIGN KEY (project_id)
        REFERENCES migration_complex.projects (project_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT project_tags_tag_fk
        FOREIGN KEY (tag_id)
        REFERENCES migration_complex.tags (tag_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT project_tags_user_fk
        FOREIGN KEY (applied_by)
        REFERENCES migration_complex.app_users (user_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT
);

CREATE INDEX projects_status_priority_idx
    ON migration_complex.projects (lifecycle_status, priority, target_date);

CREATE INDEX project_members_user_idx
    ON migration_complex.project_members (user_id, membership_role);

CREATE INDEX work_items_project_status_idx
    ON migration_complex.work_items (project_id, item_status, severity);

CREATE INDEX work_items_assignee_due_idx
    ON migration_complex.work_items (assigned_user_id, due_date);

CREATE INDEX comments_work_item_created_idx
    ON migration_complex.comments (work_item_id, created_at);

CREATE INDEX audit_events_organization_time_idx
    ON migration_complex.audit_events (organization_id, occurred_at DESC);

CREATE INDEX invoices_status_due_idx
    ON migration_complex.invoices (invoice_status, due_date);

CREATE INDEX invoice_lines_project_idx
    ON migration_complex.invoice_lines (project_id);

CREATE VIEW migration_complex.project_summary AS
SELECT
    p.project_id,
    p.organization_id,
    o.organization_name,
    p.project_key,
    p.project_name,
    p.lifecycle_status,
    p.priority,
    p.budget,
    count(DISTINCT wi.work_item_id) AS total_work_items,
    count(DISTINCT wi.work_item_id)
        FILTER (WHERE wi.item_status IN ('resolved', 'closed'))
        AS completed_work_items,
    count(DISTINCT pm.user_id) AS member_count,
    COALESCE(sum(wi.estimated_hours), 0)::numeric(18,2) AS estimated_hours,
    COALESCE(sum(wi.actual_hours), 0)::numeric(18,2) AS actual_hours,
    CASE
        WHEN count(wi.work_item_id) = 0 THEN 0::numeric
        ELSE round(
            100.0
            * count(wi.work_item_id)
                FILTER (WHERE wi.item_status IN ('resolved', 'closed'))
            / count(wi.work_item_id),
            2
        )
    END AS completion_percent,
    CASE
        WHEN p.lifecycle_status = 'completed' THEN 'complete'
        WHEN p.target_date IS NULL THEN 'unscheduled'
        WHEN p.target_date < CURRENT_DATE THEN 'overdue'
        WHEN p.target_date <= CURRENT_DATE + 14 THEN 'due_soon'
        ELSE 'on_track'
    END AS delivery_outlook
FROM migration_complex.projects AS p
JOIN migration_complex.organizations AS o
    ON o.organization_id = p.organization_id
LEFT JOIN migration_complex.work_items AS wi
    ON wi.project_id = p.project_id
LEFT JOIN migration_complex.project_members AS pm
    ON pm.project_id = p.project_id
GROUP BY
    p.project_id,
    p.organization_id,
    o.organization_name,
    p.project_key,
    p.project_name,
    p.lifecycle_status,
    p.priority,
    p.budget,
    p.target_date;

CREATE VIEW migration_complex.billing_summary AS
SELECT
    o.organization_id,
    o.organization_code,
    o.organization_name,
    count(i.invoice_id) AS invoice_count,
    count(i.invoice_id)
        FILTER (WHERE i.invoice_status = 'paid')
        AS paid_invoice_count,
    COALESCE(sum(i.total_amount), 0)::numeric(18,2) AS invoiced_total,
    COALESCE(sum(i.paid_amount), 0)::numeric(18,2) AS collected_total,
    COALESCE(sum(i.total_amount - i.paid_amount), 0)::numeric(18,2)
        AS outstanding_total,
    CASE
        WHEN COALESCE(sum(i.total_amount), 0) = 0 THEN 0::numeric
        ELSE round(
            100.0 * COALESCE(sum(i.paid_amount), 0)
            / NULLIF(sum(i.total_amount), 0),
            2
        )
    END AS collection_percent,
    max(i.due_date)
        FILTER (WHERE i.invoice_status IN ('issued', 'partially_paid'))
        AS latest_open_due_date
FROM migration_complex.organizations AS o
LEFT JOIN migration_complex.invoices AS i
    ON i.organization_id = o.organization_id
GROUP BY
    o.organization_id,
    o.organization_code,
    o.organization_name;

REVOKE ALL ON SCHEMA migration_complex FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA migration_complex FROM PUBLIC;

GRANT USAGE ON SCHEMA migration_complex TO migration_reader;
GRANT USAGE ON SCHEMA migration_complex TO migration_writer;
GRANT USAGE ON SCHEMA migration_complex TO migration_auditor;

GRANT SELECT ON ALL TABLES IN SCHEMA migration_complex TO migration_reader;
GRANT SELECT ON ALL TABLES IN SCHEMA migration_complex TO migration_auditor;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON migration_complex.organizations
    TO migration_writer;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON migration_complex.app_users
    TO migration_writer;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON migration_complex.projects
    TO migration_writer;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON migration_complex.project_members
    TO migration_writer;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON migration_complex.work_items
    TO migration_writer;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON migration_complex.comments
    TO migration_writer;

GRANT SELECT, INSERT
    ON migration_complex.audit_events
    TO migration_writer;

GRANT SELECT, INSERT, UPDATE
    ON migration_complex.invoices
    TO migration_writer;

GRANT SELECT, INSERT, UPDATE
    ON migration_complex.invoice_lines
    TO migration_writer;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON migration_complex.tags
    TO migration_writer;

GRANT SELECT, INSERT, DELETE
    ON migration_complex.project_tags
    TO migration_writer;

GRANT SELECT
    ON migration_complex.project_summary
    TO migration_reader;

GRANT SELECT
    ON migration_complex.billing_summary
    TO migration_reader;

GRANT SELECT
    ON migration_complex.project_summary
    TO migration_auditor;

GRANT SELECT
    ON migration_complex.billing_summary
    TO migration_auditor;

GRANT migration_reader TO migration_auditor;
GRANT migration_reader TO migration_writer;

REVOKE INSERT, UPDATE, DELETE
    ON migration_complex.audit_events
    FROM migration_auditor;

REVOKE INSERT, UPDATE, DELETE
    ON migration_complex.project_summary
    FROM migration_writer;

REVOKE INSERT, UPDATE, DELETE
    ON migration_complex.billing_summary
    FROM migration_writer;