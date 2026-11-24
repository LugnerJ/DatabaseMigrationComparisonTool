DROP INDEX IF EXISTS idx_audit_event_created_at;
DROP INDEX IF EXISTS idx_audit_event_actor_id;
DROP INDEX IF EXISTS idx_invoice_customer_id;
DROP INDEX IF EXISTS idx_invoice_status_due_date;
DROP INDEX IF EXISTS idx_invoice_line_invoice_id;
DROP INDEX IF EXISTS idx_payment_transaction_invoice_id;
DROP INDEX IF EXISTS idx_project_member_user_id;
DROP INDEX IF EXISTS idx_project_member_project_id;
DROP INDEX IF EXISTS idx_project_customer_id;
DROP INDEX IF EXISTS idx_customer_contact_customer_id;
DROP INDEX IF EXISTS idx_app_user_email;
DROP INDEX IF EXISTS idx_currency_rate_pair_effective_at;

DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS invoice_line;
DROP TABLE IF EXISTS invoice;
DROP TABLE IF EXISTS payment_transaction;
DROP TABLE IF EXISTS project_member;
DROP TABLE IF EXISTS project;
DROP TABLE IF EXISTS customer_contact;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS app_user;
DROP TABLE IF EXISTS currency_rate;

DROP ROLE IF EXISTS billing_readonly;
DROP ROLE IF EXISTS billing_operator;
DROP ROLE IF EXISTS billing_auditor;

CREATE ROLE billing_readonly
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE billing_operator
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE billing_auditor
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE TABLE currency_rate (
    currency_rate_id BIGSERIAL PRIMARY KEY,
    base_currency CHAR(3) NOT NULL,
    quote_currency CHAR(3) NOT NULL,
    exchange_rate NUMERIC(24,10) NOT NULL,
    effective_at TIMESTAMPTZ NOT NULL,
    source_system VARCHAR(80) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT currency_rate_currency_length
        CHECK (
            char_length(base_currency) = 3
            AND char_length(quote_currency) = 3
        ),
    CONSTRAINT currency_rate_positive_exchange_rate
        CHECK (exchange_rate > 0),
    CONSTRAINT currency_rate_distinct_currencies
        CHECK (base_currency <> quote_currency),
    CONSTRAINT currency_rate_source_not_blank
        CHECK (length(btrim(source_system)) > 0),
    CONSTRAINT currency_rate_unique_effective_pair
        UNIQUE (base_currency, quote_currency, effective_at)
);

CREATE TABLE app_user (
    app_user_id BIGSERIAL PRIMARY KEY,
    external_reference VARCHAR(120) NOT NULL,
    email VARCHAR(320) NOT NULL,
    display_name VARCHAR(200) NOT NULL,
    department VARCHAR(120),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    last_login_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT app_user_external_reference_unique
        UNIQUE (external_reference),
    CONSTRAINT app_user_email_not_blank
        CHECK (length(btrim(email)) > 3),
    CONSTRAINT app_user_display_name_not_blank
        CHECK (length(btrim(display_name)) > 0),
    CONSTRAINT app_user_login_not_before_creation
        CHECK (
            last_login_at IS NULL
            OR last_login_at >= created_at
        )
);

CREATE TABLE customer (
    customer_id BIGSERIAL PRIMARY KEY,
    customer_number VARCHAR(40) NOT NULL,
    legal_name VARCHAR(240) NOT NULL,
    trading_name VARCHAR(240),
    tax_identifier VARCHAR(80),
    billing_email VARCHAR(320),
    default_currency CHAR(3) NOT NULL DEFAULT 'USD',
    credit_limit NUMERIC(18,2) NOT NULL DEFAULT 0,
    payment_terms_days INTEGER NOT NULL DEFAULT 30,
    status VARCHAR(24) NOT NULL DEFAULT 'active',
    account_manager_id BIGINT REFERENCES app_user(app_user_id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_customer_number_unique
        UNIQUE (customer_number),
    CONSTRAINT customer_legal_name_not_blank
        CHECK (length(btrim(legal_name)) > 0),
    CONSTRAINT customer_currency_length
        CHECK (char_length(default_currency) = 3),
    CONSTRAINT customer_credit_limit_nonnegative
        CHECK (credit_limit >= 0),
    CONSTRAINT customer_payment_terms_valid
        CHECK (payment_terms_days BETWEEN 0 AND 365),
    CONSTRAINT customer_status_valid
        CHECK (
            status IN (
                'prospect',
                'active',
                'suspended',
                'closed'
            )
        )
);

CREATE TABLE customer_contact (
    customer_contact_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customer(customer_id),
    contact_name VARCHAR(200) NOT NULL,
    email VARCHAR(320),
    telephone VARCHAR(50),
    job_title VARCHAR(160),
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_contact_name_not_blank
        CHECK (length(btrim(contact_name)) > 0),
    CONSTRAINT customer_contact_email_not_blank
        CHECK (
            email IS NULL
            OR length(btrim(email)) > 3
        )
);

CREATE TABLE project (
    project_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customer(customer_id),
    project_code VARCHAR(60) NOT NULL,
    project_name VARCHAR(240) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    budget_currency CHAR(3) NOT NULL DEFAULT 'USD',
    status VARCHAR(24) NOT NULL DEFAULT 'planned',
    project_manager_id BIGINT REFERENCES app_user(app_user_id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT project_customer_code_unique
        UNIQUE (customer_id, project_code),
    CONSTRAINT project_name_not_blank
        CHECK (length(btrim(project_name)) > 0),
    CONSTRAINT project_date_range_valid
        CHECK (
            end_date IS NULL
            OR end_date >= start_date
        ),
    CONSTRAINT project_budget_nonnegative
        CHECK (budget_amount >= 0),
    CONSTRAINT project_currency_length
        CHECK (char_length(budget_currency) = 3),
    CONSTRAINT project_status_valid
        CHECK (
            status IN (
                'planned',
                'active',
                'on_hold',
                'completed',
                'cancelled'
            )
        )
);

CREATE TABLE project_member (
    project_member_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES project(project_id),
    app_user_id BIGINT NOT NULL REFERENCES app_user(app_user_id),
    member_role VARCHAR(80) NOT NULL,
    allocation_percent NUMERIC(5,2) NOT NULL DEFAULT 100,
    joined_at DATE NOT NULL DEFAULT CURRENT_DATE,
    left_at DATE,
    is_billable BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT project_member_project_user_unique
        UNIQUE (project_id, app_user_id),
    CONSTRAINT project_member_role_not_blank
        CHECK (length(btrim(member_role)) > 0),
    CONSTRAINT project_member_allocation_valid
        CHECK (
            allocation_percent > 0
            AND allocation_percent <= 100
        ),
    CONSTRAINT project_member_date_range_valid
        CHECK (
            left_at IS NULL
            OR left_at >= joined_at
        )
);

CREATE TABLE invoice (
    invoice_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customer(customer_id),
    project_id BIGINT REFERENCES project(project_id),
    invoice_number VARCHAR(60) NOT NULL,
    invoice_date DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date DATE NOT NULL,
    currency CHAR(3) NOT NULL DEFAULT 'USD',
    subtotal_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    amount_paid NUMERIC(18,2) NOT NULL DEFAULT 0,
    status VARCHAR(24) NOT NULL DEFAULT 'draft',
    notes TEXT,
    issued_by BIGINT REFERENCES app_user(app_user_id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_number_unique
        UNIQUE (invoice_number),
    CONSTRAINT invoice_due_date_valid
        CHECK (due_date >= invoice_date),
    CONSTRAINT invoice_currency_length
        CHECK (char_length(currency) = 3),
    CONSTRAINT invoice_subtotal_nonnegative
        CHECK (subtotal_amount >= 0),
    CONSTRAINT invoice_tax_nonnegative
        CHECK (tax_amount >= 0),
    CONSTRAINT invoice_discount_nonnegative
        CHECK (discount_amount >= 0),
    CONSTRAINT invoice_total_nonnegative
        CHECK (total_amount >= 0),
    CONSTRAINT invoice_amount_paid_valid
        CHECK (
            amount_paid >= 0
            AND amount_paid <= total_amount
        ),
    CONSTRAINT invoice_total_calculation_valid
        CHECK (
            total_amount =
            subtotal_amount + tax_amount - discount_amount
        ),
    CONSTRAINT invoice_status_valid
        CHECK (
            status IN (
                'draft',
                'issued',
                'partially_paid',
                'paid',
                'void',
                'overdue'
            )
        )
);

CREATE TABLE invoice_line (
    invoice_line_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL REFERENCES invoice(invoice_id),
    line_number INTEGER NOT NULL,
    description VARCHAR(500) NOT NULL,
    quantity NUMERIC(18,4) NOT NULL,
    unit_price NUMERIC(18,4) NOT NULL,
    tax_rate NUMERIC(7,4) NOT NULL DEFAULT 0,
    line_subtotal NUMERIC(18,2) NOT NULL,
    line_tax NUMERIC(18,2) NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_line_number_unique
        UNIQUE (invoice_id, line_number),
    CONSTRAINT invoice_line_description_not_blank
        CHECK (length(btrim(description)) > 0),
    CONSTRAINT invoice_line_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT invoice_line_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT invoice_line_tax_rate_valid
        CHECK (
            tax_rate >= 0
            AND tax_rate <= 100
        ),
    CONSTRAINT invoice_line_subtotal_nonnegative
        CHECK (line_subtotal >= 0),
    CONSTRAINT invoice_line_tax_nonnegative
        CHECK (line_tax >= 0)
);

CREATE TABLE payment_transaction (
    payment_transaction_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL REFERENCES invoice(invoice_id),
    transaction_reference VARCHAR(120) NOT NULL,
    transaction_type VARCHAR(24) NOT NULL,
    transaction_status VARCHAR(24) NOT NULL DEFAULT 'pending',
    amount NUMERIC(18,2) NOT NULL,
    currency CHAR(3) NOT NULL,
    processed_at TIMESTAMPTZ,
    provider_name VARCHAR(120),
    provider_response TEXT,
    created_by BIGINT REFERENCES app_user(app_user_id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transaction_reference_unique
        UNIQUE (transaction_reference),
    CONSTRAINT payment_transaction_amount_positive
        CHECK (amount > 0),
    CONSTRAINT payment_transaction_currency_length
        CHECK (char_length(currency) = 3),
    CONSTRAINT payment_transaction_type_valid
        CHECK (
            transaction_type IN (
                'card',
                'bank_transfer',
                'cash',
                'credit_note',
                'refund'
            )
        ),
    CONSTRAINT payment_transaction_status_valid
        CHECK (
            transaction_status IN (
                'pending',
                'authorized',
                'settled',
                'failed',
                'reversed'
            )
        ),
    CONSTRAINT payment_transaction_processed_at_valid
        CHECK (
            processed_at IS NULL
            OR processed_at >= created_at
        )
);

CREATE TABLE audit_event (
    audit_event_id BIGSERIAL PRIMARY KEY,
    event_uuid UUID NOT NULL DEFAULT gen_random_uuid(),
    actor_id BIGINT REFERENCES app_user(app_user_id),
    entity_type VARCHAR(100) NOT NULL,
    entity_id VARCHAR(120) NOT NULL,
    action_name VARCHAR(100) NOT NULL,
    event_severity VARCHAR(20) NOT NULL DEFAULT 'info',
    before_state TEXT,
    after_state TEXT,
    request_identifier VARCHAR(120),
    source_ip_text VARCHAR(80),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_event_uuid_unique
        UNIQUE (event_uuid),
    CONSTRAINT audit_event_entity_type_not_blank
        CHECK (length(btrim(entity_type)) > 0),
    CONSTRAINT audit_event_entity_id_not_blank
        CHECK (length(btrim(entity_id)) > 0),
    CONSTRAINT audit_event_action_not_blank
        CHECK (length(btrim(action_name)) > 0),
    CONSTRAINT audit_event_severity_valid
        CHECK (
            event_severity IN (
                'debug',
                'info',
                'warning',
                'error',
                'critical'
            )
        )
);

CREATE UNIQUE INDEX idx_app_user_email
    ON app_user (lower(email));

CREATE INDEX idx_currency_rate_pair_effective_at
    ON currency_rate (
        base_currency,
        quote_currency,
        effective_at DESC
    );

CREATE INDEX idx_customer_contact_customer_id
    ON customer_contact (customer_id, is_active);

CREATE INDEX idx_project_customer_id
    ON project (customer_id, status);

CREATE INDEX idx_project_member_project_id
    ON project_member (project_id, is_billable);

CREATE INDEX idx_project_member_user_id
    ON project_member (app_user_id, project_id);

CREATE INDEX idx_invoice_customer_id
    ON invoice (customer_id, invoice_date DESC);

CREATE INDEX idx_invoice_status_due_date
    ON invoice (status, due_date);

CREATE INDEX idx_invoice_line_invoice_id
    ON invoice_line (invoice_id, line_number);

CREATE INDEX idx_payment_transaction_invoice_id
    ON payment_transaction (
        invoice_id,
        transaction_status
    );

CREATE INDEX idx_audit_event_created_at
    ON audit_event (created_at DESC);

CREATE INDEX idx_audit_event_actor_id
    ON audit_event (actor_id, created_at DESC);

REVOKE ALL ON TABLE currency_rate FROM PUBLIC;
REVOKE ALL ON TABLE app_user FROM PUBLIC;
REVOKE ALL ON TABLE customer FROM PUBLIC;
REVOKE ALL ON TABLE customer_contact FROM PUBLIC;
REVOKE ALL ON TABLE project FROM PUBLIC;
REVOKE ALL ON TABLE project_member FROM PUBLIC;
REVOKE ALL ON TABLE invoice FROM PUBLIC;
REVOKE ALL ON TABLE invoice_line FROM PUBLIC;
REVOKE ALL ON TABLE payment_transaction FROM PUBLIC;
REVOKE ALL ON TABLE audit_event FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO billing_readonly;
GRANT USAGE ON SCHEMA public TO billing_operator;
GRANT USAGE ON SCHEMA public TO billing_auditor;

GRANT SELECT ON currency_rate TO billing_readonly;
GRANT SELECT ON app_user TO billing_readonly;
GRANT SELECT ON customer TO billing_readonly;
GRANT SELECT ON customer_contact TO billing_readonly;
GRANT SELECT ON project TO billing_readonly;
GRANT SELECT ON project_member TO billing_readonly;
GRANT SELECT ON invoice TO billing_readonly;
GRANT SELECT ON invoice_line TO billing_readonly;
GRANT SELECT ON payment_transaction TO billing_readonly;

GRANT SELECT, INSERT, UPDATE
    ON currency_rate
    TO billing_operator;

GRANT SELECT, INSERT, UPDATE
    ON app_user
    TO billing_operator;

GRANT SELECT, INSERT, UPDATE
    ON customer
    TO billing_operator;

GRANT SELECT, INSERT, UPDATE
    ON customer_contact
    TO billing_operator;

GRANT SELECT, INSERT, UPDATE
    ON project
    TO billing_operator;

GRANT SELECT, INSERT, UPDATE
    ON project_member
    TO billing_operator;

GRANT SELECT, INSERT, UPDATE
    ON invoice
    TO billing_operator;

GRANT SELECT, INSERT, UPDATE
    ON invoice_line
    TO billing_operator;

GRANT SELECT, INSERT, UPDATE
    ON payment_transaction
    TO billing_operator;

GRANT INSERT
    ON audit_event
    TO billing_operator;

GRANT SELECT ON currency_rate TO billing_auditor;
GRANT SELECT ON app_user TO billing_auditor;
GRANT SELECT ON customer TO billing_auditor;
GRANT SELECT ON customer_contact TO billing_auditor;
GRANT SELECT ON project TO billing_auditor;
GRANT SELECT ON project_member TO billing_auditor;
GRANT SELECT ON invoice TO billing_auditor;
GRANT SELECT ON invoice_line TO billing_auditor;
GRANT SELECT ON payment_transaction TO billing_auditor;
GRANT SELECT ON audit_event TO billing_auditor;

GRANT USAGE, SELECT
    ON SEQUENCE currency_rate_currency_rate_id_seq
    TO billing_operator;

GRANT USAGE, SELECT
    ON SEQUENCE app_user_app_user_id_seq
    TO billing_operator;

GRANT USAGE, SELECT
    ON SEQUENCE customer_customer_id_seq
    TO billing_operator;

GRANT USAGE, SELECT
    ON SEQUENCE customer_contact_customer_contact_id_seq
    TO billing_operator;

GRANT USAGE, SELECT
    ON SEQUENCE project_project_id_seq
    TO billing_operator;

GRANT USAGE, SELECT
    ON SEQUENCE project_member_project_member_id_seq
    TO billing_operator;

GRANT USAGE, SELECT
    ON SEQUENCE invoice_invoice_id_seq
    TO billing_operator;

GRANT USAGE, SELECT
    ON SEQUENCE invoice_line_invoice_line_id_seq
    TO billing_operator;

GRANT USAGE, SELECT
    ON SEQUENCE payment_transaction_payment_transaction_id_seq
    TO billing_operator;

GRANT USAGE, SELECT
    ON SEQUENCE audit_event_audit_event_id_seq
    TO billing_operator;

GRANT SELECT
    ON ALL TABLES IN SCHEMA public
    TO billing_auditor;

REVOKE INSERT, UPDATE, DELETE, TRUNCATE
    ON audit_event
    FROM billing_auditor;

REVOKE UPDATE, DELETE, TRUNCATE
    ON currency_rate
    FROM billing_readonly;

REVOKE UPDATE, DELETE, TRUNCATE
    ON app_user
    FROM billing_readonly;

REVOKE UPDATE, DELETE, TRUNCATE
    ON customer
    FROM billing_readonly;

REVOKE UPDATE, DELETE, TRUNCATE
    ON customer_contact
    FROM billing_readonly;

REVOKE UPDATE, DELETE, TRUNCATE
    ON project
    FROM billing_readonly;

REVOKE UPDATE, DELETE, TRUNCATE
    ON project_member
    FROM billing_readonly;

REVOKE UPDATE, DELETE, TRUNCATE
    ON invoice
    FROM billing_readonly;

REVOKE UPDATE, DELETE, TRUNCATE
    ON invoice_line
    FROM billing_readonly;

REVOKE UPDATE, DELETE, TRUNCATE
    ON payment_transaction
    FROM billing_readonly;

REVOKE UPDATE, DELETE, TRUNCATE
    ON audit_event
    FROM billing_readonly;