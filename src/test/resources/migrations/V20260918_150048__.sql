DROP TABLE IF EXISTS public.audit_events;
DROP TABLE IF EXISTS public.invoice_lines;
DROP TABLE IF EXISTS public.invoices;
DROP TABLE IF EXISTS public.task_comments;
DROP TABLE IF EXISTS public.tasks;
DROP TABLE IF EXISTS public.project_memberships;
DROP TABLE IF EXISTS public.projects;
DROP TABLE IF EXISTS public.app_users;
DROP TABLE IF EXISTS public.organizations;

DROP ROLE IF EXISTS app_reporting;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_service;

CREATE USER app_service
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE USER app_reader
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE USER app_writer
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE USER app_reporting
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE TABLE public.organizations (
    organization_id BIGSERIAL PRIMARY KEY,
    organization_code VARCHAR(40) NOT NULL,
    legal_name VARCHAR(255) NOT NULL,
    display_name VARCHAR(150) NOT NULL,
    billing_email VARCHAR(255),
    industry_name VARCHAR(100),
    country_code CHAR(2) NOT NULL,
    timezone_name VARCHAR(60) NOT NULL DEFAULT 'UTC',
    active_flag BOOLEAN NOT NULL DEFAULT TRUE,
    metadata JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organizations_code_key UNIQUE (organization_code),
    CONSTRAINT organizations_legal_name_key UNIQUE (legal_name)
);

CREATE TABLE public.app_users (
    user_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    external_user_key VARCHAR(120) NOT NULL,
    username VARCHAR(120) NOT NULL,
    email_address VARCHAR(255) NOT NULL,
    given_name VARCHAR(100) NOT NULL,
    family_name VARCHAR(100) NOT NULL,
    job_title VARCHAR(150),
    locale_code VARCHAR(20) NOT NULL DEFAULT 'en-US',
    status_code VARCHAR(30) NOT NULL DEFAULT 'active',
    last_login_at TIMESTAMPTZ,
    preferences JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT app_users_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id),
    CONSTRAINT app_users_external_key
        UNIQUE (organization_id, external_user_key),
    CONSTRAINT app_users_username_key
        UNIQUE (organization_id, username),
    CONSTRAINT app_users_email_key
        UNIQUE (organization_id, email_address)
);

CREATE TABLE public.projects (
    project_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    project_key VARCHAR(40) NOT NULL,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    project_status VARCHAR(30) NOT NULL DEFAULT 'planned',
    priority_level SMALLINT NOT NULL DEFAULT 3,
    budget_amount NUMERIC(18, 2) NOT NULL DEFAULT 0,
    budget_currency CHAR(3) NOT NULL DEFAULT 'USD',
    start_date DATE,
    target_date DATE,
    completed_at TIMESTAMPTZ,
    archived_flag BOOLEAN NOT NULL DEFAULT FALSE,
    settings JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_by BIGINT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT projects_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id),
    CONSTRAINT projects_creator_fk
        FOREIGN KEY (created_by)
        REFERENCES public.app_users (user_id),
    CONSTRAINT projects_key_unique
        UNIQUE (organization_id, project_key),
    CONSTRAINT projects_name_unique
        UNIQUE (organization_id, project_name)
);

CREATE TABLE public.project_memberships (
    project_membership_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL,
    user_id BIGINT NOT NULL,
    membership_role VARCHAR(40) NOT NULL DEFAULT 'member',
    allocation_percent NUMERIC(5, 2) NOT NULL DEFAULT 100.00,
    joined_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    left_at TIMESTAMPTZ,
    member_notes TEXT,
    CONSTRAINT project_memberships_project_fk
        FOREIGN KEY (project_id)
        REFERENCES public.projects (project_id),
    CONSTRAINT project_memberships_user_fk
        FOREIGN KEY (user_id)
        REFERENCES public.app_users (user_id),
    CONSTRAINT project_memberships_unique
        UNIQUE (project_id, user_id)
);

CREATE TABLE public.tasks (
    task_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL,
    parent_task_id BIGINT,
    assigned_user_id BIGINT,
    task_key VARCHAR(40) NOT NULL,
    task_title VARCHAR(300) NOT NULL,
    task_description TEXT,
    task_status VARCHAR(30) NOT NULL DEFAULT 'open',
    priority_level SMALLINT NOT NULL DEFAULT 3,
    estimated_hours NUMERIC(8, 2),
    actual_hours NUMERIC(8, 2),
    due_date DATE,
    started_at TIMESTAMPTZ,
    completed_at TIMESTAMPTZ,
    labels JSONB NOT NULL DEFAULT '[]'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tasks_project_fk
        FOREIGN KEY (project_id)
        REFERENCES public.projects (project_id),
    CONSTRAINT tasks_parent_fk
        FOREIGN KEY (parent_task_id)
        REFERENCES public.tasks (task_id),
    CONSTRAINT tasks_assignee_fk
        FOREIGN KEY (assigned_user_id)
        REFERENCES public.app_users (user_id),
    CONSTRAINT tasks_project_key_unique
        UNIQUE (project_id, task_key)
);

CREATE TABLE public.task_comments (
    comment_id BIGSERIAL PRIMARY KEY,
    task_id BIGINT NOT NULL,
    author_user_id BIGINT NOT NULL,
    comment_body TEXT NOT NULL,
    internal_flag BOOLEAN NOT NULL DEFAULT FALSE,
    edited_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT task_comments_task_fk
        FOREIGN KEY (task_id)
        REFERENCES public.tasks (task_id),
    CONSTRAINT task_comments_author_fk
        FOREIGN KEY (author_user_id)
        REFERENCES public.app_users (user_id)
);

CREATE TABLE public.invoices (
    invoice_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    project_id BIGINT,
    invoice_number VARCHAR(60) NOT NULL,
    invoice_status VARCHAR(30) NOT NULL DEFAULT 'draft',
    issue_date DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date DATE,
    subtotal_amount NUMERIC(18, 2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(18, 2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(18, 2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(18, 2) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    notes TEXT,
    paid_at TIMESTAMPTZ,
    created_by BIGINT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id),
    CONSTRAINT invoices_project_fk
        FOREIGN KEY (project_id)
        REFERENCES public.projects (project_id),
    CONSTRAINT invoices_creator_fk
        FOREIGN KEY (created_by)
        REFERENCES public.app_users (user_id),
    CONSTRAINT invoices_number_unique
        UNIQUE (organization_id, invoice_number)
);

CREATE TABLE public.invoice_lines (
    invoice_line_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL,
    line_sequence INTEGER NOT NULL,
    description VARCHAR(500) NOT NULL,
    quantity NUMERIC(12, 4) NOT NULL DEFAULT 1,
    unit_price NUMERIC(18, 4) NOT NULL DEFAULT 0,
    tax_rate NUMERIC(7, 4) NOT NULL DEFAULT 0,
    line_total NUMERIC(18, 2) NOT NULL DEFAULT 0,
    service_period_start DATE,
    service_period_end DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_lines_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES public.invoices (invoice_id),
    CONSTRAINT invoice_lines_sequence_unique
        UNIQUE (invoice_id, line_sequence)
);

CREATE TABLE public.audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT,
    actor_user_id BIGINT,
    event_category VARCHAR(60) NOT NULL,
    event_action VARCHAR(100) NOT NULL,
    entity_type VARCHAR(100) NOT NULL,
    entity_id VARCHAR(100) NOT NULL,
    request_id UUID,
    source_ip_address TEXT,
    event_payload JSONB NOT NULL DEFAULT '{}'::jsonb,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id),
    CONSTRAINT audit_events_actor_fk
        FOREIGN KEY (actor_user_id)
        REFERENCES public.app_users (user_id)
);

CREATE INDEX organizations_active_idx
    ON public.organizations (active_flag, updated_at);

CREATE INDEX app_users_organization_status_idx
    ON public.app_users (organization_id, status_code, family_name, given_name);

CREATE INDEX projects_organization_status_idx
    ON public.projects (organization_id, project_status, archived_flag);

CREATE INDEX project_memberships_user_idx
    ON public.project_memberships (user_id, membership_role);

CREATE INDEX tasks_project_status_due_idx
    ON public.tasks (project_id, task_status, due_date);

CREATE INDEX tasks_assigned_user_status_idx
    ON public.tasks (assigned_user_id, task_status, due_date);

CREATE INDEX task_comments_task_created_idx
    ON public.task_comments (task_id, created_at);

CREATE INDEX invoices_organization_status_date_idx
    ON public.invoices (organization_id, invoice_status, issue_date);

CREATE INDEX invoice_lines_invoice_idx
    ON public.invoice_lines (invoice_id, line_sequence);

CREATE INDEX audit_events_organization_time_idx
    ON public.audit_events (organization_id, occurred_at DESC);

CREATE INDEX audit_events_entity_lookup_idx
    ON public.audit_events (entity_type, entity_id, occurred_at DESC);

REVOKE ALL ON TABLE public.organizations FROM PUBLIC;
REVOKE ALL ON TABLE public.app_users FROM PUBLIC;
REVOKE ALL ON TABLE public.projects FROM PUBLIC;
REVOKE ALL ON TABLE public.project_memberships FROM PUBLIC;
REVOKE ALL ON TABLE public.tasks FROM PUBLIC;
REVOKE ALL ON TABLE public.task_comments FROM PUBLIC;
REVOKE ALL ON TABLE public.invoices FROM PUBLIC;
REVOKE ALL ON TABLE public.invoice_lines FROM PUBLIC;
REVOKE ALL ON TABLE public.audit_events FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_service;
GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_reporting;

GRANT SELECT ON TABLE public.organizations TO app_reader;
GRANT SELECT ON TABLE public.app_users TO app_reader;
GRANT SELECT ON TABLE public.projects TO app_reader;
GRANT SELECT ON TABLE public.project_memberships TO app_reader;
GRANT SELECT ON TABLE public.tasks TO app_reader;
GRANT SELECT ON TABLE public.task_comments TO app_reader;
GRANT SELECT ON TABLE public.invoices TO app_reader;
GRANT SELECT ON TABLE public.invoice_lines TO app_reader;
GRANT SELECT ON TABLE public.audit_events TO app_reader;

GRANT SELECT, INSERT, UPDATE ON TABLE public.organizations TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE public.app_users TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE public.projects TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE public.project_memberships TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE public.tasks TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE public.task_comments TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE public.invoices TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE public.invoice_lines TO app_writer;
GRANT SELECT, INSERT ON TABLE public.audit_events TO app_writer;

GRANT SELECT ON TABLE public.organizations TO app_reporting;
GRANT SELECT ON TABLE public.app_users TO app_reporting;
GRANT SELECT ON TABLE public.projects TO app_reporting;
GRANT SELECT ON TABLE public.project_memberships TO app_reporting;
GRANT SELECT ON TABLE public.tasks TO app_reporting;
GRANT SELECT ON TABLE public.task_comments TO app_reporting;
GRANT SELECT ON TABLE public.invoices TO app_reporting;
GRANT SELECT ON TABLE public.invoice_lines TO app_reporting;
GRANT SELECT ON TABLE public.audit_events TO app_reporting;

GRANT SELECT, INSERT, UPDATE ON TABLE public.organizations TO app_service;
GRANT SELECT, INSERT, UPDATE ON TABLE public.app_users TO app_service;
GRANT SELECT, INSERT, UPDATE ON TABLE public.projects TO app_service;
GRANT SELECT, INSERT, UPDATE ON TABLE public.project_memberships TO app_service;
GRANT SELECT, INSERT, UPDATE ON TABLE public.tasks TO app_service;
GRANT SELECT, INSERT, UPDATE ON TABLE public.task_comments TO app_service;
GRANT SELECT, INSERT, UPDATE ON TABLE public.invoices TO app_service;
GRANT SELECT, INSERT, UPDATE ON TABLE public.invoice_lines TO app_service;
GRANT SELECT, INSERT ON TABLE public.audit_events TO app_service;

GRANT USAGE, SELECT ON SEQUENCE public.organizations_organization_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE public.app_users_user_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE public.projects_project_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE public.project_memberships_project_membership_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE public.tasks_task_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE public.task_comments_comment_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE public.invoices_invoice_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE public.invoice_lines_invoice_line_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE public.audit_events_audit_event_id_seq TO app_writer;

GRANT USAGE, SELECT ON SEQUENCE public.organizations_organization_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE public.app_users_user_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE public.projects_project_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE public.project_memberships_project_membership_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE public.tasks_task_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE public.task_comments_comment_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE public.invoices_invoice_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE public.invoice_lines_invoice_line_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE public.audit_events_audit_event_id_seq TO app_service;