DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS invoice_lines;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS customer_contacts;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS app_users;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organizations;
DROP INDEX IF EXISTS idx_audit_events_actor_created;
DROP INDEX IF EXISTS idx_invoice_lines_invoice_product;
DROP INDEX IF EXISTS idx_invoices_customer_status;
DROP INDEX IF EXISTS idx_project_members_user_project;
DROP INDEX IF EXISTS idx_projects_organization_status;
DROP INDEX IF EXISTS idx_customer_contacts_customer_email;
DROP INDEX IF EXISTS idx_app_users_department_email;
DROP INDEX IF EXISTS idx_organizations_external_key;
DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS migration_owner;
CREATE ROLE migration_owner
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT;
CREATE ROLE application_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;
CREATE ROLE reporting_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;
CREATE TABLE organizations (
    organization_id bigint PRIMARY KEY,
    external_key varchar(120) NOT NULL,
    legal_name varchar(240) NOT NULL,
    display_name varchar(180) NOT NULL,
    industry_code varchar(32),
    country_code char(2) NOT NULL,
    timezone_name varchar(80) NOT NULL DEFAULT 'UTC',
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamp with time zone NOT NULL DEFAULT now(),
    updated_at timestamp with time zone NOT NULL DEFAULT now(),
    CONSTRAINT organizations_external_key_unique UNIQUE (external_key),
    CONSTRAINT organizations_country_code_length CHECK (length(country_code) = 2),
    CONSTRAINT organizations_name_nonempty CHECK (length(btrim(legal_name)) > 0)
);
CREATE TABLE departments (
    department_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL,
    department_code varchar(40) NOT NULL,
    department_name varchar(160) NOT NULL,
    manager_label varchar(180),
    cost_center varchar(40),
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamp with time zone NOT NULL DEFAULT now(),
    CONSTRAINT departments_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT departments_organization_code_unique
        UNIQUE (organization_id, department_code),
    CONSTRAINT departments_name_nonempty
        CHECK (length(btrim(department_name)) > 0)
);
CREATE TABLE app_users (
    user_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL,
    department_id bigint,
    username varchar(120) NOT NULL,
    email varchar(320) NOT NULL,
    display_name varchar(180) NOT NULL,
    password_digest text NOT NULL,
    locale_code varchar(16) NOT NULL DEFAULT 'en-US',
    is_verified boolean NOT NULL DEFAULT false,
    is_active boolean NOT NULL DEFAULT true,
    last_login_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT now(),
    updated_at timestamp with time zone NOT NULL DEFAULT now(),
    CONSTRAINT app_users_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT app_users_department_fk
        FOREIGN KEY (department_id)
        REFERENCES departments (department_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT app_users_username_unique UNIQUE (username),
    CONSTRAINT app_users_email_unique UNIQUE (email),
    CONSTRAINT app_users_email_format CHECK (position('@' in email) > 1),
    CONSTRAINT app_users_password_nonempty CHECK (length(password_digest) > 0)
);
CREATE TABLE customers (
    customer_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL,
    customer_number varchar(60) NOT NULL,
    legal_name varchar(240) NOT NULL,
    trading_name varchar(240),
    tax_identifier varchar(80),
    billing_email varchar(320),
    phone_number varchar(64),
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    credit_limit numeric(18,2) NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamp with time zone NOT NULL DEFAULT now(),
    updated_at timestamp with time zone NOT NULL DEFAULT now(),
    CONSTRAINT customers_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT customers_number_unique
        UNIQUE (organization_id, customer_number),
    CONSTRAINT customers_credit_limit_nonnegative
        CHECK (credit_limit >= 0),
    CONSTRAINT customers_currency_length
        CHECK (length(preferred_currency) = 3)
);
CREATE TABLE customer_contacts (
    contact_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    job_title varchar(160),
    email varchar(320) NOT NULL,
    phone_number varchar(64),
    is_primary boolean NOT NULL DEFAULT false,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamp with time zone NOT NULL DEFAULT now(),
    CONSTRAINT customer_contacts_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT customer_contacts_email_unique
        UNIQUE (customer_id, email),
    CONSTRAINT customer_contacts_email_format
        CHECK (position('@' in email) > 1)
);
CREATE TABLE projects (
    project_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL,
    customer_id bigint,
    project_code varchar(80) NOT NULL,
    project_name varchar(240) NOT NULL,
    project_status varchar(32) NOT NULL DEFAULT 'planned',
    start_date date,
    end_date date,
    budget_amount numeric(20,2) NOT NULL DEFAULT 0,
    billing_rate numeric(18,2) NOT NULL DEFAULT 0,
    created_by bigint NOT NULL,
    created_at timestamp with time zone NOT NULL DEFAULT now(),
    updated_at timestamp with time zone NOT NULL DEFAULT now(),
    CONSTRAINT projects_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT projects_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT projects_created_by_fk
        FOREIGN KEY (created_by)
        REFERENCES app_users (user_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT projects_code_unique
        UNIQUE (organization_id, project_code),
    CONSTRAINT projects_status_valid
        CHECK (project_status IN ('planned', 'active', 'paused', 'completed', 'cancelled')),
    CONSTRAINT projects_date_range_valid
        CHECK (end_date IS NULL OR start_date IS NULL OR end_date >= start_date),
    CONSTRAINT projects_budget_nonnegative
        CHECK (budget_amount >= 0),
    CONSTRAINT projects_rate_nonnegative
        CHECK (billing_rate >= 0)
);
CREATE TABLE project_members (
    project_id bigint NOT NULL,
    user_id bigint NOT NULL,
    member_role varchar(80) NOT NULL DEFAULT 'member',
    allocation_percent numeric(5,2) NOT NULL DEFAULT 100,
    joined_at timestamp with time zone NOT NULL DEFAULT now(),
    left_at timestamp with time zone,
    PRIMARY KEY (project_id, user_id),
    CONSTRAINT project_members_project_fk
        FOREIGN KEY (project_id)
        REFERENCES projects (project_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT project_members_user_fk
        FOREIGN KEY (user_id)
        REFERENCES app_users (user_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT project_members_allocation_valid
        CHECK (allocation_percent > 0 AND allocation_percent <= 100),
    CONSTRAINT project_members_date_valid
        CHECK (left_at IS NULL OR left_at >= joined_at)
);
CREATE TABLE invoices (
    invoice_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    invoice_number varchar(80) NOT NULL,
    invoice_status varchar(32) NOT NULL DEFAULT 'draft',
    issue_date date NOT NULL DEFAULT current_date,
    due_date date,
    subtotal_amount numeric(20,2) NOT NULL DEFAULT 0,
    tax_amount numeric(20,2) NOT NULL DEFAULT 0,
    total_amount numeric(20,2) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    notes text,
    created_by bigint NOT NULL,
    created_at timestamp with time zone NOT NULL DEFAULT now(),
    updated_at timestamp with time zone NOT NULL DEFAULT now(),
    CONSTRAINT invoices_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT invoices_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT invoices_created_by_fk
        FOREIGN KEY (created_by)
        REFERENCES app_users (user_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT invoices_number_unique
        UNIQUE (organization_id, invoice_number),
    CONSTRAINT invoices_status_valid
        CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void')),
    CONSTRAINT invoices_due_date_valid
        CHECK (due_date IS NULL OR due_date >= issue_date),
    CONSTRAINT invoices_amounts_nonnegative
        CHECK (subtotal_amount >= 0 AND tax_amount >= 0 AND total_amount >= 0),
    CONSTRAINT invoices_total_consistent
        CHECK (total_amount = subtotal_amount + tax_amount),
    CONSTRAINT invoices_currency_length
        CHECK (length(currency_code) = 3)
);
CREATE TABLE invoice_lines (
    invoice_line_id bigint PRIMARY KEY,
    invoice_id bigint NOT NULL,
    line_number integer NOT NULL,
    product_code varchar(100),
    description varchar(500) NOT NULL,
    quantity numeric(18,4) NOT NULL,
    unit_price numeric(20,4) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    line_total numeric(20,2) NOT NULL,
    created_at timestamp with time zone NOT NULL DEFAULT now(),
    CONSTRAINT invoice_lines_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES invoices (invoice_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT invoice_lines_number_unique
        UNIQUE (invoice_id, line_number),
    CONSTRAINT invoice_lines_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT invoice_lines_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT invoice_lines_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT invoice_lines_total_nonnegative
        CHECK (line_total >= 0)
);
CREATE TABLE audit_events (
    audit_event_id bigint PRIMARY KEY,
    organization_id bigint,
    actor_user_id bigint,
    event_type varchar(100) NOT NULL,
    entity_name varchar(120) NOT NULL,
    entity_identifier varchar(180),
    event_summary varchar(500) NOT NULL,
    event_details text,
    request_identifier varchar(120),
    occurred_at timestamp with time zone NOT NULL DEFAULT now(),
    CONSTRAINT audit_events_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT audit_events_actor_fk
        FOREIGN KEY (actor_user_id)
        REFERENCES app_users (user_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT audit_events_summary_nonempty
        CHECK (length(btrim(event_summary)) > 0)
);
CREATE INDEX idx_organizations_external_key
    ON organizations (external_key);
CREATE INDEX idx_app_users_department_email
    ON app_users (department_id, lower(email));
CREATE INDEX idx_customer_contacts_customer_email
    ON customer_contacts (customer_id, lower(email));
CREATE INDEX idx_projects_organization_status
    ON projects (organization_id, project_status, start_date);
CREATE INDEX idx_project_members_user_project
    ON project_members (user_id, project_id);
CREATE INDEX idx_invoices_customer_status
    ON invoices (customer_id, invoice_status, due_date);
CREATE INDEX idx_invoice_lines_invoice_product
    ON invoice_lines (invoice_id, product_code);
CREATE INDEX idx_audit_events_actor_created
    ON audit_events (actor_user_id, occurred_at DESC);
GRANT USAGE ON SCHEMA public TO application_user;
GRANT USAGE ON SCHEMA public TO reporting_user;
GRANT SELECT, INSERT, UPDATE, DELETE
    ON organizations, departments, app_users, customers, customer_contacts,
       projects, project_members, invoices, invoice_lines, audit_events
    TO application_user;
GRANT SELECT
    ON organizations, departments, app_users, customers, customer_contacts,
       projects, project_members, invoices, invoice_lines, audit_events
    TO reporting_user;
GRANT USAGE, SELECT
    ON ALL SEQUENCES IN SCHEMA public
    TO application_user;
GRANT SELECT
    ON ALL SEQUENCES IN SCHEMA public
    TO reporting_user;
GRANT ALL PRIVILEGES
    ON organizations, departments, app_users, customers, customer_contacts,
       projects, project_members, invoices, invoice_lines, audit_events
    TO migration_owner;
GRANT migration_owner TO application_user;
REVOKE INSERT, UPDATE, DELETE
    ON audit_events
    FROM reporting_user;
REVOKE UPDATE, DELETE
    ON organizations, departments, customers, customer_contacts,
       projects, project_members, invoices, invoice_lines
    FROM reporting_user;