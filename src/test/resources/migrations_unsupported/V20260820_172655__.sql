DROP VIEW IF EXISTS migration_order_summary;
DROP VIEW IF EXISTS migration_customer_activity;
DROP FUNCTION IF EXISTS migration_order_total(bigint);
DROP TABLE IF EXISTS migration_order_items;
DROP TABLE IF EXISTS migration_orders;
DROP TABLE IF EXISTS migration_products;
DROP TABLE IF EXISTS migration_customers;
DROP TABLE IF EXISTS migration_audit_events;
DROP TABLE IF EXISTS migration_account_profiles;
DROP TABLE IF EXISTS migration_accounts;
DROP ROLE IF EXISTS migration_app_reader;
DROP ROLE IF EXISTS migration_app_writer;
DROP ROLE IF EXISTS migration_app_admin;

CREATE ROLE migration_app_reader
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT;

CREATE ROLE migration_app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE migration_app_admin
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE TABLE migration_accounts (
    account_id BIGSERIAL PRIMARY KEY,
    account_code VARCHAR(40) NOT NULL UNIQUE,
    account_name VARCHAR(160) NOT NULL,
    account_status VARCHAR(24) NOT NULL DEFAULT 'active',
    billing_email VARCHAR(320),
    metadata JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_accounts_status_rule
        CHECK (account_status IN ('active', 'suspended', 'closed'))
);

CREATE TABLE migration_account_profiles (
    profile_id BIGSERIAL PRIMARY KEY,
    account_id BIGINT NOT NULL UNIQUE,
    legal_name VARCHAR(240) NOT NULL,
    tax_identifier VARCHAR(80),
    industry_code VARCHAR(32),
    employee_count INTEGER NOT NULL DEFAULT 0,
    annual_limit NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    preferences JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_profiles_account_fk
        FOREIGN KEY (account_id)
        REFERENCES migration_accounts (account_id)
        ON DELETE RESTRICT,
    CONSTRAINT migration_profiles_employee_rule
        CHECK (employee_count >= 0),
    CONSTRAINT migration_profiles_limit_rule
        CHECK (annual_limit >= 0)
);

CREATE TABLE migration_customers (
    customer_id BIGSERIAL PRIMARY KEY,
    account_id BIGINT NOT NULL,
    external_reference VARCHAR(100) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(320) NOT NULL,
    phone_number VARCHAR(40),
    customer_status VARCHAR(24) NOT NULL DEFAULT 'prospect',
    date_of_birth DATE,
    attributes JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_customers_account_fk
        FOREIGN KEY (account_id)
        REFERENCES migration_accounts (account_id)
        ON DELETE RESTRICT,
    CONSTRAINT migration_customers_reference_unique
        UNIQUE (account_id, external_reference),
    CONSTRAINT migration_customers_status_rule
        CHECK (customer_status IN ('prospect', 'active', 'inactive', 'blocked'))
);

CREATE TABLE migration_products (
    product_id BIGSERIAL PRIMARY KEY,
    account_id BIGINT NOT NULL,
    product_code VARCHAR(64) NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    description TEXT,
    unit_price NUMERIC(18,2) NOT NULL,
    tax_rate NUMERIC(7,4) NOT NULL DEFAULT 0.0000,
    available_quantity INTEGER NOT NULL DEFAULT 0,
    product_status VARCHAR(24) NOT NULL DEFAULT 'available',
    attributes JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_products_account_fk
        FOREIGN KEY (account_id)
        REFERENCES migration_accounts (account_id)
        ON DELETE RESTRICT,
    CONSTRAINT migration_products_code_unique
        UNIQUE (account_id, product_code),
    CONSTRAINT migration_products_price_rule
        CHECK (unit_price >= 0),
    CONSTRAINT migration_products_tax_rule
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT migration_products_quantity_rule
        CHECK (available_quantity >= 0),
    CONSTRAINT migration_products_status_rule
        CHECK (product_status IN ('available', 'discontinued', 'archived'))
);

CREATE TABLE migration_orders (
    order_id BIGSERIAL PRIMARY KEY,
    account_id BIGINT NOT NULL,
    customer_id BIGINT NOT NULL,
    order_number VARCHAR(80) NOT NULL UNIQUE,
    order_status VARCHAR(24) NOT NULL DEFAULT 'draft',
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    subtotal_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    ordered_at TIMESTAMPTZ,
    fulfilled_at TIMESTAMPTZ,
    notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_orders_account_fk
        FOREIGN KEY (account_id)
        REFERENCES migration_accounts (account_id)
        ON DELETE RESTRICT,
    CONSTRAINT migration_orders_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES migration_customers (customer_id)
        ON DELETE RESTRICT,
    CONSTRAINT migration_orders_status_rule
        CHECK (order_status IN ('draft', 'submitted', 'paid', 'fulfilled', 'cancelled')),
    CONSTRAINT migration_orders_amount_rule
        CHECK (
            subtotal_amount >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND total_amount >= 0
            AND total_amount = subtotal_amount - discount_amount + tax_amount
        )
);

CREATE TABLE migration_order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    line_number INTEGER NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(18,2) NOT NULL,
    discount_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(18,2) NOT NULL,
    item_description TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_order_items_order_fk
        FOREIGN KEY (order_id)
        REFERENCES migration_orders (order_id)
        ON DELETE RESTRICT,
    CONSTRAINT migration_order_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES migration_products (product_id)
        ON DELETE RESTRICT,
    CONSTRAINT migration_order_items_line_unique
        UNIQUE (order_id, line_number),
    CONSTRAINT migration_order_items_quantity_rule
        CHECK (quantity > 0),
    CONSTRAINT migration_order_items_price_rule
        CHECK (unit_price >= 0),
    CONSTRAINT migration_order_items_discount_rule
        CHECK (discount_amount >= 0),
    CONSTRAINT migration_order_items_tax_rule
        CHECK (tax_amount >= 0),
    CONSTRAINT migration_order_items_total_rule
        CHECK (line_total = (quantity * unit_price) - discount_amount + tax_amount)
);

CREATE TABLE migration_audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    account_id BIGINT,
    actor_name VARCHAR(160) NOT NULL,
    event_type VARCHAR(80) NOT NULL,
    entity_name VARCHAR(120) NOT NULL,
    entity_identifier VARCHAR(120),
    event_payload JSON,
    request_identifier UUID,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_audit_account_fk
        FOREIGN KEY (account_id)
        REFERENCES migration_accounts (account_id)
        ON DELETE RESTRICT
);

CREATE INDEX migration_customers_account_idx
    ON migration_customers (account_id);

CREATE INDEX migration_customers_email_idx
    ON migration_customers (lower(email_address));

CREATE INDEX migration_products_account_status_idx
    ON migration_products (account_id, product_status);

CREATE INDEX migration_orders_account_status_idx
    ON migration_orders (account_id, order_status);

CREATE INDEX migration_orders_customer_idx
    ON migration_orders (customer_id);

CREATE INDEX migration_orders_created_idx
    ON migration_orders (created_at DESC);

CREATE INDEX migration_order_items_product_idx
    ON migration_order_items (product_id);

CREATE INDEX migration_audit_account_time_idx
    ON migration_audit_events (account_id, occurred_at DESC);

CREATE OR REPLACE FUNCTION migration_order_total(input_order_id BIGINT)
RETURNS NUMERIC(18,2)
LANGUAGE SQL
STABLE
AS $function$
    SELECT COALESCE(
        SUM(
            (quantity * unit_price)
            - discount_amount
            + tax_amount
        ),
        0.00
    )::NUMERIC(18,2)
    FROM migration_order_items
    WHERE order_id = input_order_id
$function$;

CREATE VIEW migration_order_summary AS
SELECT
    o.order_id,
    o.account_id,
    o.customer_id,
    o.order_number,
    o.order_status,
    o.currency_code,
    c.first_name || ' ' || c.last_name AS customer_name,
    c.email_address AS customer_email,
    COUNT(oi.order_item_id)::INTEGER AS item_count,
    COALESCE(SUM(oi.quantity), 0)::INTEGER AS total_units,
    COALESCE(SUM((oi.quantity * oi.unit_price) - oi.discount_amount + oi.tax_amount), 0.00)::NUMERIC(18,2) AS calculated_total,
    o.subtotal_amount,
    o.discount_amount,
    o.tax_amount,
    o.total_amount,
    o.ordered_at,
    o.fulfilled_at,
    o.created_at
FROM migration_orders AS o
JOIN migration_customers AS c
    ON c.customer_id = o.customer_id
LEFT JOIN migration_order_items AS oi
    ON oi.order_id = o.order_id
GROUP BY
    o.order_id,
    o.account_id,
    o.customer_id,
    o.order_number,
    o.order_status,
    o.currency_code,
    c.first_name,
    c.last_name,
    c.email_address,
    o.subtotal_amount,
    o.discount_amount,
    o.tax_amount,
    o.total_amount,
    o.ordered_at,
    o.fulfilled_at,
    o.created_at;

CREATE VIEW migration_customer_activity AS
SELECT
    c.customer_id,
    c.account_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email_address,
    COUNT(o.order_id)::INTEGER AS order_count,
    COALESCE(SUM(o.total_amount), 0.00)::NUMERIC(18,2) AS lifetime_value,
    MAX(o.created_at) AS last_order_created_at,
    MAX(o.fulfilled_at) AS last_fulfilled_at
FROM migration_customers AS c
LEFT JOIN migration_orders AS o
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.account_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email_address;

REVOKE ALL PRIVILEGES ON TABLE migration_accounts FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE migration_account_profiles FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE migration_customers FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE migration_products FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE migration_orders FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE migration_order_items FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE migration_audit_events FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE migration_order_summary FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE migration_customer_activity FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO migration_app_reader;
GRANT USAGE ON SCHEMA public TO migration_app_writer;
GRANT USAGE ON SCHEMA public TO migration_app_admin;

GRANT SELECT ON migration_accounts TO migration_app_reader;
GRANT SELECT ON migration_account_profiles TO migration_app_reader;
GRANT SELECT ON migration_customers TO migration_app_reader;
GRANT SELECT ON migration_products TO migration_app_reader;
GRANT SELECT ON migration_orders TO migration_app_reader;
GRANT SELECT ON migration_order_items TO migration_app_reader;
GRANT SELECT ON migration_audit_events TO migration_app_reader;
GRANT SELECT ON migration_order_summary TO migration_app_reader;
GRANT SELECT ON migration_customer_activity TO migration_app_reader;

GRANT SELECT, INSERT, UPDATE ON migration_accounts TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE ON migration_account_profiles TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE ON migration_customers TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE ON migration_products TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE ON migration_orders TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE ON migration_order_items TO migration_app_writer;
GRANT SELECT, INSERT ON migration_audit_events TO migration_app_writer;
GRANT SELECT ON migration_order_summary TO migration_app_writer;
GRANT SELECT ON migration_customer_activity TO migration_app_writer;

GRANT ALL PRIVILEGES ON migration_accounts TO migration_app_admin;
GRANT ALL PRIVILEGES ON migration_account_profiles TO migration_app_admin;
GRANT ALL PRIVILEGES ON migration_customers TO migration_app_admin;
GRANT ALL PRIVILEGES ON migration_products TO migration_app_admin;
GRANT ALL PRIVILEGES ON migration_orders TO migration_app_admin;
GRANT ALL PRIVILEGES ON migration_order_items TO migration_app_admin;
GRANT ALL PRIVILEGES ON migration_audit_events TO migration_app_admin;
GRANT SELECT ON migration_order_summary TO migration_app_admin;
GRANT SELECT ON migration_customer_activity TO migration_app_admin;

GRANT USAGE, SELECT ON SEQUENCE migration_accounts_account_id_seq TO migration_app_writer;
GRANT USAGE, SELECT ON SEQUENCE migration_account_profiles_profile_id_seq TO migration_app_writer;
GRANT USAGE, SELECT ON SEQUENCE migration_customers_customer_id_seq TO migration_app_writer;
GRANT USAGE, SELECT ON SEQUENCE migration_products_product_id_seq TO migration_app_writer;
GRANT USAGE, SELECT ON SEQUENCE migration_orders_order_id_seq TO migration_app_writer;
GRANT USAGE, SELECT ON SEQUENCE migration_order_items_order_item_id_seq TO migration_app_writer;
GRANT USAGE, SELECT ON SEQUENCE migration_audit_events_audit_event_id_seq TO migration_app_writer;

GRANT EXECUTE ON FUNCTION migration_order_total(BIGINT) TO migration_app_reader;
GRANT EXECUTE ON FUNCTION migration_order_total(BIGINT) TO migration_app_writer;
GRANT EXECUTE ON FUNCTION migration_order_total(BIGINT) TO migration_app_admin;

GRANT migration_app_reader TO migration_app_writer;
GRANT migration_app_reader TO migration_app_admin;

ANALYZE migration_accounts;
ANALYZE migration_account_profiles;
ANALYZE migration_customers;
ANALYZE migration_products;
ANALYZE migration_orders;
ANALYZE migration_order_items;
ANALYZE migration_audit_events;