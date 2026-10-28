DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS invoice_line;
DROP TABLE IF EXISTS invoice;
DROP TABLE IF EXISTS project_member;
DROP TABLE IF EXISTS project;
DROP TABLE IF EXISTS customer_contact;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS application_setting;
DROP TABLE IF EXISTS account_user;

DROP ROLE IF EXISTS app_reporting;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;

CREATE ROLE app_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE app_reporting
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE TABLE account_user (
    user_id bigint PRIMARY KEY,
    external_identifier text NOT NULL UNIQUE,
    email_address text NOT NULL UNIQUE,
    display_name text NOT NULL,
    password_digest text NOT NULL,
    is_active boolean NOT NULL DEFAULT true,
    last_login_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_by text NOT NULL,
    updated_by text NOT NULL,
    CONSTRAINT account_user_email_format_chk
        CHECK (position('@' IN email_address) > 1),
    CONSTRAINT account_user_display_name_length_chk
        CHECK (char_length(display_name) BETWEEN 1 AND 200)
);

CREATE TABLE application_setting (
    setting_id bigint PRIMARY KEY,
    setting_key text NOT NULL UNIQUE,
    setting_value text NOT NULL,
    value_type text NOT NULL,
    is_secret boolean NOT NULL DEFAULT false,
    description text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT application_setting_value_type_chk
        CHECK (value_type IN ('text', 'integer', 'decimal', 'boolean', 'timestamp')),
    CONSTRAINT application_setting_key_length_chk
        CHECK (char_length(setting_key) BETWEEN 1 AND 150)
);

CREATE TABLE customer (
    customer_id bigint PRIMARY KEY,
    customer_number text NOT NULL UNIQUE,
    legal_name text NOT NULL,
    trading_name text,
    tax_identifier text UNIQUE,
    industry_code text,
    status text NOT NULL DEFAULT 'prospect',
    credit_limit numeric(18,2) NOT NULL DEFAULT 0,
    registered_at date,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_by_user_id bigint NOT NULL,
    updated_by_user_id bigint NOT NULL,
    CONSTRAINT customer_status_chk
        CHECK (status IN ('prospect', 'active', 'suspended', 'closed')),
    CONSTRAINT customer_credit_limit_chk
        CHECK (credit_limit >= 0),
    CONSTRAINT customer_created_by_fk
        FOREIGN KEY (created_by_user_id) REFERENCES account_user (user_id),
    CONSTRAINT customer_updated_by_fk
        FOREIGN KEY (updated_by_user_id) REFERENCES account_user (user_id)
);

CREATE TABLE customer_contact (
    contact_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    contact_type text NOT NULL,
    contact_value text NOT NULL,
    contact_name text,
    is_primary boolean NOT NULL DEFAULT false,
    verified_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_contact_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customer (customer_id),
    CONSTRAINT customer_contact_type_chk
        CHECK (contact_type IN ('email', 'phone', 'mobile', 'website', 'other')),
    CONSTRAINT customer_contact_value_length_chk
        CHECK (char_length(contact_value) BETWEEN 1 AND 500),
    CONSTRAINT customer_contact_primary_name_chk
        CHECK (is_primary = false OR contact_name IS NOT NULL)
);

CREATE TABLE project (
    project_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    project_code text NOT NULL UNIQUE,
    project_name text NOT NULL,
    project_description text,
    lifecycle_status text NOT NULL DEFAULT 'planned',
    budget_amount numeric(18,2) NOT NULL DEFAULT 0,
    start_date date,
    target_end_date date,
    actual_end_date date,
    project_manager_id bigint,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_by_user_id bigint NOT NULL,
    updated_by_user_id bigint NOT NULL,
    CONSTRAINT project_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customer (customer_id),
    CONSTRAINT project_manager_fk
        FOREIGN KEY (project_manager_id) REFERENCES account_user (user_id),
    CONSTRAINT project_created_by_fk
        FOREIGN KEY (created_by_user_id) REFERENCES account_user (user_id),
    CONSTRAINT project_updated_by_fk
        FOREIGN KEY (updated_by_user_id) REFERENCES account_user (user_id),
    CONSTRAINT project_status_chk
        CHECK (lifecycle_status IN ('planned', 'active', 'paused', 'completed', 'cancelled')),
    CONSTRAINT project_budget_chk
        CHECK (budget_amount >= 0),
    CONSTRAINT project_date_order_chk
        CHECK (target_end_date IS NULL OR start_date IS NULL OR target_end_date >= start_date),
    CONSTRAINT project_actual_date_chk
        CHECK (actual_end_date IS NULL OR start_date IS NULL OR actual_end_date >= start_date)
);

CREATE TABLE project_member (
    project_id bigint NOT NULL,
    user_id bigint NOT NULL,
    member_role text NOT NULL,
    allocation_percent numeric(5,2) NOT NULL DEFAULT 100,
    joined_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    left_at timestamptz,
    is_billable boolean NOT NULL DEFAULT true,
    PRIMARY KEY (project_id, user_id),
    CONSTRAINT project_member_project_fk
        FOREIGN KEY (project_id) REFERENCES project (project_id),
    CONSTRAINT project_member_user_fk
        FOREIGN KEY (user_id) REFERENCES account_user (user_id),
    CONSTRAINT project_member_allocation_chk
        CHECK (allocation_percent > 0 AND allocation_percent <= 100),
    CONSTRAINT project_member_date_chk
        CHECK (left_at IS NULL OR left_at >= joined_at),
    CONSTRAINT project_member_role_chk
        CHECK (char_length(member_role) BETWEEN 1 AND 100)
);

CREATE TABLE invoice (
    invoice_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    project_id bigint,
    invoice_number text NOT NULL UNIQUE,
    invoice_status text NOT NULL DEFAULT 'draft',
    issued_on date,
    due_on date,
    currency_code varchar(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    paid_amount numeric(18,2) NOT NULL DEFAULT 0,
    notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_by_user_id bigint NOT NULL,
    updated_by_user_id bigint NOT NULL,
    CONSTRAINT invoice_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customer (customer_id),
    CONSTRAINT invoice_project_fk
        FOREIGN KEY (project_id) REFERENCES project (project_id),
    CONSTRAINT invoice_created_by_fk
        FOREIGN KEY (created_by_user_id) REFERENCES account_user (user_id),
    CONSTRAINT invoice_updated_by_fk
        FOREIGN KEY (updated_by_user_id) REFERENCES account_user (user_id),
    CONSTRAINT invoice_status_chk
        CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void')),
    CONSTRAINT invoice_currency_chk
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT invoice_amounts_chk
        CHECK (
            subtotal_amount >= 0
            AND tax_amount >= 0
            AND total_amount >= 0
            AND paid_amount >= 0
            AND total_amount = subtotal_amount + tax_amount
            AND paid_amount <= total_amount
        ),
    CONSTRAINT invoice_due_date_chk
        CHECK (due_on IS NULL OR issued_on IS NULL OR due_on >= issued_on)
);

CREATE TABLE invoice_line (
    invoice_line_id bigint PRIMARY KEY,
    invoice_id bigint NOT NULL,
    line_number integer NOT NULL,
    description text NOT NULL,
    quantity numeric(18,4) NOT NULL DEFAULT 1,
    unit_price numeric(18,4) NOT NULL DEFAULT 0,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    line_subtotal numeric(18,2) NOT NULL DEFAULT 0,
    line_tax numeric(18,2) NOT NULL DEFAULT 0,
    line_total numeric(18,2) NOT NULL DEFAULT 0,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_line_invoice_fk
        FOREIGN KEY (invoice_id) REFERENCES invoice (invoice_id),
    CONSTRAINT invoice_line_unique_number
        UNIQUE (invoice_id, line_number),
    CONSTRAINT invoice_line_number_chk
        CHECK (line_number > 0),
    CONSTRAINT invoice_line_quantity_chk
        CHECK (quantity > 0),
    CONSTRAINT invoice_line_prices_chk
        CHECK (unit_price >= 0 AND tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT invoice_line_totals_chk
        CHECK (line_subtotal >= 0 AND line_tax >= 0 AND line_total = line_subtotal + line_tax)
);

CREATE TABLE audit_event (
    audit_event_id bigint PRIMARY KEY,
    event_identifier uuid NOT NULL UNIQUE,
    event_type text NOT NULL,
    entity_name text NOT NULL,
    entity_identifier text NOT NULL,
    actor_user_id bigint,
    event_timestamp timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    source_application text NOT NULL,
    source_ip_address text,
    request_identifier text,
    previous_value text,
    new_value text,
    event_metadata text,
    CONSTRAINT audit_event_actor_fk
        FOREIGN KEY (actor_user_id) REFERENCES account_user (user_id),
    CONSTRAINT audit_event_type_chk
        CHECK (event_type IN ('create', 'update', 'delete', 'login', 'logout', 'export', 'permission_change')),
    CONSTRAINT audit_event_entity_name_chk
        CHECK (char_length(entity_name) BETWEEN 1 AND 150),
    CONSTRAINT audit_event_source_chk
        CHECK (char_length(source_application) BETWEEN 1 AND 150)
);

CREATE UNIQUE INDEX customer_contact_primary_unique_idx
    ON customer_contact (customer_id)
    WHERE is_primary = true;

CREATE INDEX customer_status_created_idx
    ON customer (status, created_at DESC);

CREATE INDEX project_customer_status_idx
    ON project (customer_id, lifecycle_status, target_end_date);

CREATE INDEX project_member_user_idx
    ON project_member (user_id, is_billable);

CREATE INDEX invoice_customer_status_due_idx
    ON invoice (customer_id, invoice_status, due_on);

CREATE INDEX invoice_project_idx
    ON invoice (project_id);

CREATE INDEX invoice_line_invoice_idx
    ON invoice_line (invoice_id, line_number);

CREATE INDEX audit_event_entity_time_idx
    ON audit_event (entity_name, entity_identifier, event_timestamp DESC);

REVOKE ALL ON TABLE account_user FROM PUBLIC;
REVOKE ALL ON TABLE application_setting FROM PUBLIC;
REVOKE ALL ON TABLE customer FROM PUBLIC;
REVOKE ALL ON TABLE customer_contact FROM PUBLIC;
REVOKE ALL ON TABLE project FROM PUBLIC;
REVOKE ALL ON TABLE project_member FROM PUBLIC;
REVOKE ALL ON TABLE invoice FROM PUBLIC;
REVOKE ALL ON TABLE invoice_line FROM PUBLIC;
REVOKE ALL ON TABLE audit_event FROM PUBLIC;

GRANT SELECT ON TABLE customer TO app_reader;
GRANT SELECT ON TABLE customer_contact TO app_reader;
GRANT SELECT ON TABLE project TO app_reader;
GRANT SELECT ON TABLE project_member TO app_reader;
GRANT SELECT ON TABLE invoice TO app_reader;
GRANT SELECT ON TABLE invoice_line TO app_reader;
GRANT SELECT ON TABLE audit_event TO app_reader;

GRANT SELECT, INSERT, UPDATE ON TABLE customer TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_contact TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE project TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_member TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE invoice TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE invoice_line TO app_writer;
GRANT INSERT ON TABLE audit_event TO app_writer;

GRANT SELECT ON TABLE customer TO app_reporting;
GRANT SELECT ON TABLE project TO app_reporting;
GRANT SELECT ON TABLE invoice TO app_reporting;
GRANT SELECT ON TABLE invoice_line TO app_reporting;
GRANT SELECT ON TABLE audit_event TO app_reporting;

GRANT SELECT, UPDATE ON TABLE application_setting TO app_writer;
GRANT SELECT ON TABLE application_setting TO app_reporting;

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_reporting;

GRANT app_reader TO app_reporting;

REVOKE INSERT, UPDATE, DELETE ON TABLE account_user FROM app_reader;
REVOKE INSERT, UPDATE, DELETE ON TABLE application_setting FROM app_reader;
REVOKE INSERT, UPDATE, DELETE ON TABLE audit_event FROM app_reader;
REVOKE INSERT, UPDATE, DELETE ON TABLE customer FROM app_reporting;
REVOKE INSERT, UPDATE, DELETE ON TABLE project FROM app_reporting;
REVOKE INSERT, UPDATE, DELETE ON TABLE invoice FROM app_reporting;
REVOKE INSERT, UPDATE, DELETE ON TABLE invoice_line FROM app_reporting;