DROP VIEW IF EXISTS public.v_project_overview;
DROP VIEW IF EXISTS public.v_invoice_balances;

DROP TABLE IF EXISTS public.notifications;
DROP TABLE IF EXISTS public.payments;
DROP TABLE IF EXISTS public.invoices;
DROP TABLE IF EXISTS public.audit_events;
DROP TABLE IF EXISTS public.project_tags;
DROP TABLE IF EXISTS public.tags;
DROP TABLE IF EXISTS public.comments;
DROP TABLE IF EXISTS public.tasks;
DROP TABLE IF EXISTS public.projects;
DROP TABLE IF EXISTS public.app_users;
DROP TABLE IF EXISTS public.organizations;

DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_api;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner NOLOGIN;
CREATE ROLE app_readonly NOLOGIN;
CREATE ROLE app_api LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE public.organizations (
    organization_id BIGSERIAL PRIMARY KEY,
    organization_code VARCHAR(40) NOT NULL,
    organization_name VARCHAR(200) NOT NULL,
    legal_name VARCHAR(240),
    billing_email VARCHAR(320),
    contact_phone VARCHAR(40),
    country_code CHAR(2) NOT NULL,
    timezone_name VARCHAR(80) NOT NULL DEFAULT 'UTC',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organizations_code_unique UNIQUE (organization_code),
    CONSTRAINT organizations_name_unique UNIQUE (organization_name)
);

CREATE TABLE public.app_users (
    user_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    external_reference VARCHAR(120),
    email VARCHAR(320) NOT NULL,
    display_name VARCHAR(180) NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    user_status VARCHAR(30) NOT NULL DEFAULT 'active',
    preferred_locale VARCHAR(20) NOT NULL DEFAULT 'en',
    last_login_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT app_users_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT app_users_email_unique
        UNIQUE (organization_id, email)
);

CREATE TABLE public.projects (
    project_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    project_key VARCHAR(40) NOT NULL,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    project_status VARCHAR(30) NOT NULL DEFAULT 'planned',
    priority_level SMALLINT NOT NULL DEFAULT 3,
    owner_user_id BIGINT,
    start_date DATE,
    target_date DATE,
    completed_at TIMESTAMPTZ,
    budget_amount NUMERIC(16,2),
    budget_currency CHAR(3) NOT NULL DEFAULT 'USD',
    metadata JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT projects_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT projects_owner_fk
        FOREIGN KEY (owner_user_id)
        REFERENCES public.app_users (user_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT projects_key_unique
        UNIQUE (organization_id, project_key)
);

CREATE TABLE public.tasks (
    task_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL,
    parent_task_id BIGINT,
    assigned_user_id BIGINT,
    task_key VARCHAR(50) NOT NULL,
    task_title VARCHAR(240) NOT NULL,
    task_description TEXT,
    task_status VARCHAR(30) NOT NULL DEFAULT 'open',
    task_type VARCHAR(40) NOT NULL DEFAULT 'general',
    priority_level SMALLINT NOT NULL DEFAULT 3,
    estimated_hours NUMERIC(10,2),
    actual_hours NUMERIC(10,2),
    due_at TIMESTAMPTZ,
    started_at TIMESTAMPTZ,
    completed_at TIMESTAMPTZ,
    created_by_user_id BIGINT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tasks_project_fk
        FOREIGN KEY (project_id)
        REFERENCES public.projects (project_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT tasks_parent_fk
        FOREIGN KEY (parent_task_id)
        REFERENCES public.tasks (task_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT tasks_assignee_fk
        FOREIGN KEY (assigned_user_id)
        REFERENCES public.app_users (user_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT tasks_creator_fk
        FOREIGN KEY (created_by_user_id)
        REFERENCES public.app_users (user_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT tasks_key_unique
        UNIQUE (project_id, task_key)
);

CREATE TABLE public.comments (
    comment_id BIGSERIAL PRIMARY KEY,
    task_id BIGINT NOT NULL,
    author_user_id BIGINT NOT NULL,
    parent_comment_id BIGINT,
    comment_body TEXT NOT NULL,
    is_internal BOOLEAN NOT NULL DEFAULT FALSE,
    edited_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT comments_task_fk
        FOREIGN KEY (task_id)
        REFERENCES public.tasks (task_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT comments_author_fk
        FOREIGN KEY (author_user_id)
        REFERENCES public.app_users (user_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT comments_parent_fk
        FOREIGN KEY (parent_comment_id)
        REFERENCES public.comments (comment_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);

CREATE TABLE public.tags (
    tag_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    tag_name VARCHAR(80) NOT NULL,
    tag_color VARCHAR(20),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tags_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT tags_name_unique
        UNIQUE (organization_id, tag_name)
);

CREATE TABLE public.project_tags (
    project_id BIGINT NOT NULL,
    tag_id BIGINT NOT NULL,
    assigned_by_user_id BIGINT NOT NULL,
    assigned_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, tag_id),
    CONSTRAINT project_tags_project_fk
        FOREIGN KEY (project_id)
        REFERENCES public.projects (project_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT project_tags_tag_fk
        FOREIGN KEY (tag_id)
        REFERENCES public.tags (tag_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT project_tags_assigner_fk
        FOREIGN KEY (assigned_by_user_id)
        REFERENCES public.app_users (user_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE public.audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT,
    actor_user_id BIGINT,
    event_name VARCHAR(120) NOT NULL,
    entity_type VARCHAR(80) NOT NULL,
    entity_id BIGINT,
    request_id UUID,
    event_payload JSON,
    source_ip_address VARCHAR(64),
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT audit_events_actor_fk
        FOREIGN KEY (actor_user_id)
        REFERENCES public.app_users (user_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);

CREATE TABLE public.invoices (
    invoice_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    invoice_number VARCHAR(80) NOT NULL,
    invoice_status VARCHAR(30) NOT NULL DEFAULT 'draft',
    issued_on DATE,
    due_on DATE,
    subtotal_amount NUMERIC(16,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(16,2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(16,2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(16,2) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    notes TEXT,
    created_by_user_id BIGINT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT invoices_creator_fk
        FOREIGN KEY (created_by_user_id)
        REFERENCES public.app_users (user_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT invoices_number_unique
        UNIQUE (organization_id, invoice_number)
);

CREATE TABLE public.payments (
    payment_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL,
    received_by_user_id BIGINT,
    payment_reference VARCHAR(120) NOT NULL,
    payment_method VARCHAR(40) NOT NULL,
    payment_status VARCHAR(30) NOT NULL DEFAULT 'pending',
    amount NUMERIC(16,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    received_at TIMESTAMPTZ,
    failure_reason TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payments_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES public.invoices (invoice_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT payments_receiver_fk
        FOREIGN KEY (received_by_user_id)
        REFERENCES public.app_users (user_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT payments_reference_unique
        UNIQUE (payment_reference)
);

CREATE TABLE public.notifications (
    notification_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    recipient_user_id BIGINT NOT NULL,
    notification_type VARCHAR(60) NOT NULL,
    notification_title VARCHAR(240) NOT NULL,
    notification_body TEXT NOT NULL,
    related_entity_type VARCHAR(80),
    related_entity_id BIGINT,
    is_read BOOLEAN NOT NULL DEFAULT FALSE,
    read_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT notifications_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT notifications_recipient_fk
        FOREIGN KEY (recipient_user_id)
        REFERENCES public.app_users (user_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE INDEX organizations_active_idx
    ON public.organizations (is_active, organization_name);

CREATE INDEX app_users_organization_status_idx
    ON public.app_users (organization_id, user_status, display_name);

CREATE INDEX projects_organization_status_idx
    ON public.projects (organization_id, project_status, target_date);

CREATE INDEX tasks_project_status_due_idx
    ON public.tasks (project_id, task_status, due_at);

CREATE INDEX tasks_assignee_status_idx
    ON public.tasks (assigned_user_id, task_status, due_at);

CREATE INDEX comments_task_created_idx
    ON public.comments (task_id, created_at DESC);

CREATE INDEX audit_events_entity_idx
    ON public.audit_events (entity_type, entity_id, occurred_at DESC);

CREATE INDEX audit_events_organization_time_idx
    ON public.audit_events (organization_id, occurred_at DESC);

CREATE INDEX invoices_status_due_idx
    ON public.invoices (invoice_status, due_on);

CREATE INDEX payments_invoice_status_idx
    ON public.payments (invoice_id, payment_status, received_at);

CREATE INDEX notifications_recipient_unread_idx
    ON public.notifications (recipient_user_id, is_read, created_at DESC);

CREATE VIEW public.v_project_overview AS
SELECT
    p.project_id,
    p.organization_id,
    o.organization_name,
    p.project_key,
    p.project_name,
    p.project_status,
    p.priority_level,
    p.start_date,
    p.target_date,
    p.budget_amount,
    p.budget_currency,
    u.user_id AS owner_user_id,
    u.display_name AS owner_display_name,
    COUNT(t.task_id) AS total_task_count,
    COUNT(t.task_id) FILTER (
        WHERE t.task_status IN ('done', 'completed')
    ) AS completed_task_count,
    COUNT(t.task_id) FILTER (
        WHERE t.task_status NOT IN ('done', 'completed', 'cancelled')
    ) AS outstanding_task_count,
    COALESCE(SUM(t.estimated_hours), 0) AS total_estimated_hours,
    COALESCE(SUM(t.actual_hours), 0) AS total_actual_hours,
    CASE
        WHEN COUNT(t.task_id) = 0 THEN 0::NUMERIC
        ELSE ROUND(
            COUNT(t.task_id) FILTER (
                WHERE t.task_status IN ('done', 'completed')
            )::NUMERIC
            / COUNT(t.task_id)::NUMERIC
            * 100,
            2
        )
    END AS completion_percentage
FROM public.projects AS p
JOIN public.organizations AS o
    ON o.organization_id = p.organization_id
LEFT JOIN public.app_users AS u
    ON u.user_id = p.owner_user_id
LEFT JOIN public.tasks AS t
    ON t.project_id = p.project_id
GROUP BY
    p.project_id,
    p.organization_id,
    o.organization_name,
    p.project_key,
    p.project_name,
    p.project_status,
    p.priority_level,
    p.start_date,
    p.target_date,
    p.budget_amount,
    p.budget_currency,
    u.user_id,
    u.display_name;

CREATE VIEW public.v_invoice_balances AS
SELECT
    i.invoice_id,
    i.organization_id,
    o.organization_name,
    i.invoice_number,
    i.invoice_status,
    i.issued_on,
    i.due_on,
    i.total_amount,
    i.currency_code,
    COALESCE(SUM(p.amount) FILTER (
        WHERE p.payment_status IN ('settled', 'completed')
    ), 0) AS paid_amount,
    i.total_amount
        - COALESCE(SUM(p.amount) FILTER (
            WHERE p.payment_status IN ('settled', 'completed')
        ), 0) AS outstanding_amount,
    MAX(p.received_at) AS latest_payment_at,
    CASE
        WHEN i.invoice_status IN ('paid', 'void') THEN i.invoice_status
        WHEN i.due_on IS NOT NULL
             AND i.due_on < CURRENT_DATE
             AND i.total_amount
                 - COALESCE(SUM(p.amount) FILTER (
                     WHERE p.payment_status IN ('settled', 'completed')
                 ), 0) > 0
            THEN 'overdue'
        WHEN i.total_amount
             - COALESCE(SUM(p.amount) FILTER (
                 WHERE p.payment_status IN ('settled', 'completed')
             ), 0) <= 0
            THEN 'paid'
        ELSE 'open'
    END AS calculated_balance_status
FROM public.invoices AS i
JOIN public.organizations AS o
    ON o.organization_id = i.organization_id
LEFT JOIN public.payments AS p
    ON p.invoice_id = i.invoice_id
GROUP BY
    i.invoice_id,
    i.organization_id,
    o.organization_name,
    i.invoice_number,
    i.invoice_status,
    i.issued_on,
    i.due_on,
    i.total_amount,
    i.currency_code;

REVOKE ALL ON SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_owner;
GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_api;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_owner;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_owner;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON public.app_users TO app_api;
GRANT SELECT, INSERT, UPDATE ON public.projects TO app_api;
GRANT SELECT, INSERT, UPDATE ON public.tasks TO app_api;
GRANT SELECT, INSERT, UPDATE ON public.comments TO app_api;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.project_tags TO app_api;
GRANT SELECT, INSERT, UPDATE ON public.tags TO app_api;
GRANT SELECT, INSERT ON public.audit_events TO app_api;
GRANT SELECT, INSERT, UPDATE ON public.invoices TO app_api;
GRANT SELECT, INSERT, UPDATE ON public.payments TO app_api;
GRANT SELECT, INSERT, UPDATE ON public.notifications TO app_api;

GRANT SELECT ON public.v_project_overview TO app_api;
GRANT SELECT ON public.v_invoice_balances TO app_api;

GRANT USAGE, SELECT ON SEQUENCE public.app_users_user_id_seq TO app_api;
GRANT USAGE, SELECT ON SEQUENCE public.projects_project_id_seq TO app_api;
GRANT USAGE, SELECT ON SEQUENCE public.tasks_task_id_seq TO app_api;
GRANT USAGE, SELECT ON SEQUENCE public.comments_comment_id_seq TO app_api;
GRANT USAGE, SELECT ON SEQUENCE public.tags_tag_id_seq TO app_api;
GRANT USAGE, SELECT ON SEQUENCE public.audit_events_audit_event_id_seq TO app_api;
GRANT USAGE, SELECT ON SEQUENCE public.invoices_invoice_id_seq TO app_api;
GRANT USAGE, SELECT ON SEQUENCE public.payments_payment_id_seq TO app_api;
GRANT USAGE, SELECT ON SEQUENCE public.notifications_notification_id_seq TO app_api;

GRANT app_readonly TO app_api;
GRANT app_readonly TO app_owner;