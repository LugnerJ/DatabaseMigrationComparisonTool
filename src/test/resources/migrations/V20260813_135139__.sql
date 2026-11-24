DROP VIEW IF EXISTS reporting_customer_summary;
DROP VIEW IF EXISTS reporting_order_summary;
DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS shipment_tracking;
DROP TABLE IF EXISTS payment_transaction;
DROP TABLE IF EXISTS order_item;
DROP TABLE IF EXISTS customer_order;
DROP TABLE IF EXISTS product_catalog;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer_account;
DROP TABLE IF EXISTS warehouse_location;
DROP TABLE IF EXISTS application_setting;
DROP ROLE IF EXISTS migration_app;
DROP ROLE IF EXISTS migration_readonly;
DROP ROLE IF EXISTS migration_reporting;

CREATE ROLE migration_app
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    INHERIT
    NOCREATEDB
    NOCREATEROLE
    NOREPLICATION;

CREATE ROLE migration_readonly
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    INHERIT
    NOCREATEDB
    NOCREATEROLE
    NOREPLICATION;

CREATE ROLE migration_reporting
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    INHERIT
    NOCREATEDB
    NOCREATEROLE
    NOREPLICATION;

CREATE TABLE application_setting (
    setting_id bigint PRIMARY KEY,
    setting_key varchar(160) NOT NULL UNIQUE,
    setting_value text NOT NULL,
    environment_name varchar(40) NOT NULL DEFAULT 'production',
    is_sensitive boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT application_setting_environment_key
        UNIQUE (environment_name, setting_key)
);

CREATE TABLE warehouse_location (
    warehouse_id bigserial PRIMARY KEY,
    warehouse_code varchar(40) NOT NULL UNIQUE,
    warehouse_name varchar(180) NOT NULL,
    street_address varchar(240) NOT NULL,
    city_name varchar(120) NOT NULL,
    region_name varchar(120),
    postal_code varchar(24) NOT NULL,
    country_code char(2) NOT NULL,
    latitude numeric(9,6),
    longitude numeric(9,6),
    capacity_units integer NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE customer_account (
    customer_id bigserial PRIMARY KEY,
    external_reference varchar(120) NOT NULL UNIQUE,
    email_address varchar(320) NOT NULL UNIQUE,
    given_name varchar(100) NOT NULL,
    family_name varchar(100) NOT NULL,
    phone_number varchar(40),
    account_status varchar(30) NOT NULL DEFAULT 'active',
    loyalty_points integer NOT NULL DEFAULT 0,
    marketing_consent boolean NOT NULL DEFAULT false,
    metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    registered_at timestamptz NOT NULL DEFAULT now(),
    last_login_at timestamptz
);

CREATE TABLE customer_address (
    address_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL
        REFERENCES customer_account(customer_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    address_type varchar(30) NOT NULL,
    recipient_name varchar(220) NOT NULL,
    street_line_one varchar(240) NOT NULL,
    street_line_two varchar(240),
    city_name varchar(120) NOT NULL,
    region_name varchar(120),
    postal_code varchar(24) NOT NULL,
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT customer_address_type_key
        UNIQUE (customer_id, address_type, address_id)
);

CREATE TABLE product_catalog (
    product_id bigserial PRIMARY KEY,
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    category_name varchar(120) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    available_quantity integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    warehouse_id bigint
        REFERENCES warehouse_location(warehouse_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE customer_order (
    order_id bigserial PRIMARY KEY,
    order_number varchar(60) NOT NULL UNIQUE,
    customer_id bigint NOT NULL
        REFERENCES customer_account(customer_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    billing_address_id bigint NOT NULL
        REFERENCES customer_address(address_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    shipping_address_id bigint NOT NULL
        REFERENCES customer_address(address_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    order_status varchar(40) NOT NULL DEFAULT 'pending',
    subtotal_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    placed_at timestamptz NOT NULL DEFAULT now(),
    fulfilled_at timestamptz,
    notes text
);

CREATE TABLE order_item (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL
        REFERENCES customer_order(order_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    product_id bigint NOT NULL
        REFERENCES product_catalog(product_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    line_discount numeric(14,2) NOT NULL DEFAULT 0.00,
    line_total numeric(14,2) NOT NULL,
    item_metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT order_item_order_product_key
        UNIQUE (order_id, product_id)
);

CREATE TABLE payment_transaction (
    payment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL
        REFERENCES customer_order(order_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    provider_reference varchar(180) NOT NULL UNIQUE,
    payment_method varchar(40) NOT NULL,
    payment_status varchar(40) NOT NULL DEFAULT 'authorized',
    amount numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    processed_at timestamptz NOT NULL DEFAULT now(),
    failure_code varchar(80),
    failure_message text,
    processor_metadata jsonb NOT NULL DEFAULT '{}'::jsonb
);

CREATE TABLE shipment_tracking (
    shipment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL
        REFERENCES customer_order(order_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    warehouse_id bigint NOT NULL
        REFERENCES warehouse_location(warehouse_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    carrier_name varchar(100) NOT NULL,
    tracking_number varchar(160) NOT NULL UNIQUE,
    shipment_status varchar(40) NOT NULL DEFAULT 'label_created',
    shipped_at timestamptz,
    estimated_delivery_at timestamptz,
    delivered_at timestamptz,
    tracking_events jsonb NOT NULL DEFAULT '[]'::jsonb
);

CREATE TABLE audit_event (
    audit_id bigserial PRIMARY KEY,
    event_time timestamptz NOT NULL DEFAULT now(),
    actor_name varchar(160) NOT NULL,
    event_type varchar(100) NOT NULL,
    entity_name varchar(120) NOT NULL,
    entity_identifier varchar(180) NOT NULL,
    request_identifier varchar(180),
    source_ip_text varchar(64),
    event_payload jsonb NOT NULL DEFAULT '{}'::jsonb,
    event_message text
);

CREATE INDEX customer_account_status_idx
    ON customer_account (account_status, registered_at);

CREATE INDEX customer_address_customer_idx
    ON customer_address (customer_id, is_primary);

CREATE INDEX product_catalog_category_idx
    ON product_catalog (category_name, is_active, product_name);

CREATE INDEX product_catalog_warehouse_idx
    ON product_catalog (warehouse_id, available_quantity);

CREATE INDEX customer_order_customer_date_idx
    ON customer_order (customer_id, placed_at DESC);

CREATE INDEX customer_order_status_date_idx
    ON customer_order (order_status, placed_at DESC);

CREATE INDEX order_item_product_idx
    ON order_item (product_id, order_id);

CREATE INDEX payment_transaction_order_status_idx
    ON payment_transaction (order_id, payment_status, processed_at DESC);

CREATE INDEX shipment_tracking_order_status_idx
    ON shipment_tracking (order_id, shipment_status);

CREATE INDEX audit_event_entity_time_idx
    ON audit_event (entity_name, entity_identifier, event_time DESC);

CREATE INDEX audit_event_type_time_idx
    ON audit_event (event_type, event_time DESC);

CREATE VIEW reporting_order_summary AS
SELECT
    co.order_id,
    co.order_number,
    co.order_status,
    co.placed_at,
    co.currency_code,
    ca.customer_id,
    ca.external_reference,
    ca.email_address,
    ca.given_name,
    ca.family_name,
    COALESCE(SUM(oi.quantity), 0)::bigint AS total_units,
    COALESCE(SUM(oi.line_total), 0.00)::numeric(14,2) AS calculated_item_total,
    co.subtotal_amount,
    co.tax_amount,
    co.shipping_amount,
    co.discount_amount,
    co.total_amount,
    COALESCE(pt.payment_status, 'unpaid') AS latest_payment_status,
    st.shipment_status,
    st.carrier_name,
    st.tracking_number
FROM customer_order co
JOIN customer_account ca
    ON ca.customer_id = co.customer_id
LEFT JOIN order_item oi
    ON oi.order_id = co.order_id
LEFT JOIN LATERAL (
    SELECT
        p.payment_status
    FROM payment_transaction p
    WHERE p.order_id = co.order_id
    ORDER BY p.processed_at DESC, p.payment_id DESC
    LIMIT 1
) pt
    ON true
LEFT JOIN LATERAL (
    SELECT
        s.shipment_status,
        s.carrier_name,
        s.tracking_number
    FROM shipment_tracking s
    WHERE s.order_id = co.order_id
    ORDER BY s.shipment_id DESC
    LIMIT 1
) st
    ON true
GROUP BY
    co.order_id,
    co.order_number,
    co.order_status,
    co.placed_at,
    co.currency_code,
    ca.customer_id,
    ca.external_reference,
    ca.email_address,
    ca.given_name,
    ca.family_name,
    co.subtotal_amount,
    co.tax_amount,
    co.shipping_amount,
    co.discount_amount,
    co.total_amount,
    pt.payment_status,
    st.shipment_status,
    st.carrier_name,
    st.tracking_number;

CREATE VIEW reporting_customer_summary AS
SELECT
    ca.customer_id,
    ca.external_reference,
    ca.email_address,
    ca.given_name,
    ca.family_name,
    ca.account_status,
    ca.loyalty_points,
    COUNT(DISTINCT co.order_id)::bigint AS order_count,
    COALESCE(SUM(co.total_amount), 0.00)::numeric(14,2) AS lifetime_order_value,
    MAX(co.placed_at) AS latest_order_at,
    COUNT(DISTINCT CASE
        WHEN co.order_status IN ('pending', 'processing', 'fulfilled')
        THEN co.order_id
        ELSE NULL
    END)::bigint AS active_order_count,
    COALESCE(SUM(CASE
        WHEN co.order_status IN ('pending', 'processing', 'fulfilled')
        THEN co.total_amount
        ELSE 0.00
    END), 0.00)::numeric(14,2) AS active_order_value
FROM customer_account ca
LEFT JOIN customer_order co
    ON co.customer_id = ca.customer_id
GROUP BY
    ca.customer_id,
    ca.external_reference,
    ca.email_address,
    ca.given_name,
    ca.family_name,
    ca.account_status,
    ca.loyalty_points;

GRANT USAGE ON SCHEMA public TO migration_app;
GRANT USAGE ON SCHEMA public TO migration_readonly;
GRANT USAGE ON SCHEMA public TO migration_reporting;

GRANT SELECT, INSERT, UPDATE ON application_setting TO migration_app;
GRANT SELECT, INSERT, UPDATE ON warehouse_location TO migration_app;
GRANT SELECT, INSERT, UPDATE ON customer_account TO migration_app;
GRANT SELECT, INSERT, UPDATE ON customer_address TO migration_app;
GRANT SELECT, INSERT, UPDATE ON product_catalog TO migration_app;
GRANT SELECT, INSERT, UPDATE ON customer_order TO migration_app;
GRANT SELECT, INSERT, UPDATE ON order_item TO migration_app;
GRANT SELECT, INSERT, UPDATE ON payment_transaction TO migration_app;
GRANT SELECT, INSERT, UPDATE ON shipment_tracking TO migration_app;
GRANT SELECT, INSERT ON audit_event TO migration_app;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app;

GRANT SELECT ON application_setting TO migration_readonly;
GRANT SELECT ON warehouse_location TO migration_readonly;
GRANT SELECT ON customer_account TO migration_readonly;
GRANT SELECT ON customer_address TO migration_readonly;
GRANT SELECT ON product_catalog TO migration_readonly;
GRANT SELECT ON customer_order TO migration_readonly;
GRANT SELECT ON order_item TO migration_readonly;
GRANT SELECT ON payment_transaction TO migration_readonly;
GRANT SELECT ON shipment_tracking TO migration_readonly;
GRANT SELECT ON audit_event TO migration_readonly;

GRANT SELECT ON reporting_order_summary TO migration_reporting;
GRANT SELECT ON reporting_customer_summary TO migration_reporting;
GRANT SELECT ON customer_account TO migration_reporting;
GRANT SELECT ON customer_order TO migration_reporting;
GRANT SELECT ON order_item TO migration_reporting;
GRANT SELECT ON payment_transaction TO migration_reporting;
GRANT SELECT ON shipment_tracking TO migration_reporting;

REVOKE ALL ON application_setting FROM PUBLIC;
REVOKE ALL ON warehouse_location FROM PUBLIC;
REVOKE ALL ON customer_account FROM PUBLIC;
REVOKE ALL ON customer_address FROM PUBLIC;
REVOKE ALL ON product_catalog FROM PUBLIC;
REVOKE ALL ON customer_order FROM PUBLIC;
REVOKE ALL ON order_item FROM PUBLIC;
REVOKE ALL ON payment_transaction FROM PUBLIC;
REVOKE ALL ON shipment_tracking FROM PUBLIC;
REVOKE ALL ON audit_event FROM PUBLIC;
REVOKE ALL ON reporting_order_summary FROM PUBLIC;
REVOKE ALL ON reporting_customer_summary FROM PUBLIC;