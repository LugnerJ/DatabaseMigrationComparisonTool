DROP VIEW IF EXISTS project_activity_summary;
DROP VIEW IF EXISTS customer_account_overview;
DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS invoice_line_items;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS customer_contacts;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS application_settings;
DROP ROLE IF EXISTS migration_app;
DROP ROLE IF EXISTS reporting_reader;
DROP ROLE IF EXISTS support_operator;

CREATE ROLE migration_app
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE reporting_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE support_operator
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE TABLE application_settings (
    setting_id integer PRIMARY KEY,
    setting_key text NOT NULL UNIQUE,
    setting_value text NOT NULL,
    description text NOT NULL DEFAULT '',
    is_secret boolean NOT NULL DEFAULT false,
    is_enabled boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT application_settings_key_valid
        CHECK (
            length(btrim(setting_key)) BETWEEN 2 AND 120
            AND setting_key = lower(setting_key)
            AND setting_key !~ '[[:space:]]'
        ),
    CONSTRAINT application_settings_value_valid
        CHECK (length(setting_value) <= 4000)
);

CREATE TABLE departments (
    department_id serial PRIMARY KEY,
    department_code varchar(20) NOT NULL UNIQUE,
    department_name varchar(150) NOT NULL,
    manager_name varchar(180),
    annual_budget numeric(14,2) NOT NULL DEFAULT 0.00,
    active_since date NOT NULL DEFAULT CURRENT_DATE,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT departments_code_valid
        CHECK (
            department_code = upper(department_code)
            AND department_code ~ '^[A-Z][A-Z0-9_-]{1,19}$'
        ),
    CONSTRAINT departments_name_valid
        CHECK (
            length(btrim(department_name)) BETWEEN 2 AND 150
        ),
    CONSTRAINT departments_budget_valid
        CHECK (
            annual_budget BETWEEN 0.00 AND 999999999999.99
        )
);

CREATE TABLE customers (
    customer_id bigserial PRIMARY KEY,
    external_reference varchar(80) NOT NULL UNIQUE,
    legal_name varchar(220) NOT NULL,
    display_name varchar(220) NOT NULL,
    customer_type varchar(30) NOT NULL DEFAULT 'business',
    industry varchar(100),
    tax_identifier varchar(80),
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    credit_limit numeric(14,2) NOT NULL DEFAULT 0.00,
    account_status varchar(20) NOT NULL DEFAULT 'prospect',
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_reference_valid
        CHECK (
            length(btrim(external_reference)) BETWEEN 3 AND 80
            AND external_reference !~ '[[:space:]]'
        ),
    CONSTRAINT customers_name_valid
        CHECK (
            length(btrim(legal_name)) >= 2
            AND length(btrim(display_name)) >= 2
        ),
    CONSTRAINT customers_type_valid
        CHECK (
            customer_type IN ('business', 'individual', 'nonprofit', 'government')
        ),
    CONSTRAINT customers_currency_valid
        CHECK (preferred_currency ~ '^[A-Z]{3}$'),
    CONSTRAINT customers_credit_limit_valid
        CHECK (credit_limit BETWEEN 0.00 AND 999999999999.99),
    CONSTRAINT customers_status_valid
        CHECK (account_status IN ('prospect', 'active', 'suspended', 'closed'))
);

CREATE TABLE customer_contacts (
    contact_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customers(customer_id),
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    job_title varchar(160),
    email_address varchar(320) NOT NULL,
    phone_number varchar(40),
    is_primary boolean NOT NULL DEFAULT false,
    receives_invoices boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_contacts_email_valid
        CHECK (
            email_address = lower(email_address)
            AND email_address ~ '^[^[:space:]@]+@[^[:space:]@]+\.[^[:space:]@]+$'
        ),
    CONSTRAINT customer_contacts_name_valid
        CHECK (
            length(btrim(first_name)) BETWEEN 1 AND 100
            AND length(btrim(last_name)) BETWEEN 1 AND 100
        )
);

CREATE TABLE projects (
    project_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customers(customer_id),
    department_id integer NOT NULL REFERENCES departments(department_id),
    project_code varchar(40) NOT NULL UNIQUE,
    project_name varchar(220) NOT NULL,
    project_description text NOT NULL DEFAULT '',
    project_status varchar(20) NOT NULL DEFAULT 'planned',
    start_date date NOT NULL,
    target_end_date date,
    actual_end_date date,
    estimated_hours numeric(12,2) NOT NULL DEFAULT 0.00,
    hourly_rate numeric(12,2) NOT NULL DEFAULT 0.00,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT projects_code_valid
        CHECK (
            project_code ~ '^[A-Z0-9][A-Z0-9_-]{2,39}$'
            AND project_code = upper(project_code)
        ),
    CONSTRAINT projects_status_valid
        CHECK (
            project_status IN ('planned', 'active', 'paused', 'completed', 'cancelled')
        ),
    CONSTRAINT projects_dates_valid
        CHECK (
            target_end_date IS NULL OR target_end_date >= start_date
        ),
    CONSTRAINT projects_actual_date_valid
        CHECK (
            actual_end_date IS NULL OR actual_end_date >= start_date
        ),
    CONSTRAINT projects_estimate_valid
        CHECK (
            estimated_hours BETWEEN 0.00 AND 9999999999.99
            AND hourly_rate BETWEEN 0.00 AND 9999999999.99
        )
);

CREATE TABLE project_members (
    project_id bigint NOT NULL REFERENCES projects(project_id),
    member_name varchar(180) NOT NULL,
    member_email varchar(320) NOT NULL,
    member_role varchar(80) NOT NULL,
    allocation_percent numeric(5,2) NOT NULL DEFAULT 100.00,
    joined_on date NOT NULL DEFAULT CURRENT_DATE,
    left_on date,
    is_billable boolean NOT NULL DEFAULT true,
    PRIMARY KEY (project_id, member_email),
    CONSTRAINT project_members_email_valid
        CHECK (
            member_email = lower(member_email)
            AND member_email ~ '^[^[:space:]@]+@[^[:space:]@]+\.[^[:space:]@]+$'
        ),
    CONSTRAINT project_members_allocation_valid
        CHECK (allocation_percent > 0.00 AND allocation_percent <= 100.00),
    CONSTRAINT project_members_dates_valid
        CHECK (left_on IS NULL OR left_on >= joined_on)
);

CREATE TABLE invoices (
    invoice_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customers(customer_id),
    project_id bigint REFERENCES projects(project_id),
    invoice_number varchar(40) NOT NULL UNIQUE,
    invoice_date date NOT NULL DEFAULT CURRENT_DATE,
    due_date date NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    amount_paid numeric(14,2) NOT NULL DEFAULT 0.00,
    invoice_status varchar(20) NOT NULL DEFAULT 'draft',
    notes text NOT NULL DEFAULT '',
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_number_valid
        CHECK (invoice_number ~ '^[A-Z0-9][A-Z0-9_-]{2,39}$'),
    CONSTRAINT invoices_due_date_valid
        CHECK (due_date >= invoice_date),
    CONSTRAINT invoices_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT invoices_amounts_valid
        CHECK (
            subtotal >= 0.00
            AND tax_amount >= 0.00
            AND total_amount = subtotal + tax_amount
            AND amount_paid BETWEEN 0.00 AND total_amount
        ),
    CONSTRAINT invoices_status_valid
        CHECK (
            invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void', 'overdue')
        )
);

CREATE TABLE invoice_line_items (
    line_item_id bigserial PRIMARY KEY,
    invoice_id bigint NOT NULL REFERENCES invoices(invoice_id),
    line_number integer NOT NULL,
    item_description varchar(500) NOT NULL,
    quantity numeric(12,3) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_rate numeric(6,3) NOT NULL DEFAULT 0.000,
    line_total numeric(14,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_line_items_unique_number
        UNIQUE (invoice_id, line_number),
    CONSTRAINT invoice_line_items_number_valid
        CHECK (line_number BETWEEN 1 AND 999999),
    CONSTRAINT invoice_line_items_description_valid
        CHECK (length(btrim(item_description)) BETWEEN 1 AND 500),
    CONSTRAINT invoice_line_items_quantity_valid
        CHECK (quantity > 0.000 AND quantity <= 999999999.999),
    CONSTRAINT invoice_line_items_price_valid
        CHECK (unit_price BETWEEN 0.00 AND 999999999999.99),
    CONSTRAINT invoice_line_items_tax_valid
        CHECK (tax_rate BETWEEN 0.000 AND 100.000),
    CONSTRAINT invoice_line_items_total_valid
        CHECK (
            discount_amount >= 0.00
            AND line_total = round(
                (quantity * unit_price)
                - discount_amount
                + (((quantity * unit_price) - discount_amount) * tax_rate / 100.000),
                2
            )
            AND line_total >= 0.00
        )
);

CREATE TABLE audit_events (
    audit_event_id bigserial PRIMARY KEY,
    event_timestamp timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actor_name varchar(180) NOT NULL,
    event_category varchar(60) NOT NULL,
    event_action varchar(80) NOT NULL,
    entity_name varchar(120) NOT NULL,
    entity_identifier varchar(120),
    event_description text NOT NULL,
    source_ip_address text,
    severity varchar(20) NOT NULL DEFAULT 'info',
    CONSTRAINT audit_events_severity_valid
        CHECK (
            severity IN ('debug', 'info', 'notice', 'warning', 'error', 'critical')
        ),
    CONSTRAINT audit_events_category_valid
        CHECK (length(btrim(event_category)) BETWEEN 2 AND 60),
    CONSTRAINT audit_events_description_valid
        CHECK (length(btrim(event_description)) BETWEEN 1 AND 10000)
);

CREATE INDEX customers_account_status_idx
    ON customers (account_status, created_at DESC);

CREATE INDEX customer_contacts_customer_idx
    ON customer_contacts (customer_id, is_primary DESC, last_name, first_name);

CREATE INDEX projects_customer_status_idx
    ON projects (customer_id, project_status, start_date DESC);

CREATE INDEX project_members_project_role_idx
    ON project_members (project_id, member_role, member_name);

CREATE INDEX invoices_customer_status_date_idx
    ON invoices (customer_id, invoice_status, invoice_date DESC);

CREATE INDEX invoices_due_date_idx
    ON invoices (due_date, invoice_status);

CREATE INDEX invoice_line_items_invoice_idx
    ON invoice_line_items (invoice_id, line_number);

CREATE INDEX audit_events_entity_time_idx
    ON audit_events (entity_name, entity_identifier, event_timestamp DESC);

CREATE VIEW customer_account_overview AS
SELECT
    c.customer_id,
    c.external_reference,
    c.legal_name,
    c.display_name,
    c.account_status,
    count(DISTINCT p.project_id) AS project_count,
    count(DISTINCT i.invoice_id) AS invoice_count,
    coalesce(sum(i.total_amount), 0.00) AS invoiced_amount,
    coalesce(sum(i.amount_paid), 0.00) AS paid_amount,
    coalesce(sum(i.total_amount - i.amount_paid), 0.00) AS outstanding_amount,
    max(i.invoice_date) AS latest_invoice_date
FROM customers AS c
LEFT JOIN projects AS p
    ON p.customer_id = c.customer_id
LEFT JOIN invoices AS i
    ON i.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.external_reference,
    c.legal_name,
    c.display_name,
    c.account_status;

CREATE VIEW project_activity_summary AS
SELECT
    p.project_id,
    p.project_code,
    p.project_name,
    p.project_status,
    c.display_name AS customer_name,
    d.department_name,
    count(DISTINCT pm.member_email) AS member_count,
    coalesce(sum(i.total_amount), 0.00) AS project_invoice_total,
    coalesce(sum(i.amount_paid), 0.00) AS project_amount_paid,
    coalesce(sum(i.total_amount - i.amount_paid), 0.00) AS project_balance
FROM projects AS p
JOIN customers AS c
    ON c.customer_id = p.customer_id
JOIN departments AS d
    ON d.department_id = p.department_id
LEFT JOIN project_members AS pm
    ON pm.project_id = p.project_id
LEFT JOIN invoices AS i
    ON i.project_id = p.project_id
GROUP BY
    p.project_id,
    p.project_code,
    p.project_name,
    p.project_status,
    c.display_name,
    d.department_name;

GRANT USAGE ON SCHEMA public TO migration_app;
GRANT USAGE ON SCHEMA public TO reporting_reader;
GRANT USAGE ON SCHEMA public TO support_operator;

GRANT SELECT, INSERT, UPDATE ON application_settings TO migration_app;
GRANT SELECT, INSERT, UPDATE ON departments TO migration_app;
GRANT SELECT, INSERT, UPDATE ON customers TO migration_app;
GRANT SELECT, INSERT, UPDATE ON customer_contacts TO migration_app;
GRANT SELECT, INSERT, UPDATE ON projects TO migration_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO migration_app;
GRANT SELECT, INSERT, UPDATE ON invoices TO migration_app;
GRANT SELECT, INSERT, UPDATE ON invoice_line_items TO migration_app;
GRANT INSERT ON audit_events TO migration_app;

GRANT SELECT ON customer_account_overview TO reporting_reader;
GRANT SELECT ON project_activity_summary TO reporting_reader;
GRANT SELECT ON customers, departments, projects, invoices TO reporting_reader;

GRANT SELECT ON customers, customer_contacts, projects, project_members, invoices TO support_operator;
GRANT INSERT ON audit_events TO support_operator;

GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO migration_app;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO migration_app;
GRANT USAGE, SELECT ON SEQUENCE customer_contacts_contact_id_seq TO migration_app;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO migration_app;
GRANT USAGE, SELECT ON SEQUENCE invoices_invoice_id_seq TO migration_app;
GRANT USAGE, SELECT ON SEQUENCE invoice_line_items_line_item_id_seq TO migration_app;
GRANT USAGE, SELECT ON SEQUENCE audit_events_audit_event_id_seq TO migration_app;
GRANT USAGE, SELECT ON SEQUENCE audit_events_audit_event_id_seq TO support_operator;

REVOKE ALL ON application_settings FROM reporting_reader;
REVOKE ALL ON audit_events FROM reporting_reader;
REVOKE INSERT, UPDATE, DELETE ON customers FROM reporting_reader;
REVOKE INSERT, UPDATE, DELETE ON projects FROM reporting_reader;
REVOKE INSERT, UPDATE, DELETE ON invoices FROM reporting_reader;