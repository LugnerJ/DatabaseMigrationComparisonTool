DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS invoice_line;
DROP TABLE IF EXISTS invoice;
DROP TABLE IF EXISTS product_tag;
DROP TABLE IF EXISTS tag;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS application_setting;
DROP TABLE IF EXISTS organization;

DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner NOLOGIN;
CREATE ROLE app_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organization (
    organization_id bigserial PRIMARY KEY,
    organization_code varchar(40) NOT NULL UNIQUE,
    organization_name varchar(255) NOT NULL,
    legal_name varchar(255),
    industry varchar(120),
    established_on date,
    active boolean NOT NULL DEFAULT true,
    annual_revenue numeric(18,2),
    employee_count integer,
    metadata json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer (
    customer_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL
        REFERENCES organization(organization_id)
        ON DELETE CASCADE,
    external_reference varchar(120) NOT NULL,
    first_name varchar(120) NOT NULL,
    middle_name varchar(120),
    last_name varchar(120) NOT NULL,
    email varchar(320) NOT NULL,
    phone varchar(40),
    date_of_birth date,
    customer_status varchar(30) NOT NULL DEFAULT 'active',
    credit_limit numeric(18,2) NOT NULL DEFAULT 0.00,
    preferred_language varchar(20) NOT NULL DEFAULT 'en',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    attributes json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, external_reference),
    UNIQUE (organization_id, email)
);

CREATE TABLE customer_address (
    address_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL
        REFERENCES customer(customer_id)
        ON DELETE CASCADE,
    address_type varchar(30) NOT NULL,
    recipient_name varchar(255),
    address_line_one varchar(255) NOT NULL,
    address_line_two varchar(255),
    city varchar(120) NOT NULL,
    state_or_province varchar(120),
    postal_code varchar(40) NOT NULL,
    country_code varchar(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    valid_from date NOT NULL DEFAULT CURRENT_DATE,
    valid_until date,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product (
    product_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL
        REFERENCES organization(organization_id)
        ON DELETE CASCADE,
    sku varchar(100) NOT NULL,
    product_name varchar(255) NOT NULL,
    product_description text,
    category_name varchar(150),
    unit_price numeric(18,4) NOT NULL DEFAULT 0.0000,
    cost_price numeric(18,4),
    currency_code varchar(3) NOT NULL DEFAULT 'USD',
    inventory_quantity numeric(18,4) NOT NULL DEFAULT 0.0000,
    reorder_threshold numeric(18,4) NOT NULL DEFAULT 0.0000,
    taxable boolean NOT NULL DEFAULT true,
    discontinued boolean NOT NULL DEFAULT false,
    attributes json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, sku)
);

CREATE TABLE tag (
    tag_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL
        REFERENCES organization(organization_id)
        ON DELETE CASCADE,
    tag_name varchar(100) NOT NULL,
    tag_description varchar(500),
    color_code varchar(20),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, tag_name)
);

CREATE TABLE product_tag (
    product_id bigint NOT NULL
        REFERENCES product(product_id)
        ON DELETE CASCADE,
    tag_id bigint NOT NULL
        REFERENCES tag(tag_id)
        ON DELETE CASCADE,
    assigned_by varchar(255),
    assigned_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (product_id, tag_id)
);

CREATE TABLE invoice (
    invoice_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL
        REFERENCES organization(organization_id)
        ON DELETE CASCADE,
    customer_id bigint NOT NULL
        REFERENCES customer(customer_id)
        ON DELETE RESTRICT,
    invoice_number varchar(80) NOT NULL,
    invoice_status varchar(30) NOT NULL DEFAULT 'draft',
    issue_date date NOT NULL DEFAULT CURRENT_DATE,
    due_date date,
    subtotal numeric(18,2) NOT NULL DEFAULT 0.00,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    shipping_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    amount_paid numeric(18,2) NOT NULL DEFAULT 0.00,
    currency_code varchar(3) NOT NULL DEFAULT 'USD',
    notes text,
    billing_snapshot json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, invoice_number)
);

CREATE TABLE invoice_line (
    invoice_line_id bigserial PRIMARY KEY,
    invoice_id bigint NOT NULL
        REFERENCES invoice(invoice_id)
        ON DELETE CASCADE,
    product_id bigint
        REFERENCES product(product_id)
        ON DELETE RESTRICT,
    line_number integer NOT NULL,
    description varchar(500) NOT NULL,
    quantity numeric(18,4) NOT NULL DEFAULT 1.0000,
    unit_price numeric(18,4) NOT NULL DEFAULT 0.0000,
    discount_rate numeric(8,4) NOT NULL DEFAULT 0.0000,
    tax_rate numeric(8,4) NOT NULL DEFAULT 0.0000,
    line_subtotal numeric(18,2) NOT NULL DEFAULT 0.00,
    line_tax numeric(18,2) NOT NULL DEFAULT 0.00,
    line_total numeric(18,2) NOT NULL DEFAULT 0.00,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (invoice_id, line_number)
);

CREATE TABLE audit_event (
    audit_event_id bigserial PRIMARY KEY,
    organization_id bigint
        REFERENCES organization(organization_id)
        ON DELETE CASCADE,
    actor_identifier varchar(255) NOT NULL,
    event_type varchar(100) NOT NULL,
    entity_type varchar(100) NOT NULL,
    entity_identifier varchar(255),
    event_description text NOT NULL,
    request_identifier varchar(255),
    client_address varchar(100),
    event_payload json,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE application_setting (
    setting_id bigserial PRIMARY KEY,
    organization_id bigint
        REFERENCES organization(organization_id)
        ON DELETE CASCADE,
    setting_key varchar(180) NOT NULL,
    setting_value text,
    setting_type varchar(40) NOT NULL DEFAULT 'text',
    is_secret boolean NOT NULL DEFAULT false,
    description varchar(500),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, setting_key)
);

CREATE INDEX organization_active_name_idx
    ON organization (active, organization_name);

CREATE INDEX customer_organization_status_idx
    ON customer (
        organization_id,
        customer_status,
        last_name,
        first_name
    );

CREATE INDEX customer_email_lower_idx
    ON customer (lower(email));

CREATE INDEX customer_address_customer_type_idx
    ON customer_address (customer_id, address_type, is_primary);

CREATE INDEX product_organization_category_idx
    ON product (organization_id, category_name, discontinued);

CREATE INDEX product_inventory_reorder_idx
    ON product (
        organization_id,
        inventory_quantity,
        reorder_threshold
    );

CREATE INDEX tag_organization_name_idx
    ON tag (organization_id, lower(tag_name));

CREATE INDEX invoice_customer_date_idx
    ON invoice (customer_id, issue_date DESC, invoice_status);

CREATE INDEX invoice_organization_status_due_idx
    ON invoice (organization_id, invoice_status, due_date);

CREATE INDEX invoice_line_product_idx
    ON invoice_line (product_id, invoice_id);

CREATE INDEX audit_event_entity_idx
    ON audit_event (
        entity_type,
        entity_identifier,
        occurred_at DESC
    );

CREATE INDEX audit_event_organization_type_idx
    ON audit_event (
        organization_id,
        event_type,
        occurred_at DESC
    );

CREATE INDEX application_setting_key_idx
    ON application_setting (setting_key);

REVOKE ALL ON TABLE organization FROM PUBLIC;
REVOKE ALL ON TABLE customer FROM PUBLIC;
REVOKE ALL ON TABLE customer_address FROM PUBLIC;
REVOKE ALL ON TABLE product FROM PUBLIC;
REVOKE ALL ON TABLE tag FROM PUBLIC;
REVOKE ALL ON TABLE product_tag FROM PUBLIC;
REVOKE ALL ON TABLE invoice FROM PUBLIC;
REVOKE ALL ON TABLE invoice_line FROM PUBLIC;
REVOKE ALL ON TABLE audit_event FROM PUBLIC;
REVOKE ALL ON TABLE application_setting FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_owner;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_reader;

GRANT ALL PRIVILEGES ON TABLE organization TO app_owner;
GRANT ALL PRIVILEGES ON TABLE customer TO app_owner;
GRANT ALL PRIVILEGES ON TABLE customer_address TO app_owner;
GRANT ALL PRIVILEGES ON TABLE product TO app_owner;
GRANT ALL PRIVILEGES ON TABLE tag TO app_owner;
GRANT ALL PRIVILEGES ON TABLE product_tag TO app_owner;
GRANT ALL PRIVILEGES ON TABLE invoice TO app_owner;
GRANT ALL PRIVILEGES ON TABLE invoice_line TO app_owner;
GRANT ALL PRIVILEGES ON TABLE audit_event TO app_owner;
GRANT ALL PRIVILEGES ON TABLE application_setting TO app_owner;

GRANT SELECT, INSERT, UPDATE ON TABLE organization TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE customer TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_address TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE product TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE tag TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE product_tag TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE invoice TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE invoice_line TO app_writer;
GRANT SELECT, INSERT ON TABLE audit_event TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE application_setting TO app_writer;

GRANT SELECT ON TABLE organization TO app_reader;
GRANT SELECT ON TABLE customer TO app_reader;
GRANT SELECT ON TABLE customer_address TO app_reader;
GRANT SELECT ON TABLE product TO app_reader;
GRANT SELECT ON TABLE tag TO app_reader;
GRANT SELECT ON TABLE product_tag TO app_reader;
GRANT SELECT ON TABLE invoice TO app_reader;
GRANT SELECT ON TABLE invoice_line TO app_reader;
GRANT SELECT ON TABLE audit_event TO app_reader;
GRANT SELECT ON TABLE application_setting TO app_reader;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_owner;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_reader;