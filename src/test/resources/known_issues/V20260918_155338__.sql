DROP USER IF EXISTS migration_service;
DROP USER IF EXISTS reporting_service;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_owner;
DROP TABLE IF EXISTS public.payment_transactions RESTRICT;
DROP TABLE IF EXISTS public.invoices RESTRICT;
DROP TABLE IF EXISTS public.task_comments RESTRICT;
DROP TABLE IF EXISTS public.project_tasks RESTRICT;
DROP TABLE IF EXISTS public.project_memberships RESTRICT;
DROP TABLE IF EXISTS public.projects RESTRICT;
DROP TABLE IF EXISTS public.audit_events RESTRICT;
DROP TABLE IF EXISTS public.customer_accounts RESTRICT;

CREATE ROLE app_owner NOLOGIN;
CREATE ROLE app_reader NOLOGIN;
CREATE ROLE app_writer NOLOGIN;

CREATE USER migration_service LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_service LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT app_owner TO migration_service;
GRANT app_reader TO reporting_service;
GRANT app_reader TO app_writer;

CREATE TABLE public.customer_accounts (
    account_id BIGSERIAL PRIMARY KEY,
    account_code VARCHAR(40) NOT NULL UNIQUE,
    legal_name VARCHAR(255) NOT NULL,
    display_name VARCHAR(255) NOT NULL,
    primary_email VARCHAR(320) NOT NULL,
    telephone_number VARCHAR(40),
    billing_address TEXT,
    account_status VARCHAR(20) NOT NULL DEFAULT 'active',
    credit_limit NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    preferred_currency CHAR(3) NOT NULL DEFAULT 'USD',
    is_tax_exempt BOOLEAN NOT NULL DEFAULT FALSE,
    metadata JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_accounts_code_format
        CHECK (account_code ~ '^[A-Z0-9_-]{3,40}$'),
    CONSTRAINT customer_accounts_status_allowed
        CHECK (account_status IN ('active', 'suspended', 'closed', 'pending')),
    CONSTRAINT customer_accounts_credit_limit_nonnegative
        CHECK (credit_limit >= 0),
    CONSTRAINT customer_accounts_currency_format
        CHECK (preferred_currency ~ '^[A-Z]{3}$'),
    CONSTRAINT customer_accounts_email_nonempty
        CHECK (length(btrim(primary_email)) > 3)
);

CREATE TABLE public.projects (
    project_id BIGSERIAL PRIMARY KEY,
    account_id BIGINT NOT NULL,
    project_code VARCHAR(50) NOT NULL,
    project_name VARCHAR(255) NOT NULL,
    project_description TEXT,
    project_status VARCHAR(20) NOT NULL DEFAULT 'planning',
    priority SMALLINT NOT NULL DEFAULT 3,
    budget_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    budget_currency CHAR(3) NOT NULL DEFAULT 'USD',
    planned_start_date DATE,
    planned_end_date DATE,
    actual_start_date DATE,
    actual_end_date DATE,
    created_by BIGINT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT projects_account_fk
        FOREIGN KEY (account_id) REFERENCES public.customer_accounts(account_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT projects_code_unique
        UNIQUE (account_id, project_code),
    CONSTRAINT projects_status_allowed
        CHECK (project_status IN ('planning', 'active', 'paused', 'completed', 'cancelled')),
    CONSTRAINT projects_priority_allowed
        CHECK (priority BETWEEN 1 AND 5),
    CONSTRAINT projects_budget_nonnegative
        CHECK (budget_amount >= 0),
    CONSTRAINT projects_date_order
        CHECK (
            planned_end_date IS NULL
            OR planned_start_date IS NULL
            OR planned_end_date >= planned_start_date
        ),
    CONSTRAINT projects_actual_date_order
        CHECK (
            actual_end_date IS NULL
            OR actual_start_date IS NULL
            OR actual_end_date >= actual_start_date
        )
);

CREATE TABLE public.project_memberships (
    membership_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL,
    member_email VARCHAR(320) NOT NULL,
    member_name VARCHAR(255) NOT NULL,
    membership_role VARCHAR(30) NOT NULL DEFAULT 'contributor',
    access_level SMALLINT NOT NULL DEFAULT 2,
    invited_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    accepted_at TIMESTAMPTZ,
    revoked_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT project_memberships_project_fk
        FOREIGN KEY (project_id) REFERENCES public.projects(project_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT project_memberships_unique_member
        UNIQUE (project_id, member_email),
    CONSTRAINT project_memberships_role_allowed
        CHECK (membership_role IN ('owner', 'manager', 'contributor', 'observer')),
    CONSTRAINT project_memberships_access_allowed
        CHECK (access_level BETWEEN 1 AND 4),
    CONSTRAINT project_memberships_acceptance_order
        CHECK (accepted_at IS NULL OR accepted_at >= invited_at),
    CONSTRAINT project_memberships_revocation_order
        CHECK (revoked_at IS NULL OR revoked_at >= invited_at)
);

CREATE TABLE public.project_tasks (
    task_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL,
    parent_task_id BIGINT,
    assigned_membership_id BIGINT,
    task_number INTEGER NOT NULL,
    task_title VARCHAR(255) NOT NULL,
    task_details TEXT,
    task_status VARCHAR(20) NOT NULL DEFAULT 'open',
    task_priority SMALLINT NOT NULL DEFAULT 3,
    estimated_hours NUMERIC(10,2) NOT NULL DEFAULT 0.00,
    actual_hours NUMERIC(10,2) NOT NULL DEFAULT 0.00,
    due_date DATE,
    completed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT project_tasks_project_fk
        FOREIGN KEY (project_id) REFERENCES public.projects(project_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT project_tasks_parent_fk
        FOREIGN KEY (parent_task_id) REFERENCES public.project_tasks(task_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT project_tasks_membership_fk
        FOREIGN KEY (assigned_membership_id)
        REFERENCES public.project_memberships(membership_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT project_tasks_number_unique
        UNIQUE (project_id, task_number),
    CONSTRAINT project_tasks_status_allowed
        CHECK (task_status IN ('open', 'in_progress', 'blocked', 'completed', 'cancelled')),
    CONSTRAINT project_tasks_priority_allowed
        CHECK (task_priority BETWEEN 1 AND 5),
    CONSTRAINT project_tasks_estimated_hours_valid
        CHECK (estimated_hours >= 0),
    CONSTRAINT project_tasks_actual_hours_valid
        CHECK (actual_hours >= 0)
);

CREATE TABLE public.task_comments (
    comment_id BIGSERIAL PRIMARY KEY,
    task_id BIGINT NOT NULL,
    author_email VARCHAR(320) NOT NULL,
    comment_body TEXT NOT NULL,
    is_internal BOOLEAN NOT NULL DEFAULT FALSE,
    edited_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT task_comments_task_fk
        FOREIGN KEY (task_id) REFERENCES public.project_tasks(task_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT task_comments_body_nonempty
        CHECK (length(btrim(comment_body)) > 0)
);

CREATE TABLE public.audit_events (
    event_id BIGSERIAL PRIMARY KEY,
    account_id BIGINT,
    project_id BIGINT,
    actor_email VARCHAR(320) NOT NULL,
    event_type VARCHAR(60) NOT NULL,
    event_summary VARCHAR(500) NOT NULL,
    event_payload JSON,
    source_ip_address VARCHAR(45),
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    correlation_key VARCHAR(100),
    CONSTRAINT audit_events_account_fk
        FOREIGN KEY (account_id) REFERENCES public.customer_accounts(account_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT audit_events_project_fk
        FOREIGN KEY (project_id) REFERENCES public.projects(project_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT audit_events_type_nonempty
        CHECK (length(btrim(event_type)) > 0),
    CONSTRAINT audit_events_summary_nonempty
        CHECK (length(btrim(event_summary)) > 0)
);

CREATE TABLE public.invoices (
    invoice_id BIGSERIAL PRIMARY KEY,
    account_id BIGINT NOT NULL,
    project_id BIGINT,
    invoice_number VARCHAR(60) NOT NULL UNIQUE,
    invoice_status VARCHAR(20) NOT NULL DEFAULT 'draft',
    issued_on DATE,
    due_on DATE,
    subtotal_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_account_fk
        FOREIGN KEY (account_id) REFERENCES public.customer_accounts(account_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT invoices_project_fk
        FOREIGN KEY (project_id) REFERENCES public.projects(project_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT invoices_status_allowed
        CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void')),
    CONSTRAINT invoices_amounts_nonnegative
        CHECK (
            subtotal_amount >= 0
            AND tax_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT invoices_total_consistent
        CHECK (total_amount = subtotal_amount + tax_amount),
    CONSTRAINT invoices_due_date_valid
        CHECK (due_on IS NULL OR issued_on IS NULL OR due_on >= issued_on)
);

CREATE TABLE public.payment_transactions (
    payment_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL,
    account_id BIGINT NOT NULL,
    payment_reference VARCHAR(100) NOT NULL UNIQUE,
    payment_status VARCHAR(20) NOT NULL DEFAULT 'pending',
    payment_method VARCHAR(30) NOT NULL,
    amount NUMERIC(18,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    processed_at TIMESTAMPTZ,
    processor_response JSON,
    failure_reason TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payments_invoice_fk
        FOREIGN KEY (invoice_id) REFERENCES public.invoices(invoice_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT payments_account_fk
        FOREIGN KEY (account_id) REFERENCES public.customer_accounts(account_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT payments_status_allowed
        CHECK (payment_status IN ('pending', 'authorized', 'settled', 'failed', 'refunded')),
    CONSTRAINT payments_method_allowed
        CHECK (payment_method IN ('card', 'bank_transfer', 'wire', 'cash', 'credit')),
    CONSTRAINT payments_amount_positive
        CHECK (amount > 0)
);

CREATE INDEX customer_accounts_status_idx
    ON public.customer_accounts (account_status, created_at);

CREATE INDEX projects_account_status_idx
    ON public.projects (account_id, project_status, planned_start_date);

CREATE INDEX project_memberships_email_idx
    ON public.project_memberships (member_email, membership_role);

CREATE INDEX project_tasks_project_status_idx
    ON public.project_tasks (project_id, task_status, due_date);

CREATE INDEX project_tasks_assignee_idx
    ON public.project_tasks (assigned_membership_id, task_status);

CREATE INDEX task_comments_task_created_idx
    ON public.task_comments (task_id, created_at);

CREATE INDEX audit_events_account_occurred_idx
    ON public.audit_events (account_id, occurred_at DESC);

CREATE INDEX audit_events_project_occurred_idx
    ON public.audit_events (project_id, occurred_at DESC);

CREATE INDEX invoices_account_status_idx
    ON public.invoices (account_id, invoice_status, due_on);

CREATE INDEX invoices_project_idx
    ON public.invoices (project_id, issued_on);

CREATE INDEX payments_invoice_status_idx
    ON public.payment_transactions (invoice_id, payment_status, processed_at);

CREATE INDEX payments_account_created_idx
    ON public.payment_transactions (account_id, created_at DESC);

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;

GRANT SELECT ON public.customer_accounts TO app_reader;
GRANT SELECT ON public.projects TO app_reader;
GRANT SELECT ON public.project_memberships TO app_reader;
GRANT SELECT ON public.project_tasks TO app_reader;
GRANT SELECT ON public.task_comments TO app_reader;
GRANT SELECT ON public.audit_events TO app_reader;
GRANT SELECT ON public.invoices TO app_reader;
GRANT SELECT ON public.payment_transactions TO app_reader;

GRANT SELECT, INSERT, UPDATE
    ON public.customer_accounts TO app_writer;

GRANT SELECT, INSERT, UPDATE
    ON public.projects TO app_writer;

GRANT SELECT, INSERT, UPDATE
    ON public.project_memberships TO app_writer;

GRANT SELECT, INSERT, UPDATE
    ON public.project_tasks TO app_writer;

GRANT SELECT, INSERT, UPDATE
    ON public.task_comments TO app_writer;

GRANT SELECT, INSERT, UPDATE
    ON public.audit_events TO app_writer;

GRANT SELECT, INSERT, UPDATE
    ON public.invoices TO app_writer;

GRANT SELECT, INSERT, UPDATE
    ON public.payment_transactions TO app_writer;

GRANT USAGE, SELECT
    ON SEQUENCE public.customer_accounts_account_id_seq TO app_writer;

GRANT USAGE, SELECT
    ON SEQUENCE public.projects_project_id_seq TO app_writer;

GRANT USAGE, SELECT
    ON SEQUENCE public.project_memberships_membership_id_seq TO app_writer;

GRANT USAGE, SELECT
    ON SEQUENCE public.project_tasks_task_id_seq TO app_writer;

GRANT USAGE, SELECT
    ON SEQUENCE public.task_comments_comment_id_seq TO app_writer;

GRANT USAGE, SELECT
    ON SEQUENCE public.audit_events_event_id_seq TO app_writer;

GRANT USAGE, SELECT
    ON SEQUENCE public.invoices_invoice_id_seq TO app_writer;

GRANT USAGE, SELECT
    ON SEQUENCE public.payment_transactions_payment_id_seq TO app_writer;

GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_reader;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_service;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_service;

GRANT app_writer TO migration_service;

REVOKE DELETE ON public.customer_accounts FROM app_writer;
REVOKE DELETE ON public.projects FROM app_writer;
REVOKE DELETE ON public.project_memberships FROM app_writer;
REVOKE DELETE ON public.project_tasks FROM app_writer;
REVOKE DELETE ON public.task_comments FROM app_writer;
REVOKE DELETE ON public.audit_events FROM app_writer;
REVOKE DELETE ON public.invoices FROM app_writer;
REVOKE DELETE ON public.payment_transactions FROM app_writer;

REVOKE INSERT ON public.audit_events FROM app_reader;
REVOKE UPDATE ON public.audit_events FROM app_reader;
REVOKE DELETE ON public.audit_events FROM app_reader;