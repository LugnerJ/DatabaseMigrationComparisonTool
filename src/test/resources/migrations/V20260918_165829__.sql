DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS invoice_lines;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS addresses;
DROP TABLE IF EXISTS customer_contacts;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS migration_users;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE app_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE TABLE migration_users
(
    user_id BIGSERIAL PRIMARY KEY,
    external_reference VARCHAR(128) NOT NULL,
    email_address VARCHAR(320) NOT NULL,
    display_name VARCHAR(200) NOT NULL,
    account_status VARCHAR(24) NOT NULL DEFAULT 'active',
    preferred_locale VARCHAR(16) NOT NULL DEFAULT 'en-US',
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_users_external_reference_unique
        UNIQUE (external_reference),
    CONSTRAINT migration_users_email_address_unique
        UNIQUE (email_address),
    CONSTRAINT migration_users_status_valid
        CHECK (account_status IN ('active', 'inactive', 'suspended')),
    CONSTRAINT migration_users_email_length_valid
        CHECK (char_length(trim(email_address)) BETWEEN 5 AND 320),
    CONSTRAINT migration_users_display_name_valid
        CHECK (char_length(trim(display_name)) BETWEEN 1 AND 200)
);

CREATE TABLE customers
(
    customer_id BIGSERIAL PRIMARY KEY,
    customer_code VARCHAR(40) NOT NULL,
    legal_name VARCHAR(240) NOT NULL,
    trading_name VARCHAR(240),
    tax_identifier VARCHAR(80),
    customer_status VARCHAR(24) NOT NULL DEFAULT 'prospect',
    credit_limit NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    created_by BIGINT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_customer_code_unique
        UNIQUE (customer_code),
    CONSTRAINT customers_created_by_fkey
        FOREIGN KEY (created_by) REFERENCES migration_users (user_id),
    CONSTRAINT customers_status_valid
        CHECK (customer_status IN ('prospect', 'active', 'inactive', 'blocked')),
    CONSTRAINT customers_credit_limit_valid
        CHECK (credit_limit >= 0),
    CONSTRAINT customers_currency_code_valid
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE customer_contacts
(
    contact_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    first_name VARCHAR(120) NOT NULL,
    last_name VARCHAR(120) NOT NULL,
    job_title VARCHAR(160),
    email_address VARCHAR(320),
    telephone_number VARCHAR(40),
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_contacts_customer_fkey
        FOREIGN KEY (customer_id) REFERENCES customers (customer_id),
    CONSTRAINT customer_contacts_name_valid
        CHECK (
            char_length(trim(first_name)) BETWEEN 1 AND 120
            AND char_length(trim(last_name)) BETWEEN 1 AND 120
        ),
    CONSTRAINT customer_contacts_email_valid
        CHECK (
            email_address IS NULL
            OR email_address ~ '^[^[:space:]@]+@[^[:space:]@]+\.[^[:space:]@]+$'
        )
);

CREATE TABLE addresses
(
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    address_type VARCHAR(24) NOT NULL,
    address_line_one VARCHAR(240) NOT NULL,
    address_line_two VARCHAR(240),
    city_name VARCHAR(120) NOT NULL,
    region_name VARCHAR(120),
    postal_code VARCHAR(32) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_default BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT addresses_customer_fkey
        FOREIGN KEY (customer_id) REFERENCES customers (customer_id),
    CONSTRAINT addresses_type_valid
        CHECK (address_type IN ('billing', 'shipping', 'registered', 'other')),
    CONSTRAINT addresses_country_code_valid
        CHECK (country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT addresses_required_fields_valid
        CHECK (
            char_length(trim(address_line_one)) > 0
            AND char_length(trim(city_name)) > 0
            AND char_length(trim(postal_code)) > 0
        )
);

CREATE TABLE projects
(
    project_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    project_code VARCHAR(48) NOT NULL,
    project_name VARCHAR(240) NOT NULL,
    project_description TEXT,
    project_status VARCHAR(24) NOT NULL DEFAULT 'planned',
    start_date DATE,
    target_end_date DATE,
    actual_end_date DATE,
    budget_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    project_currency CHAR(3) NOT NULL DEFAULT 'USD',
    project_manager_id BIGINT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT projects_customer_fkey
        FOREIGN KEY (customer_id) REFERENCES customers (customer_id),
    CONSTRAINT projects_manager_fkey
        FOREIGN KEY (project_manager_id) REFERENCES migration_users (user_id),
    CONSTRAINT projects_customer_code_unique
        UNIQUE (customer_id, project_code),
    CONSTRAINT projects_status_valid
        CHECK (project_status IN ('planned', 'active', 'paused', 'completed', 'cancelled')),
    CONSTRAINT projects_budget_valid
        CHECK (budget_amount >= 0),
    CONSTRAINT projects_dates_valid
        CHECK (
            target_end_date IS NULL
            OR start_date IS NULL
            OR target_end_date >= start_date
        ),
    CONSTRAINT projects_actual_end_valid
        CHECK (
            actual_end_date IS NULL
            OR start_date IS NULL
            OR actual_end_date >= start_date
        ),
    CONSTRAINT projects_currency_valid
        CHECK (project_currency ~ '^[A-Z]{3}$')
);

CREATE TABLE project_members
(
    project_id BIGINT NOT NULL,
    user_id BIGINT NOT NULL,
    member_role VARCHAR(40) NOT NULL,
    allocation_percent NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    joined_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    left_at TIMESTAMPTZ,
    PRIMARY KEY (project_id, user_id),
    CONSTRAINT project_members_project_fkey
        FOREIGN KEY (project_id) REFERENCES projects (project_id),
    CONSTRAINT project_members_user_fkey
        FOREIGN KEY (user_id) REFERENCES migration_users (user_id),
    CONSTRAINT project_members_role_valid
        CHECK (char_length(trim(member_role)) BETWEEN 2 AND 40),
    CONSTRAINT project_members_allocation_valid
        CHECK (allocation_percent > 0 AND allocation_percent <= 100),
    CONSTRAINT project_members_dates_valid
        CHECK (left_at IS NULL OR left_at >= joined_at)
);

CREATE TABLE invoices
(
    invoice_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    project_id BIGINT,
    invoice_number VARCHAR(64) NOT NULL,
    invoice_status VARCHAR(24) NOT NULL DEFAULT 'draft',
    issue_date DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date DATE NOT NULL,
    subtotal_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    amount_paid NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    notes TEXT,
    created_by BIGINT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_customer_fkey
        FOREIGN KEY (customer_id) REFERENCES customers (customer_id),
    CONSTRAINT invoices_project_fkey
        FOREIGN KEY (project_id) REFERENCES projects (project_id),
    CONSTRAINT invoices_created_by_fkey
        FOREIGN KEY (created_by) REFERENCES migration_users (user_id),
    CONSTRAINT invoices_invoice_number_unique
        UNIQUE (invoice_number),
    CONSTRAINT invoices_status_valid
        CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void', 'overdue')),
    CONSTRAINT invoices_dates_valid
        CHECK (due_date >= issue_date),
    CONSTRAINT invoices_amounts_nonnegative
        CHECK (
            subtotal_amount >= 0
            AND tax_amount >= 0
            AND discount_amount >= 0
            AND total_amount >= 0
            AND amount_paid >= 0
        ),
    CONSTRAINT invoices_total_consistent
        CHECK (
            total_amount = subtotal_amount + tax_amount - discount_amount
            AND amount_paid <= total_amount
        ),
    CONSTRAINT invoices_currency_code_valid
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE invoice_lines
(
    invoice_line_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL,
    line_number INTEGER NOT NULL,
    description VARCHAR(500) NOT NULL,
    quantity NUMERIC(18,4) NOT NULL,
    unit_price NUMERIC(18,4) NOT NULL,
    tax_rate NUMERIC(7,4) NOT NULL DEFAULT 0.0000,
    discount_rate NUMERIC(7,4) NOT NULL DEFAULT 0.0000,
    line_amount NUMERIC(18,2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_lines_invoice_fkey
        FOREIGN KEY (invoice_id) REFERENCES invoices (invoice_id),
    CONSTRAINT invoice_lines_invoice_number_unique
        UNIQUE (invoice_id, line_number),
    CONSTRAINT invoice_lines_line_number_valid
        CHECK (line_number > 0),
    CONSTRAINT invoice_lines_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT invoice_lines_unit_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT invoice_lines_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT invoice_lines_discount_rate_valid
        CHECK (discount_rate >= 0 AND discount_rate <= 100),
    CONSTRAINT invoice_lines_amount_valid
        CHECK (line_amount >= 0),
    CONSTRAINT invoice_lines_description_valid
        CHECK (char_length(trim(description)) BETWEEN 1 AND 500)
);

CREATE TABLE audit_events
(
    audit_event_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT,
    customer_id BIGINT,
    project_id BIGINT,
    event_type VARCHAR(80) NOT NULL,
    entity_type VARCHAR(80) NOT NULL,
    entity_identifier VARCHAR(128) NOT NULL,
    event_message TEXT NOT NULL,
    event_payload TEXT,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    source_application VARCHAR(120) NOT NULL DEFAULT 'migration',
    CONSTRAINT audit_events_user_fkey
        FOREIGN KEY (user_id) REFERENCES migration_users (user_id),
    CONSTRAINT audit_events_customer_fkey
        FOREIGN KEY (customer_id) REFERENCES customers (customer_id),
    CONSTRAINT audit_events_project_fkey
        FOREIGN KEY (project_id) REFERENCES projects (project_id),
    CONSTRAINT audit_events_event_type_valid
        CHECK (char_length(trim(event_type)) BETWEEN 1 AND 80),
    CONSTRAINT audit_events_entity_type_valid
        CHECK (char_length(trim(entity_type)) BETWEEN 1 AND 80),
    CONSTRAINT audit_events_identifier_valid
        CHECK (char_length(trim(entity_identifier)) BETWEEN 1 AND 128),
    CONSTRAINT audit_events_message_valid
        CHECK (char_length(trim(event_message)) BETWEEN 1 AND 10000)
);

CREATE INDEX migration_users_status_idx
    ON migration_users (account_status);

CREATE INDEX customers_status_idx
    ON customers (customer_status);

CREATE INDEX customer_contacts_customer_idx
    ON customer_contacts (customer_id);

CREATE INDEX addresses_customer_type_idx
    ON addresses (customer_id, address_type);

CREATE INDEX projects_customer_status_idx
    ON projects (customer_id, project_status);

CREATE INDEX projects_manager_idx
    ON projects (project_manager_id);

CREATE INDEX project_members_user_idx
    ON project_members (user_id);

CREATE INDEX invoices_customer_date_idx
    ON invoices (customer_id, issue_date DESC);

CREATE INDEX invoices_project_status_idx
    ON invoices (project_id, invoice_status);

CREATE INDEX invoice_lines_invoice_idx
    ON invoice_lines (invoice_id);

CREATE INDEX audit_events_occurred_at_idx
    ON audit_events (occurred_at DESC);

CREATE INDEX audit_events_entity_idx
    ON audit_events (entity_type, entity_identifier);

REVOKE ALL ON TABLE migration_users FROM PUBLIC;
REVOKE ALL ON TABLE customers FROM PUBLIC;
REVOKE ALL ON TABLE customer_contacts FROM PUBLIC;
REVOKE ALL ON TABLE addresses FROM PUBLIC;
REVOKE ALL ON TABLE projects FROM PUBLIC;
REVOKE ALL ON TABLE project_members FROM PUBLIC;
REVOKE ALL ON TABLE invoices FROM PUBLIC;
REVOKE ALL ON TABLE invoice_lines FROM PUBLIC;
REVOKE ALL ON TABLE audit_events FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_owner;
GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;

GRANT ALL PRIVILEGES ON TABLE migration_users TO app_owner;
GRANT ALL PRIVILEGES ON TABLE customers TO app_owner;
GRANT ALL PRIVILEGES ON TABLE customer_contacts TO app_owner;
GRANT ALL PRIVILEGES ON TABLE addresses TO app_owner;
GRANT ALL PRIVILEGES ON TABLE projects TO app_owner;
GRANT ALL PRIVILEGES ON TABLE project_members TO app_owner;
GRANT ALL PRIVILEGES ON TABLE invoices TO app_owner;
GRANT ALL PRIVILEGES ON TABLE invoice_lines TO app_owner;
GRANT ALL PRIVILEGES ON TABLE audit_events TO app_owner;

GRANT SELECT ON TABLE migration_users TO app_reader;
GRANT SELECT ON TABLE customers TO app_reader;
GRANT SELECT ON TABLE customer_contacts TO app_reader;
GRANT SELECT ON TABLE addresses TO app_reader;
GRANT SELECT ON TABLE projects TO app_reader;
GRANT SELECT ON TABLE project_members TO app_reader;
GRANT SELECT ON TABLE invoices TO app_reader;
GRANT SELECT ON TABLE invoice_lines TO app_reader;
GRANT SELECT ON TABLE audit_events TO app_reader;

GRANT SELECT, INSERT, UPDATE ON TABLE migration_users TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE customers TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_contacts TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE addresses TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE invoices TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE invoice_lines TO app_writer;
GRANT SELECT, INSERT ON TABLE audit_events TO app_writer;

GRANT USAGE, SELECT ON SEQUENCE migration_users_user_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE customer_contacts_contact_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE addresses_address_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE invoices_invoice_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE invoice_lines_invoice_line_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE audit_events_audit_event_id_seq TO app_owner;

GRANT USAGE, SELECT ON SEQUENCE migration_users_user_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE customer_contacts_contact_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE addresses_address_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE invoices_invoice_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE invoice_lines_invoice_line_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE audit_events_audit_event_id_seq TO app_writer;

GRANT app_reader TO app_writer;
GRANT app_owner TO app_writer;