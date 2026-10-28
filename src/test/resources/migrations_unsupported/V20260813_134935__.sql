DROP VIEW IF EXISTS public.v_project_summary;
DROP VIEW IF EXISTS public.v_customer_activity;
DROP TABLE IF EXISTS public.audit_events;
DROP TABLE IF EXISTS public.invoice_items;
DROP TABLE IF EXISTS public.invoices;
DROP TABLE IF EXISTS public.project_members;
DROP TABLE IF EXISTS public.projects;
DROP TABLE IF EXISTS public.customers;
DROP TABLE IF EXISTS public.application_settings;
DROP TABLE IF EXISTS public.departments;
DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS migration_owner;

CREATE ROLE migration_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE application_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE reporting_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE TABLE public.departments (
    department_id bigint PRIMARY KEY,
    department_code varchar(32) NOT NULL UNIQUE,
    department_name varchar(160) NOT NULL,
    manager_name varchar(180),
    budget_amount numeric(18,2) NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT departments_budget_nonnegative CHECK (budget_amount >= 0),
    CONSTRAINT departments_code_not_blank CHECK (length(btrim(department_code)) > 0),
    CONSTRAINT departments_name_not_blank CHECK (length(btrim(department_name)) > 0)
);

CREATE TABLE public.application_settings (
    setting_key varchar(120) PRIMARY KEY,
    setting_value text NOT NULL,
    environment varchar(32) NOT NULL DEFAULT 'production',
    encrypted boolean NOT NULL DEFAULT false,
    allowed_values text[] NOT NULL DEFAULT ARRAY[]::text[],
    metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    changed_by varchar(180),
    changed_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT application_settings_environment_check
        CHECK (environment IN ('development', 'testing', 'staging', 'production')),
    CONSTRAINT application_settings_key_not_blank
        CHECK (length(btrim(setting_key)) > 0)
);

CREATE TABLE public.customers (
    customer_id bigint PRIMARY KEY,
    external_reference varchar(80) NOT NULL UNIQUE,
    legal_name varchar(220) NOT NULL,
    display_name varchar(220) NOT NULL,
    email_address varchar(320) NOT NULL,
    phone_number varchar(40),
    department_id bigint NOT NULL,
    status varchar(24) NOT NULL DEFAULT 'active',
    risk_score numeric(7,3) NOT NULL DEFAULT 0,
    preferences jsonb NOT NULL DEFAULT '{}'::jsonb,
    tags text[] NOT NULL DEFAULT ARRAY[]::text[],
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_contacted_at timestamptz,
    CONSTRAINT customers_department_fk
        FOREIGN KEY (department_id) REFERENCES public.departments (department_id),
    CONSTRAINT customers_status_check
        CHECK (status IN ('prospect', 'active', 'suspended', 'closed')),
    CONSTRAINT customers_risk_score_check
        CHECK (risk_score >= 0 AND risk_score <= 100),
    CONSTRAINT customers_email_check
        CHECK (position('@' IN email_address) > 1),
    CONSTRAINT customers_legal_name_not_blank
        CHECK (length(btrim(legal_name)) > 0)
);

CREATE TABLE public.projects (
    project_id bigint PRIMARY KEY,
    project_code varchar(48) NOT NULL UNIQUE,
    project_name varchar(220) NOT NULL,
    customer_id bigint NOT NULL,
    department_id bigint NOT NULL,
    project_status varchar(24) NOT NULL DEFAULT 'planned',
    priority smallint NOT NULL DEFAULT 3,
    estimated_hours numeric(12,2) NOT NULL DEFAULT 0,
    actual_hours numeric(12,2) NOT NULL DEFAULT 0,
    start_date date,
    target_date date,
    labels text[] NOT NULL DEFAULT ARRAY[]::text[],
    project_metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT projects_customer_fk
        FOREIGN KEY (customer_id) REFERENCES public.customers (customer_id),
    CONSTRAINT projects_department_fk
        FOREIGN KEY (department_id) REFERENCES public.departments (department_id),
    CONSTRAINT projects_status_check
        CHECK (project_status IN ('planned', 'active', 'paused', 'completed', 'cancelled')),
    CONSTRAINT projects_priority_check
        CHECK (priority BETWEEN 1 AND 5),
    CONSTRAINT projects_estimated_hours_check
        CHECK (estimated_hours >= 0),
    CONSTRAINT projects_actual_hours_check
        CHECK (actual_hours >= 0),
    CONSTRAINT projects_target_date_check
        CHECK (target_date IS NULL OR start_date IS NULL OR target_date >= start_date)
);

CREATE TABLE public.project_members (
    project_id bigint NOT NULL,
    member_identifier varchar(180) NOT NULL,
    member_role varchar(48) NOT NULL,
    allocation_percent numeric(6,2) NOT NULL DEFAULT 100,
    joined_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    left_at timestamptz,
    permissions text[] NOT NULL DEFAULT ARRAY['read']::text[],
    PRIMARY KEY (project_id, member_identifier),
    CONSTRAINT project_members_project_fk
        FOREIGN KEY (project_id) REFERENCES public.projects (project_id),
    CONSTRAINT project_members_allocation_check
        CHECK (allocation_percent > 0 AND allocation_percent <= 100),
    CONSTRAINT project_members_role_check
        CHECK (member_role IN ('owner', 'manager', 'developer', 'analyst', 'viewer')),
    CONSTRAINT project_members_dates_check
        CHECK (left_at IS NULL OR left_at >= joined_at)
);

CREATE TABLE public.invoices (
    invoice_id bigint PRIMARY KEY,
    invoice_number varchar(64) NOT NULL UNIQUE,
    customer_id bigint NOT NULL,
    project_id bigint,
    invoice_status varchar(24) NOT NULL DEFAULT 'draft',
    issued_on date,
    due_on date,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    notes text,
    billing_details jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_customer_fk
        FOREIGN KEY (customer_id) REFERENCES public.customers (customer_id),
    CONSTRAINT invoices_project_fk
        FOREIGN KEY (project_id) REFERENCES public.projects (project_id),
    CONSTRAINT invoices_status_check
        CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void')),
    CONSTRAINT invoices_currency_check
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT invoices_amounts_check
        CHECK (
            subtotal_amount >= 0
            AND tax_amount >= 0
            AND discount_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT invoices_total_formula_check
        CHECK (total_amount = subtotal_amount + tax_amount - discount_amount),
    CONSTRAINT invoices_due_date_check
        CHECK (due_on IS NULL OR issued_on IS NULL OR due_on >= issued_on)
);

CREATE TABLE public.invoice_items (
    invoice_item_id bigint PRIMARY KEY,
    invoice_id bigint NOT NULL,
    line_number integer NOT NULL,
    description varchar(500) NOT NULL,
    quantity numeric(14,3) NOT NULL DEFAULT 1,
    unit_price numeric(18,4) NOT NULL DEFAULT 0,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    line_total numeric(18,2) NOT NULL DEFAULT 0,
    item_metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT invoice_items_invoice_fk
        FOREIGN KEY (invoice_id) REFERENCES public.invoices (invoice_id),
    CONSTRAINT invoice_items_line_unique
        UNIQUE (invoice_id, line_number),
    CONSTRAINT invoice_items_quantity_check
        CHECK (quantity > 0),
    CONSTRAINT invoice_items_unit_price_check
        CHECK (unit_price >= 0),
    CONSTRAINT invoice_items_tax_rate_check
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT invoice_items_description_check
        CHECK (length(btrim(description)) > 0)
);

CREATE TABLE public.audit_events (
    event_id bigint PRIMARY KEY,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actor_identifier varchar(180),
    event_type varchar(80) NOT NULL,
    entity_type varchar(80) NOT NULL,
    entity_identifier varchar(180),
    request_identifier varchar(120),
    source_ip text,
    event_success boolean NOT NULL DEFAULT true,
    event_payload jsonb NOT NULL DEFAULT '{}'::jsonb,
    previous_payload jsonb,
    searchable_text text,
    CONSTRAINT audit_events_type_check
        CHECK (length(btrim(event_type)) > 0 AND length(btrim(entity_type)) > 0)
);

CREATE INDEX customers_department_status_idx
    ON public.customers (department_id, status);

CREATE INDEX customers_email_lower_idx
    ON public.customers (lower(email_address));

CREATE INDEX projects_customer_status_idx
    ON public.projects (customer_id, project_status);

CREATE INDEX projects_department_dates_idx
    ON public.projects (department_id, start_date, target_date);

CREATE INDEX project_members_member_idx
    ON public.project_members (member_identifier, member_role);

CREATE INDEX invoices_customer_status_idx
    ON public.invoices (customer_id, invoice_status);

CREATE INDEX invoices_due_date_idx
    ON public.invoices (due_on)
    WHERE invoice_status IN ('issued', 'partially_paid');

CREATE INDEX invoice_items_invoice_idx
    ON public.invoice_items (invoice_id, line_number);

CREATE INDEX audit_events_entity_idx
    ON public.audit_events (entity_type, entity_identifier, occurred_at DESC);

CREATE INDEX audit_events_payload_gin_idx
    ON public.audit_events USING gin (event_payload);

CREATE VIEW public.v_customer_activity AS
SELECT
    c.customer_id,
    c.external_reference,
    c.display_name,
    c.status AS customer_status,
    d.department_name,
    count(DISTINCT p.project_id) AS project_count,
    count(DISTINCT i.invoice_id) AS invoice_count,
    coalesce(sum(i.total_amount), 0)::numeric(18,2) AS invoiced_amount,
    max(i.issued_on) AS latest_invoice_date
FROM public.customers AS c
JOIN public.departments AS d
    ON d.department_id = c.department_id
LEFT JOIN public.projects AS p
    ON p.customer_id = c.customer_id
LEFT JOIN public.invoices AS i
    ON i.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.external_reference,
    c.display_name,
    c.status,
    d.department_name;

CREATE VIEW public.v_project_summary AS
SELECT
    p.project_id,
    p.project_code,
    p.project_name,
    p.project_status,
    c.display_name AS customer_name,
    d.department_name,
    p.estimated_hours,
    p.actual_hours,
    round(
        CASE
            WHEN p.estimated_hours = 0 THEN 0
            ELSE p.actual_hours * 100 / p.estimated_hours
        END,
        2
    ) AS completion_ratio,
    count(pm.member_identifier) AS member_count,
    coalesce(sum(i.total_amount), 0)::numeric(18,2) AS project_invoice_total
FROM public.projects AS p
JOIN public.customers AS c
    ON c.customer_id = p.customer_id
JOIN public.departments AS d
    ON d.department_id = p.department_id
LEFT JOIN public.project_members AS pm
    ON pm.project_id = p.project_id
LEFT JOIN public.invoices AS i
    ON i.project_id = p.project_id
GROUP BY
    p.project_id,
    p.project_code,
    p.project_name,
    p.project_status,
    c.display_name,
    d.department_name,
    p.estimated_hours,
    p.actual_hours;

GRANT USAGE ON SCHEMA public TO application_user;
GRANT USAGE ON SCHEMA public TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON public.customers TO application_user;
GRANT SELECT, INSERT, UPDATE ON public.projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON public.project_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON public.invoices TO application_user;
GRANT SELECT, INSERT, UPDATE ON public.invoice_items TO application_user;
GRANT INSERT ON public.audit_events TO application_user;
GRANT SELECT ON public.departments TO application_user;
GRANT SELECT ON public.application_settings TO application_user;
GRANT SELECT ON public.v_customer_activity TO application_user;
GRANT SELECT ON public.v_project_summary TO application_user;
GRANT SELECT ON public.departments TO reporting_user;
GRANT SELECT ON public.customers TO reporting_user;
GRANT SELECT ON public.projects TO reporting_user;
GRANT SELECT ON public.project_members TO reporting_user;
GRANT SELECT ON public.invoices TO reporting_user;
GRANT SELECT ON public.invoice_items TO reporting_user;
GRANT SELECT ON public.audit_events TO reporting_user;
GRANT SELECT ON public.application_settings TO reporting_user;
GRANT SELECT ON public.v_customer_activity TO reporting_user;
GRANT SELECT ON public.v_project_summary TO reporting_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_owner;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_owner;
GRANT SELECT ON public.v_customer_activity TO reporting_user;
GRANT SELECT ON public.v_project_summary TO reporting_user;
REVOKE INSERT, UPDATE, DELETE ON public.departments FROM application_user;
REVOKE INSERT, UPDATE, DELETE ON public.application_settings FROM application_user;
REVOKE INSERT, UPDATE, DELETE ON public.audit_events FROM reporting_user;
REVOKE INSERT, UPDATE, DELETE ON public.customers FROM reporting_user;
REVOKE INSERT, UPDATE, DELETE ON public.projects FROM reporting_user;
REVOKE INSERT, UPDATE, DELETE ON public.invoices FROM reporting_user;