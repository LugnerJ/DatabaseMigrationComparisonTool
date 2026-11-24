DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS invoice_line;
DROP TABLE IF EXISTS invoice;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS app_user;
DROP TABLE IF EXISTS organization;

DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS application_readonly;

CREATE ROLE application_readonly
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

CREATE TABLE organization (
    organization_id BIGSERIAL PRIMARY KEY,
    organization_code VARCHAR(40) NOT NULL,
    organization_name VARCHAR(200) NOT NULL,
    legal_name VARCHAR(300),
    industry VARCHAR(120),
    tax_identifier VARCHAR(80),
    billing_email VARCHAR(320),
    active BOOLEAN NOT NULL DEFAULT TRUE,
    metadata JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organization_code_unique UNIQUE (organization_code),
    CONSTRAINT organization_name_unique UNIQUE (organization_name),
    CONSTRAINT organization_email_valid CHECK (
        billing_email IS NULL
        OR billing_email ~ '^[A-Za-z0-9.!#$%&''*+/=?^_`{|}~-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$'
    )
);

CREATE TABLE app_user (
    user_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    external_identifier VARCHAR(160),
    username VARCHAR(120) NOT NULL,
    email VARCHAR(320) NOT NULL,
    display_name VARCHAR(240) NOT NULL,
    password_digest VARCHAR(500),
    user_status VARCHAR(30) NOT NULL DEFAULT 'active',
    last_login_at TIMESTAMPTZ,
    preferences JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT app_user_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organization (organization_id),
    CONSTRAINT app_user_username_unique UNIQUE (username),
    CONSTRAINT app_user_email_unique UNIQUE (email),
    CONSTRAINT app_user_external_identifier_unique UNIQUE (external_identifier),
    CONSTRAINT app_user_status_valid CHECK (
        user_status IN ('pending', 'active', 'suspended', 'disabled')
    ),
    CONSTRAINT app_user_email_valid CHECK (
        email ~ '^[A-Za-z0-9.!#$%&''*+/=?^_`{|}~-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$'
    )
);

CREATE TABLE customer (
    customer_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    customer_number VARCHAR(60) NOT NULL,
    legal_name VARCHAR(300) NOT NULL,
    trading_name VARCHAR(300),
    contact_email VARCHAR(320),
    contact_phone VARCHAR(80),
    credit_limit NUMERIC(18,2) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    customer_status VARCHAR(30) NOT NULL DEFAULT 'active',
    attributes JSON,
    created_by BIGINT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organization (organization_id),
    CONSTRAINT customer_created_by_fk
        FOREIGN KEY (created_by)
        REFERENCES app_user (user_id),
    CONSTRAINT customer_number_unique_per_organization
        UNIQUE (organization_id, customer_number),
    CONSTRAINT customer_credit_limit_valid CHECK (credit_limit >= 0),
    CONSTRAINT customer_status_valid CHECK (
        customer_status IN ('prospect', 'active', 'inactive', 'blocked')
    ),
    CONSTRAINT customer_currency_valid CHECK (
        currency_code ~ '^[A-Z]{3}$'
    )
);

CREATE TABLE customer_address (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    address_type VARCHAR(30) NOT NULL,
    address_line_1 VARCHAR(240) NOT NULL,
    address_line_2 VARCHAR(240),
    city VARCHAR(120) NOT NULL,
    region VARCHAR(120),
    postal_code VARCHAR(40),
    country_code CHAR(2) NOT NULL,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_address_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customer (customer_id),
    CONSTRAINT customer_address_type_valid CHECK (
        address_type IN ('billing', 'shipping', 'registered', 'other')
    ),
    CONSTRAINT customer_address_country_valid CHECK (
        country_code ~ '^[A-Z]{2}$'
    ),
    CONSTRAINT customer_address_primary_unique
        UNIQUE (customer_id, address_type, is_primary)
);

CREATE TABLE product (
    product_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    sku VARCHAR(100) NOT NULL,
    product_name VARCHAR(300) NOT NULL,
    description TEXT,
    product_category VARCHAR(120),
    unit_price NUMERIC(18,4) NOT NULL,
    tax_rate NUMERIC(7,4) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    inventory_quantity NUMERIC(18,4) NOT NULL DEFAULT 0,
    reorder_level NUMERIC(18,4) NOT NULL DEFAULT 0,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    attributes JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organization (organization_id),
    CONSTRAINT product_sku_unique_per_organization
        UNIQUE (organization_id, sku),
    CONSTRAINT product_unit_price_valid CHECK (unit_price >= 0),
    CONSTRAINT product_tax_rate_valid CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT product_inventory_quantity_valid CHECK (inventory_quantity >= 0),
    CONSTRAINT product_reorder_level_valid CHECK (reorder_level >= 0),
    CONSTRAINT product_currency_valid CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE invoice (
    invoice_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    customer_id BIGINT NOT NULL,
    invoice_number VARCHAR(80) NOT NULL,
    invoice_status VARCHAR(30) NOT NULL DEFAULT 'draft',
    issue_date DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date DATE,
    subtotal NUMERIC(18,2) NOT NULL DEFAULT 0,
    tax_total NUMERIC(18,2) NOT NULL DEFAULT 0,
    discount_total NUMERIC(18,2) NOT NULL DEFAULT 0,
    grand_total NUMERIC(18,2) NOT NULL DEFAULT 0,
    amount_paid NUMERIC(18,2) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    notes TEXT,
    created_by BIGINT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organization (organization_id),
    CONSTRAINT invoice_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customer (customer_id),
    CONSTRAINT invoice_created_by_fk
        FOREIGN KEY (created_by)
        REFERENCES app_user (user_id),
    CONSTRAINT invoice_number_unique_per_organization
        UNIQUE (organization_id, invoice_number),
    CONSTRAINT invoice_status_valid CHECK (
        invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void', 'overdue')
    ),
    CONSTRAINT invoice_due_date_valid CHECK (
        due_date IS NULL OR due_date >= issue_date
    ),
    CONSTRAINT invoice_subtotal_valid CHECK (subtotal >= 0),
    CONSTRAINT invoice_tax_total_valid CHECK (tax_total >= 0),
    CONSTRAINT invoice_discount_total_valid CHECK (discount_total >= 0),
    CONSTRAINT invoice_grand_total_valid CHECK (grand_total >= 0),
    CONSTRAINT invoice_amount_paid_valid CHECK (
        amount_paid >= 0 AND amount_paid <= grand_total
    ),
    CONSTRAINT invoice_currency_valid CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE invoice_line (
    invoice_line_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL,
    product_id BIGINT,
    line_number INTEGER NOT NULL,
    description VARCHAR(500) NOT NULL,
    quantity NUMERIC(18,4) NOT NULL,
    unit_price NUMERIC(18,4) NOT NULL,
    discount_rate NUMERIC(7,4) NOT NULL DEFAULT 0,
    tax_rate NUMERIC(7,4) NOT NULL DEFAULT 0,
    line_subtotal NUMERIC(18,2) NOT NULL,
    line_tax NUMERIC(18,2) NOT NULL DEFAULT 0,
    line_total NUMERIC(18,2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_line_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES invoice (invoice_id),
    CONSTRAINT invoice_line_product_fk
        FOREIGN KEY (product_id)
        REFERENCES product (product_id),
    CONSTRAINT invoice_line_number_unique
        UNIQUE (invoice_id, line_number),
    CONSTRAINT invoice_line_number_valid CHECK (line_number > 0),
    CONSTRAINT invoice_line_quantity_valid CHECK (quantity > 0),
    CONSTRAINT invoice_line_unit_price_valid CHECK (unit_price >= 0),
    CONSTRAINT invoice_line_discount_rate_valid CHECK (
        discount_rate >= 0 AND discount_rate <= 100
    ),
    CONSTRAINT invoice_line_tax_rate_valid CHECK (
        tax_rate >= 0 AND tax_rate <= 100
    ),
    CONSTRAINT invoice_line_subtotal_valid CHECK (line_subtotal >= 0),
    CONSTRAINT invoice_line_tax_valid CHECK (line_tax >= 0),
    CONSTRAINT invoice_line_total_valid CHECK (line_total >= 0)
);

CREATE TABLE audit_event (
    audit_event_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT,
    actor_user_id BIGINT,
    entity_type VARCHAR(100) NOT NULL,
    entity_identifier VARCHAR(200) NOT NULL,
    event_action VARCHAR(80) NOT NULL,
    event_timestamp TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    source_application VARCHAR(160),
    request_identifier VARCHAR(160),
    before_state JSON,
    after_state JSON,
    event_metadata JSON,
    CONSTRAINT audit_event_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organization (organization_id),
    CONSTRAINT audit_event_actor_fk
        FOREIGN KEY (actor_user_id)
        REFERENCES app_user (user_id),
    CONSTRAINT audit_event_action_valid CHECK (
        event_action IN (
            'create',
            'read',
            'update',
            'delete',
            'login',
            'logout',
            'export',
            'approve',
            'reject'
        )
    )
);

CREATE INDEX app_user_organization_status_idx
    ON app_user (organization_id, user_status);

CREATE INDEX customer_organization_status_idx
    ON customer (organization_id, customer_status);

CREATE INDEX customer_address_customer_type_idx
    ON customer_address (customer_id, address_type);

CREATE INDEX product_organization_category_idx
    ON product (organization_id, product_category);

CREATE INDEX invoice_customer_status_date_idx
    ON invoice (customer_id, invoice_status, issue_date);

CREATE INDEX invoice_due_date_idx
    ON invoice (due_date);

CREATE INDEX invoice_line_product_idx
    ON invoice_line (product_id);

CREATE INDEX audit_event_entity_timestamp_idx
    ON audit_event (entity_type, entity_identifier, event_timestamp);

CREATE INDEX audit_event_organization_timestamp_idx
    ON audit_event (organization_id, event_timestamp);

REVOKE ALL ON TABLE organization FROM PUBLIC;
REVOKE ALL ON TABLE app_user FROM PUBLIC;
REVOKE ALL ON TABLE customer FROM PUBLIC;
REVOKE ALL ON TABLE customer_address FROM PUBLIC;
REVOKE ALL ON TABLE product FROM PUBLIC;
REVOKE ALL ON TABLE invoice FROM PUBLIC;
REVOKE ALL ON TABLE invoice_line FROM PUBLIC;
REVOKE ALL ON TABLE audit_event FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO application_readonly;
GRANT USAGE ON SCHEMA public TO application_user;
GRANT USAGE ON SCHEMA public TO reporting_user;

GRANT SELECT ON TABLE organization TO application_readonly;
GRANT SELECT ON TABLE app_user TO application_readonly;
GRANT SELECT ON TABLE customer TO application_readonly;
GRANT SELECT ON TABLE customer_address TO application_readonly;
GRANT SELECT ON TABLE product TO application_readonly;
GRANT SELECT ON TABLE invoice TO application_readonly;
GRANT SELECT ON TABLE invoice_line TO application_readonly;
GRANT SELECT ON TABLE audit_event TO application_readonly;

GRANT SELECT, INSERT, UPDATE ON TABLE organization TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE app_user TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE customer TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_address TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE product TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE invoice TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE invoice_line TO application_user;
GRANT SELECT, INSERT ON TABLE audit_event TO application_user;

GRANT SELECT ON TABLE organization TO reporting_user;
GRANT SELECT ON TABLE customer TO reporting_user;
GRANT SELECT ON TABLE customer_address TO reporting_user;
GRANT SELECT ON TABLE product TO reporting_user;
GRANT SELECT ON TABLE invoice TO reporting_user;
GRANT SELECT ON TABLE invoice_line TO reporting_user;
GRANT SELECT ON TABLE audit_event TO reporting_user;

GRANT USAGE, SELECT ON SEQUENCE organization_organization_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE app_user_user_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE customer_customer_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE customer_address_address_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE product_product_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE invoice_invoice_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE invoice_line_invoice_line_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE audit_event_audit_event_id_seq TO application_user;

GRANT application_readonly TO reporting_user;
GRANT application_readonly TO application_user;

REVOKE INSERT, UPDATE, DELETE ON TABLE audit_event FROM reporting_user;
REVOKE INSERT, UPDATE, DELETE ON TABLE audit_event FROM application_readonly;

ALTER TABLE organization OWNER TO application_user;
ALTER TABLE app_user OWNER TO application_user;
ALTER TABLE customer OWNER TO application_user;
ALTER TABLE customer_address OWNER TO application_user;
ALTER TABLE product OWNER TO application_user;
ALTER TABLE invoice OWNER TO application_user;
ALTER TABLE invoice_line OWNER TO application_user;
ALTER TABLE audit_event OWNER TO application_user;