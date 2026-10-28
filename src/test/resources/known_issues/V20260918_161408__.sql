DROP TABLE IF EXISTS public.audit_events;
DROP TABLE IF EXISTS public.notifications;
DROP TABLE IF EXISTS public.api_keys;
DROP TABLE IF EXISTS public.invoice_items;
DROP TABLE IF EXISTS public.invoices;
DROP TABLE IF EXISTS public.time_entries;
DROP TABLE IF EXISTS public.task_dependencies;
DROP TABLE IF EXISTS public.task_labels;
DROP TABLE IF EXISTS public.task_comments;
DROP TABLE IF EXISTS public.tasks;
DROP TABLE IF EXISTS public.milestones;
DROP TABLE IF EXISTS public.project_members;
DROP TABLE IF EXISTS public.labels;
DROP TABLE IF EXISTS public.projects;
DROP TABLE IF EXISTS public.organization_members;
DROP TABLE IF EXISTS public.organizations;
DROP TABLE IF EXISTS public.app_users;

DROP USER IF EXISTS app_readonly;
DROP USER IF EXISTS app_writer;
DROP USER IF EXISTS app_reporting;
DROP USER IF EXISTS app_migration_owner;

CREATE USER app_migration_owner
    WITH PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    CREATEDB
    NOCREATEROLE
    INHERIT
    LOGIN;

CREATE USER app_writer
    WITH PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    LOGIN;

CREATE USER app_readonly
    WITH PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    LOGIN;

CREATE USER app_reporting
    WITH PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    LOGIN;

CREATE TABLE public.app_users (
    user_id bigserial PRIMARY KEY,
    external_reference varchar(160) NOT NULL UNIQUE,
    email varchar(320) NOT NULL UNIQUE,
    display_name varchar(180) NOT NULL,
    password_digest varchar(255) NOT NULL,
    account_status varchar(32) NOT NULL DEFAULT 'active',
    preferred_locale varchar(16) NOT NULL DEFAULT 'en-US',
    timezone_name varchar(80) NOT NULL DEFAULT 'UTC',
    last_login_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT app_users_status_check
        CHECK (account_status IN ('pending', 'active', 'suspended', 'closed'))
);

CREATE TABLE public.organizations (
    organization_id bigserial PRIMARY KEY,
    organization_key varchar(80) NOT NULL UNIQUE,
    legal_name varchar(240) NOT NULL,
    billing_email varchar(320) NOT NULL,
    industry varchar(120),
    headquarters_country varchar(2),
    subscription_tier varchar(32) NOT NULL DEFAULT 'standard',
    is_active boolean NOT NULL DEFAULT true,
    created_by bigint NOT NULL REFERENCES public.app_users(user_id),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organizations_tier_check
        CHECK (subscription_tier IN ('trial', 'standard', 'professional', 'enterprise'))
);

CREATE TABLE public.organization_members (
    organization_id bigint NOT NULL REFERENCES public.organizations(organization_id),
    user_id bigint NOT NULL REFERENCES public.app_users(user_id),
    membership_role varchar(32) NOT NULL DEFAULT 'member',
    invited_by bigint REFERENCES public.app_users(user_id),
    joined_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    suspended_at timestamptz,
    PRIMARY KEY (organization_id, user_id),
    CONSTRAINT organization_members_role_check
        CHECK (membership_role IN ('owner', 'administrator', 'manager', 'member', 'viewer'))
);

CREATE TABLE public.projects (
    project_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES public.organizations(organization_id),
    project_key varchar(40) NOT NULL,
    project_name varchar(240) NOT NULL,
    project_description text,
    project_status varchar(32) NOT NULL DEFAULT 'planning',
    priority_level smallint NOT NULL DEFAULT 3,
    start_date date,
    target_end_date date,
    budget_amount numeric(18,2),
    budget_currency varchar(3) NOT NULL DEFAULT 'USD',
    project_owner bigint NOT NULL REFERENCES public.app_users(user_id),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, project_key),
    CONSTRAINT projects_status_check
        CHECK (project_status IN ('planning', 'active', 'paused', 'completed', 'cancelled')),
    CONSTRAINT projects_priority_check
        CHECK (priority_level BETWEEN 1 AND 5),
    CONSTRAINT projects_budget_check
        CHECK (budget_amount IS NULL OR budget_amount >= 0),
    CONSTRAINT projects_dates_check
        CHECK (target_end_date IS NULL OR start_date IS NULL OR target_end_date >= start_date)
);

CREATE TABLE public.project_members (
    project_id bigint NOT NULL REFERENCES public.projects(project_id),
    user_id bigint NOT NULL REFERENCES public.app_users(user_id),
    project_role varchar(32) NOT NULL DEFAULT 'contributor',
    allocation_percent numeric(5,2) NOT NULL DEFAULT 100.00,
    assigned_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id),
    CONSTRAINT project_members_role_check
        CHECK (project_role IN ('lead', 'manager', 'contributor', 'observer')),
    CONSTRAINT project_members_allocation_check
        CHECK (allocation_percent > 0 AND allocation_percent <= 100)
);

CREATE TABLE public.milestones (
    milestone_id bigserial PRIMARY KEY,
    project_id bigint NOT NULL REFERENCES public.projects(project_id),
    milestone_name varchar(240) NOT NULL,
    milestone_description text,
    milestone_status varchar(32) NOT NULL DEFAULT 'open',
    due_date date,
    completed_at timestamptz,
    completed_by bigint REFERENCES public.app_users(user_id),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT milestones_status_check
        CHECK (milestone_status IN ('open', 'at_risk', 'completed', 'cancelled'))
);

CREATE TABLE public.tasks (
    task_id bigserial PRIMARY KEY,
    project_id bigint NOT NULL REFERENCES public.projects(project_id),
    milestone_id bigint REFERENCES public.milestones(milestone_id),
    parent_task_id bigint REFERENCES public.tasks(task_id),
    task_key varchar(60) NOT NULL,
    title varchar(300) NOT NULL,
    details text,
    task_status varchar(32) NOT NULL DEFAULT 'backlog',
    priority_level smallint NOT NULL DEFAULT 3,
    estimated_minutes integer,
    actual_minutes integer,
    assignee_id bigint REFERENCES public.app_users(user_id),
    reporter_id bigint NOT NULL REFERENCES public.app_users(user_id),
    due_at timestamptz,
    started_at timestamptz,
    completed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (project_id, task_key),
    CONSTRAINT tasks_status_check
        CHECK (task_status IN ('backlog', 'todo', 'in_progress', 'blocked', 'review', 'done', 'cancelled')),
    CONSTRAINT tasks_priority_check
        CHECK (priority_level BETWEEN 1 AND 5),
    CONSTRAINT tasks_estimate_check
        CHECK (estimated_minutes IS NULL OR estimated_minutes >= 0),
    CONSTRAINT tasks_actual_check
        CHECK (actual_minutes IS NULL OR actual_minutes >= 0)
);

CREATE TABLE public.task_dependencies (
    predecessor_task_id bigint NOT NULL REFERENCES public.tasks(task_id),
    successor_task_id bigint NOT NULL REFERENCES public.tasks(task_id),
    dependency_type varchar(32) NOT NULL DEFAULT 'finish_to_start',
    created_by bigint NOT NULL REFERENCES public.app_users(user_id),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (predecessor_task_id, successor_task_id),
    CONSTRAINT task_dependencies_type_check
        CHECK (dependency_type IN ('finish_to_start', 'start_to_start', 'finish_to_finish', 'start_to_finish')),
    CONSTRAINT task_dependencies_distinct_check
        CHECK (predecessor_task_id <> successor_task_id)
);

CREATE TABLE public.task_comments (
    comment_id bigserial PRIMARY KEY,
    task_id bigint NOT NULL REFERENCES public.tasks(task_id),
    author_id bigint NOT NULL REFERENCES public.app_users(user_id),
    comment_body text NOT NULL,
    is_internal boolean NOT NULL DEFAULT false,
    edited_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT task_comments_body_check
        CHECK (length(btrim(comment_body)) > 0)
);

CREATE TABLE public.labels (
    label_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES public.organizations(organization_id),
    label_name varchar(80) NOT NULL,
    label_color varchar(16) NOT NULL DEFAULT '#64748B',
    description varchar(300),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, label_name)
);

CREATE TABLE public.task_labels (
    task_id bigint NOT NULL REFERENCES public.tasks(task_id),
    label_id bigint NOT NULL REFERENCES public.labels(label_id),
    applied_by bigint NOT NULL REFERENCES public.app_users(user_id),
    applied_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (task_id, label_id)
);

CREATE TABLE public.time_entries (
    time_entry_id bigserial PRIMARY KEY,
    task_id bigint NOT NULL REFERENCES public.tasks(task_id),
    user_id bigint NOT NULL REFERENCES public.app_users(user_id),
    work_date date NOT NULL,
    minutes_logged integer NOT NULL,
    description text,
    billing_status varchar(32) NOT NULL DEFAULT 'non_billable',
    hourly_rate numeric(12,2),
    approved_by bigint REFERENCES public.app_users(user_id),
    approved_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT time_entries_minutes_check
        CHECK (minutes_logged > 0 AND minutes_logged <= 1440),
    CONSTRAINT time_entries_status_check
        CHECK (billing_status IN ('non_billable', 'billable', 'invoiced', 'written_off')),
    CONSTRAINT time_entries_rate_check
        CHECK (hourly_rate IS NULL OR hourly_rate >= 0)
);

CREATE TABLE public.invoices (
    invoice_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES public.organizations(organization_id),
    invoice_number varchar(80) NOT NULL UNIQUE,
    invoice_status varchar(32) NOT NULL DEFAULT 'draft',
    issue_date date NOT NULL DEFAULT CURRENT_DATE,
    due_date date,
    currency_code varchar(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    paid_at timestamptz,
    created_by bigint NOT NULL REFERENCES public.app_users(user_id),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_status_check
        CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void', 'overdue')),
    CONSTRAINT invoices_amounts_check
        CHECK (subtotal_amount >= 0 AND tax_amount >= 0 AND total_amount >= 0),
    CONSTRAINT invoices_due_date_check
        CHECK (due_date IS NULL OR due_date >= issue_date)
);

CREATE TABLE public.invoice_items (
    invoice_item_id bigserial PRIMARY KEY,
    invoice_id bigint NOT NULL REFERENCES public.invoices(invoice_id),
    project_id bigint REFERENCES public.projects(project_id),
    description varchar(500) NOT NULL,
    quantity numeric(12,3) NOT NULL DEFAULT 1,
    unit_price numeric(18,2) NOT NULL DEFAULT 0,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    line_total numeric(18,2) NOT NULL DEFAULT 0,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_items_quantity_check
        CHECK (quantity > 0),
    CONSTRAINT invoice_items_price_check
        CHECK (unit_price >= 0),
    CONSTRAINT invoice_items_tax_check
        CHECK (tax_rate >= 0 AND tax_rate <= 100)
);

CREATE TABLE public.api_keys (
    api_key_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES public.organizations(organization_id),
    owner_user_id bigint NOT NULL REFERENCES public.app_users(user_id),
    key_name varchar(120) NOT NULL,
    key_prefix varchar(24) NOT NULL UNIQUE,
    key_digest varchar(255) NOT NULL UNIQUE,
    scopes text NOT NULL DEFAULT 'read',
    is_active boolean NOT NULL DEFAULT true,
    expires_at timestamptz,
    last_used_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    revoked_at timestamptz,
    CONSTRAINT api_keys_expiration_check
        CHECK (expires_at IS NULL OR expires_at > created_at)
);

CREATE TABLE public.notifications (
    notification_id bigserial PRIMARY KEY,
    recipient_user_id bigint NOT NULL REFERENCES public.app_users(user_id),
    organization_id bigint REFERENCES public.organizations(organization_id),
    notification_type varchar(64) NOT NULL,
    subject varchar(240) NOT NULL,
    message text NOT NULL,
    delivery_status varchar(32) NOT NULL DEFAULT 'pending',
    delivered_at timestamptz,
    read_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT notifications_status_check
        CHECK (delivery_status IN ('pending', 'processing', 'delivered', 'failed', 'dismissed'))
);

CREATE TABLE public.audit_events (
    audit_event_id bigserial PRIMARY KEY,
    organization_id bigint REFERENCES public.organizations(organization_id),
    actor_user_id bigint REFERENCES public.app_users(user_id),
    event_action varchar(120) NOT NULL,
    entity_type varchar(80) NOT NULL,
    entity_id bigint,
    request_id varchar(120),
    source_ip inet,
    event_payload json,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_action_check
        CHECK (length(btrim(event_action)) > 0)
);

CREATE INDEX organizations_active_idx
    ON public.organizations (is_active, subscription_tier);

CREATE INDEX organization_members_user_idx
    ON public.organization_members (user_id, membership_role);

CREATE INDEX projects_organization_status_idx
    ON public.projects (organization_id, project_status, priority_level);

CREATE INDEX project_members_user_idx
    ON public.project_members (user_id, project_role);

CREATE INDEX tasks_project_status_idx
    ON public.tasks (project_id, task_status, priority_level, due_at);

CREATE INDEX tasks_assignee_status_idx
    ON public.tasks (assignee_id, task_status, due_at);

CREATE INDEX task_comments_task_created_idx
    ON public.task_comments (task_id, created_at);

CREATE INDEX time_entries_user_date_idx
    ON public.time_entries (user_id, work_date);

CREATE INDEX invoices_organization_status_idx
    ON public.invoices (organization_id, invoice_status, due_date);

CREATE INDEX notifications_recipient_status_idx
    ON public.notifications (recipient_user_id, delivery_status, created_at);

CREATE INDEX audit_events_entity_idx
    ON public.audit_events (entity_type, entity_id, occurred_at);

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_migration_owner;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_reporting;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_migration_owner;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_migration_owner;

GRANT SELECT, INSERT, UPDATE, DELETE ON
    public.app_users,
    public.organizations,
    public.organization_members,
    public.projects,
    public.project_members,
    public.milestones,
    public.tasks,
    public.task_dependencies,
    public.task_comments,
    public.labels,
    public.task_labels,
    public.time_entries,
    public.invoices,
    public.invoice_items,
    public.api_keys,
    public.notifications
TO app_writer;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;

GRANT SELECT ON
    public.app_users,
    public.organizations,
    public.organization_members,
    public.projects,
    public.project_members,
    public.milestones,
    public.tasks,
    public.task_dependencies,
    public.task_comments,
    public.labels,
    public.task_labels,
    public.time_entries,
    public.invoices,
    public.invoice_items,
    public.notifications
TO app_readonly;

GRANT SELECT ON
    public.organizations,
    public.projects,
    public.project_members,
    public.milestones,
    public.tasks,
    public.time_entries,
    public.invoices,
    public.invoice_items,
    public.audit_events
TO app_reporting;

GRANT INSERT ON public.audit_events TO app_writer;
GRANT SELECT, INSERT ON public.audit_events TO app_migration_owner;
GRANT USAGE, SELECT ON public.audit_events_audit_event_id_seq TO app_writer;
GRANT USAGE, SELECT ON public.audit_events_audit_event_id_seq TO app_migration_owner;
GRANT USAGE, SELECT ON public.app_users_user_id_seq TO app_migration_owner;
GRANT USAGE, SELECT ON public.organizations_organization_id_seq TO app_migration_owner;
GRANT USAGE, SELECT ON public.projects_project_id_seq TO app_migration_owner;
GRANT USAGE, SELECT ON public.tasks_task_id_seq TO app_migration_owner;
GRANT USAGE, SELECT ON public.invoices_invoice_id_seq TO app_migration_owner;
GRANT USAGE, SELECT ON public.notifications_notification_id_seq TO app_migration_owner;