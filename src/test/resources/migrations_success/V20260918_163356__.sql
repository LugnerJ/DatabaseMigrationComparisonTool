DROP VIEW IF EXISTS public.project_summary;
DROP TABLE IF EXISTS public.audit_events;
DROP TABLE IF EXISTS public.task_comments;
DROP TABLE IF EXISTS public.invoices;
DROP TABLE IF EXISTS public.project_members;
DROP TABLE IF EXISTS public.tasks;
DROP TABLE IF EXISTS public.projects;
DROP TABLE IF EXISTS public.account_users;
DROP TABLE IF EXISTS public.organizations;

DROP ROLE IF EXISTS app_read_only;
DROP ROLE IF EXISTS app_editor;
DROP ROLE IF EXISTS app_service;
DROP ROLE IF EXISTS migration_owner;

CREATE ROLE migration_owner NOLOGIN;
CREATE ROLE app_read_only NOLOGIN;
CREATE ROLE app_editor NOLOGIN;
CREATE ROLE app_service NOLOGIN;

CREATE USER migration_admin
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    IN ROLE migration_owner;

CREATE USER reporting_user
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    IN ROLE app_read_only;

CREATE USER application_user
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    IN ROLE app_editor;

CREATE USER service_account
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    IN ROLE app_service;

CREATE TABLE public.organizations (
    organization_id bigint PRIMARY KEY,
    organization_code varchar(64) NOT NULL UNIQUE,
    organization_name varchar(200) NOT NULL,
    legal_name varchar(300),
    billing_email varchar(320),
    contact_phone varchar(40),
    timezone_name varchar(80) NOT NULL DEFAULT 'UTC',
    is_active boolean NOT NULL DEFAULT true,
    metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organizations_code_format
        CHECK (organization_code ~ '^[A-Z0-9_-]{3,64}$'),
    CONSTRAINT organizations_name_length
        CHECK (char_length(btrim(organization_name)) >= 2)
);

CREATE TABLE public.account_users (
    account_user_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL,
    external_reference varchar(150),
    email_address varchar(320) NOT NULL,
    display_name varchar(200) NOT NULL,
    user_status varchar(30) NOT NULL DEFAULT 'active',
    preferred_locale varchar(20) NOT NULL DEFAULT 'en-US',
    last_login_at timestamptz,
    profile_data jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT account_users_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id)
        ON DELETE CASCADE,
    CONSTRAINT account_users_email_unique
        UNIQUE (organization_id, email_address),
    CONSTRAINT account_users_status_valid
        CHECK (user_status IN ('active', 'inactive', 'suspended', 'invited')),
    CONSTRAINT account_users_email_format
        CHECK (position('@' IN email_address) > 1),
    CONSTRAINT account_users_display_name_length
        CHECK (char_length(btrim(display_name)) BETWEEN 2 AND 200)
);

CREATE TABLE public.projects (
    project_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL,
    project_key varchar(32) NOT NULL,
    project_name varchar(200) NOT NULL,
    project_description text,
    project_status varchar(30) NOT NULL DEFAULT 'planning',
    priority smallint NOT NULL DEFAULT 3,
    budget_amount numeric(18,2),
    budget_currency char(3) NOT NULL DEFAULT 'USD',
    planned_start_date date,
    planned_end_date date,
    actual_start_date date,
    actual_end_date date,
    settings jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_by bigint NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT projects_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id)
        ON DELETE CASCADE,
    CONSTRAINT projects_creator_fk
        FOREIGN KEY (created_by)
        REFERENCES public.account_users (account_user_id),
    CONSTRAINT projects_key_unique
        UNIQUE (organization_id, project_key),
    CONSTRAINT projects_status_valid
        CHECK (project_status IN ('planning', 'active', 'paused', 'completed', 'cancelled')),
    CONSTRAINT projects_priority_valid
        CHECK (priority BETWEEN 1 AND 5),
    CONSTRAINT projects_budget_valid
        CHECK (budget_amount IS NULL OR budget_amount >= 0),
    CONSTRAINT projects_dates_valid
        CHECK (planned_end_date IS NULL OR planned_start_date IS NULL OR planned_end_date >= planned_start_date),
    CONSTRAINT projects_actual_dates_valid
        CHECK (actual_end_date IS NULL OR actual_start_date IS NULL OR actual_end_date >= actual_start_date)
);

CREATE TABLE public.project_members (
    project_id bigint NOT NULL,
    account_user_id bigint NOT NULL,
    member_role varchar(40) NOT NULL DEFAULT 'contributor',
    allocation_percent numeric(5,2) NOT NULL DEFAULT 100.00,
    joined_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    left_at timestamptz,
    member_notes text,
    PRIMARY KEY (project_id, account_user_id),
    CONSTRAINT project_members_project_fk
        FOREIGN KEY (project_id)
        REFERENCES public.projects (project_id)
        ON DELETE CASCADE,
    CONSTRAINT project_members_user_fk
        FOREIGN KEY (account_user_id)
        REFERENCES public.account_users (account_user_id)
        ON DELETE CASCADE,
    CONSTRAINT project_members_role_valid
        CHECK (member_role IN ('owner', 'manager', 'contributor', 'observer')),
    CONSTRAINT project_members_allocation_valid
        CHECK (allocation_percent > 0 AND allocation_percent <= 100),
    CONSTRAINT project_members_dates_valid
        CHECK (left_at IS NULL OR left_at >= joined_at)
);

CREATE TABLE public.tasks (
    task_id bigint PRIMARY KEY,
    project_id bigint NOT NULL,
    parent_task_id bigint,
    assigned_to bigint,
    task_code varchar(40) NOT NULL,
    task_title varchar(300) NOT NULL,
    task_description text,
    task_status varchar(30) NOT NULL DEFAULT 'open',
    task_priority smallint NOT NULL DEFAULT 3,
    estimated_hours numeric(10,2),
    actual_hours numeric(10,2),
    due_at timestamptz,
    completed_at timestamptz,
    labels text[] NOT NULL DEFAULT ARRAY[]::text[],
    task_metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tasks_project_fk
        FOREIGN KEY (project_id)
        REFERENCES public.projects (project_id)
        ON DELETE CASCADE,
    CONSTRAINT tasks_parent_fk
        FOREIGN KEY (parent_task_id)
        REFERENCES public.tasks (task_id)
        ON DELETE SET NULL,
    CONSTRAINT tasks_assignee_fk
        FOREIGN KEY (assigned_to)
        REFERENCES public.account_users (account_user_id)
        ON DELETE SET NULL,
    CONSTRAINT tasks_code_unique
        UNIQUE (project_id, task_code),
    CONSTRAINT tasks_status_valid
        CHECK (task_status IN ('open', 'in_progress', 'blocked', 'review', 'completed', 'cancelled')),
    CONSTRAINT tasks_priority_valid
        CHECK (task_priority BETWEEN 1 AND 5),
    CONSTRAINT tasks_estimated_hours_valid
        CHECK (estimated_hours IS NULL OR estimated_hours >= 0),
    CONSTRAINT tasks_actual_hours_valid
        CHECK (actual_hours IS NULL OR actual_hours >= 0),
    CONSTRAINT tasks_completed_date_valid
        CHECK (completed_at IS NULL OR task_status = 'completed')
);

CREATE TABLE public.task_comments (
    task_comment_id bigint PRIMARY KEY,
    task_id bigint NOT NULL,
    author_user_id bigint NOT NULL,
    comment_body text NOT NULL,
    is_internal boolean NOT NULL DEFAULT false,
    edited_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT task_comments_task_fk
        FOREIGN KEY (task_id)
        REFERENCES public.tasks (task_id)
        ON DELETE CASCADE,
    CONSTRAINT task_comments_author_fk
        FOREIGN KEY (author_user_id)
        REFERENCES public.account_users (account_user_id),
    CONSTRAINT task_comments_body_valid
        CHECK (char_length(btrim(comment_body)) BETWEEN 1 AND 10000)
);

CREATE TABLE public.invoices (
    invoice_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL,
    project_id bigint,
    invoice_number varchar(80) NOT NULL,
    invoice_status varchar(30) NOT NULL DEFAULT 'draft',
    issue_date date NOT NULL DEFAULT CURRENT_DATE,
    due_date date,
    subtotal_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    paid_at timestamptz,
    invoice_data jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id)
        ON DELETE CASCADE,
    CONSTRAINT invoices_project_fk
        FOREIGN KEY (project_id)
        REFERENCES public.projects (project_id)
        ON DELETE SET NULL,
    CONSTRAINT invoices_number_unique
        UNIQUE (organization_id, invoice_number),
    CONSTRAINT invoices_status_valid
        CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void', 'overdue')),
    CONSTRAINT invoices_amounts_valid
        CHECK (subtotal_amount >= 0 AND tax_amount >= 0 AND total_amount >= 0),
    CONSTRAINT invoices_total_consistent
        CHECK (total_amount = subtotal_amount + tax_amount),
    CONSTRAINT invoices_dates_valid
        CHECK (due_date IS NULL OR due_date >= issue_date)
);

CREATE TABLE public.audit_events (
    audit_event_id bigint PRIMARY KEY,
    organization_id bigint,
    actor_user_id bigint,
    event_type varchar(100) NOT NULL,
    entity_type varchar(100) NOT NULL,
    entity_id bigint,
    request_id uuid,
    event_message text,
    event_payload jsonb NOT NULL DEFAULT '{}'::jsonb,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id)
        ON DELETE SET NULL,
    CONSTRAINT audit_events_actor_fk
        FOREIGN KEY (actor_user_id)
        REFERENCES public.account_users (account_user_id)
        ON DELETE SET NULL,
    CONSTRAINT audit_events_type_valid
        CHECK (char_length(btrim(event_type)) BETWEEN 1 AND 100),
    CONSTRAINT audit_events_entity_valid
        CHECK (char_length(btrim(entity_type)) BETWEEN 1 AND 100)
);

CREATE INDEX organizations_active_idx
    ON public.organizations (is_active, organization_name);

CREATE INDEX account_users_organization_status_idx
    ON public.account_users (organization_id, user_status, display_name);

CREATE INDEX projects_organization_status_idx
    ON public.projects (organization_id, project_status, priority);

CREATE INDEX project_members_user_idx
    ON public.project_members (account_user_id, project_id);

CREATE INDEX tasks_project_status_due_idx
    ON public.tasks (project_id, task_status, due_at);

CREATE INDEX tasks_assignee_status_idx
    ON public.tasks (assigned_to, task_status, due_at);

CREATE INDEX task_comments_task_created_idx
    ON public.task_comments (task_id, created_at);

CREATE INDEX invoices_organization_status_idx
    ON public.invoices (organization_id, invoice_status, due_date);

CREATE INDEX audit_events_organization_occurred_idx
    ON public.audit_events (organization_id, occurred_at DESC);

CREATE INDEX audit_events_entity_lookup_idx
    ON public.audit_events (entity_type, entity_id, occurred_at DESC);

CREATE VIEW public.project_summary AS
SELECT
    p.project_id,
    p.organization_id,
    o.organization_code,
    o.organization_name,
    p.project_key,
    p.project_name,
    p.project_status,
    p.priority,
    p.budget_amount,
    p.budget_currency,
    p.planned_start_date,
    p.planned_end_date,
    COUNT(DISTINCT pm.account_user_id) AS member_count,
    COUNT(DISTINCT t.task_id) AS task_count,
    COUNT(DISTINCT t.task_id) FILTER (
        WHERE t.task_status = 'completed'
    ) AS completed_task_count,
    COALESCE(SUM(t.estimated_hours), 0)::numeric(18,2) AS estimated_hours,
    COALESCE(SUM(t.actual_hours), 0)::numeric(18,2) AS actual_hours,
    MAX(t.updated_at) AS last_task_update,
    p.created_at,
    p.updated_at
FROM public.projects AS p
INNER JOIN public.organizations AS o
    ON o.organization_id = p.organization_id
LEFT JOIN public.project_members AS pm
    ON pm.project_id = p.project_id
LEFT JOIN public.tasks AS t
    ON t.project_id = p.project_id
GROUP BY
    p.project_id,
    p.organization_id,
    o.organization_code,
    o.organization_name,
    p.project_key,
    p.project_name,
    p.project_status,
    p.priority,
    p.budget_amount,
    p.budget_currency,
    p.planned_start_date,
    p.planned_end_date,
    p.created_at,
    p.updated_at;

REVOKE ALL ON TABLE public.organizations FROM PUBLIC;
REVOKE ALL ON TABLE public.account_users FROM PUBLIC;
REVOKE ALL ON TABLE public.projects FROM PUBLIC;
REVOKE ALL ON TABLE public.project_members FROM PUBLIC;
REVOKE ALL ON TABLE public.tasks FROM PUBLIC;
REVOKE ALL ON TABLE public.task_comments FROM PUBLIC;
REVOKE ALL ON TABLE public.invoices FROM PUBLIC;
REVOKE ALL ON TABLE public.audit_events FROM PUBLIC;
REVOKE ALL ON TABLE public.project_summary FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_read_only;
GRANT USAGE ON SCHEMA public TO app_editor;
GRANT USAGE ON SCHEMA public TO app_service;
GRANT USAGE ON SCHEMA public TO migration_owner;

GRANT SELECT ON TABLE public.organizations TO app_read_only;
GRANT SELECT ON TABLE public.account_users TO app_read_only;
GRANT SELECT ON TABLE public.projects TO app_read_only;
GRANT SELECT ON TABLE public.project_members TO app_read_only;
GRANT SELECT ON TABLE public.tasks TO app_read_only;
GRANT SELECT ON TABLE public.task_comments TO app_read_only;
GRANT SELECT ON TABLE public.invoices TO app_read_only;
GRANT SELECT ON TABLE public.audit_events TO app_read_only;
GRANT SELECT ON TABLE public.project_summary TO app_read_only;

GRANT SELECT, INSERT, UPDATE ON TABLE public.organizations TO app_editor;
GRANT SELECT, INSERT, UPDATE ON TABLE public.account_users TO app_editor;
GRANT SELECT, INSERT, UPDATE ON TABLE public.projects TO app_editor;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.project_members TO app_editor;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.tasks TO app_editor;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.task_comments TO app_editor;
GRANT SELECT, INSERT, UPDATE ON TABLE public.invoices TO app_editor;
GRANT SELECT ON TABLE public.audit_events TO app_editor;
GRANT SELECT ON TABLE public.project_summary TO app_editor;

GRANT SELECT ON TABLE public.organizations TO app_service;
GRANT SELECT ON TABLE public.account_users TO app_service;
GRANT SELECT, INSERT, UPDATE ON TABLE public.projects TO app_service;
GRANT SELECT, INSERT, UPDATE ON TABLE public.project_members TO app_service;
GRANT SELECT, INSERT, UPDATE ON TABLE public.tasks TO app_service;
GRANT SELECT, INSERT, UPDATE ON TABLE public.task_comments TO app_service;
GRANT SELECT, INSERT, UPDATE ON TABLE public.invoices TO app_service;
GRANT SELECT, INSERT ON TABLE public.audit_events TO app_service;
GRANT SELECT ON TABLE public.project_summary TO app_service;

GRANT ALL PRIVILEGES ON TABLE public.organizations TO migration_owner;
GRANT ALL PRIVILEGES ON TABLE public.account_users TO migration_owner;
GRANT ALL PRIVILEGES ON TABLE public.projects TO migration_owner;
GRANT ALL PRIVILEGES ON TABLE public.project_members TO migration_owner;
GRANT ALL PRIVILEGES ON TABLE public.tasks TO migration_owner;
GRANT ALL PRIVILEGES ON TABLE public.task_comments TO migration_owner;
GRANT ALL PRIVILEGES ON TABLE public.invoices TO migration_owner;
GRANT ALL PRIVILEGES ON TABLE public.audit_events TO migration_owner;
GRANT SELECT ON TABLE public.project_summary TO migration_owner;

GRANT SELECT ON TABLE public.project_summary TO reporting_user;
GRANT SELECT ON TABLE public.organizations TO reporting_user;
GRANT SELECT ON TABLE public.projects TO reporting_user;
GRANT SELECT ON TABLE public.tasks TO reporting_user;
GRANT SELECT ON TABLE public.invoices TO reporting_user;