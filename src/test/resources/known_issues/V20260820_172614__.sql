DROP VIEW IF EXISTS migration_lab.customer_activity_summary;
DROP VIEW IF EXISTS migration_lab.order_financial_summary;
DROP TABLE IF EXISTS migration_lab.audit_events;
DROP TABLE IF EXISTS migration_lab.payment_transactions;
DROP TABLE IF EXISTS migration_lab.order_items;
DROP TABLE IF EXISTS migration_lab.orders;
DROP TABLE IF EXISTS migration_lab.products;
DROP TABLE IF EXISTS migration_lab.customers;
DROP TABLE IF EXISTS migration_lab.organizations;
DROP TABLE IF EXISTS migration_lab.addresses;
DROP TABLE IF EXISTS migration_lab.status_catalog;
DROP FUNCTION IF EXISTS migration_lab.calculate_order_total(bigint);
DROP SCHEMA IF EXISTS migration_lab;
DROP ROLE IF EXISTS migration_app;
DROP ROLE IF EXISTS migration_reader;
DROP ROLE IF EXISTS migration_writer;

CREATE ROLE migration_app LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE SCHEMA migration_lab;

CREATE TABLE migration_lab.status_catalog (
    status_code text PRIMARY KEY,
    status_name text NOT NULL,
    description text NOT NULL,
    is_terminal boolean NOT NULL DEFAULT false,
    display_order integer NOT NULL,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp()
);

CREATE TABLE migration_lab.organizations (
    organization_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    organization_code text NOT NULL UNIQUE,
    legal_name text NOT NULL,
    industry text,
    annual_revenue numeric(18,2),
    employee_count integer,
    metadata json,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    updated_at timestamptz NOT NULL DEFAULT clock_timestamp()
);

CREATE TABLE migration_lab.addresses (
    address_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    organization_id bigint REFERENCES migration_lab.organizations(organization_id),
    address_type text NOT NULL,
    address_line_1 text NOT NULL,
    address_line_2 text,
    city text NOT NULL,
    region text,
    postal_code text NOT NULL,
    country_code char(2) NOT NULL,
    latitude numeric(10,7),
    longitude numeric(10,7),
    created_at timestamptz NOT NULL DEFAULT clock_timestamp()
);

CREATE TABLE migration_lab.customers (
    customer_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    organization_id bigint REFERENCES migration_lab.organizations(organization_id),
    customer_number text NOT NULL UNIQUE,
    first_name text NOT NULL,
    last_name text NOT NULL,
    email text NOT NULL UNIQUE,
    phone text,
    birth_date date,
    loyalty_points bigint NOT NULL DEFAULT 0,
    preferences json,
    customer_status text NOT NULL DEFAULT 'active'
        REFERENCES migration_lab.status_catalog(status_code),
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    updated_at timestamptz NOT NULL DEFAULT clock_timestamp()
);

CREATE TABLE migration_lab.products (
    product_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    product_sku text NOT NULL UNIQUE,
    product_name text NOT NULL,
    product_description text,
    category_name text NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    cost_price numeric(18,2) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    available_quantity integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    attributes json,
    is_discontinued boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    updated_at timestamptz NOT NULL DEFAULT clock_timestamp()
);

CREATE TABLE migration_lab.orders (
    order_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id bigint NOT NULL
        REFERENCES migration_lab.customers(customer_id),
    order_number text NOT NULL UNIQUE,
    order_status text NOT NULL DEFAULT 'pending'
        REFERENCES migration_lab.status_catalog(status_code),
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal numeric(18,2) NOT NULL DEFAULT 0,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    ordered_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    fulfilled_at timestamptz,
    notes text
);

CREATE TABLE migration_lab.order_items (
    order_item_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id bigint NOT NULL
        REFERENCES migration_lab.orders(order_id),
    product_id bigint NOT NULL
        REFERENCES migration_lab.products(product_id),
    quantity integer NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    discount_rate numeric(7,4) NOT NULL DEFAULT 0,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    line_subtotal numeric(18,2) NOT NULL,
    line_discount numeric(18,2) NOT NULL DEFAULT 0,
    line_tax numeric(18,2) NOT NULL DEFAULT 0,
    line_total numeric(18,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    UNIQUE (order_id, product_id)
);

CREATE TABLE migration_lab.payment_transactions (
    payment_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id bigint NOT NULL
        REFERENCES migration_lab.orders(order_id),
    payment_reference text NOT NULL UNIQUE,
    payment_provider text NOT NULL,
    payment_method text NOT NULL,
    payment_status text NOT NULL DEFAULT 'authorized'
        REFERENCES migration_lab.status_catalog(status_code),
    amount numeric(18,2) NOT NULL,
    provider_response json,
    processed_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    settled_at timestamptz
);

CREATE TABLE migration_lab.audit_events (
    audit_event_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    actor_name text NOT NULL,
    entity_name text NOT NULL,
    entity_identifier text NOT NULL,
    action_name text NOT NULL,
    previous_values json,
    current_values json,
    request_identifier text,
    event_timestamp timestamptz NOT NULL DEFAULT clock_timestamp()
);

CREATE INDEX customers_organization_idx
    ON migration_lab.customers (organization_id);

CREATE INDEX customers_status_created_idx
    ON migration_lab.customers (customer_status, created_at DESC);

CREATE INDEX addresses_organization_type_idx
    ON migration_lab.addresses (organization_id, address_type);

CREATE INDEX products_category_price_idx
    ON migration_lab.products (category_name, unit_price);

CREATE INDEX products_available_quantity_idx
    ON migration_lab.products (available_quantity)
    WHERE is_discontinued = false;

CREATE INDEX orders_customer_date_idx
    ON migration_lab.orders (customer_id, ordered_at DESC);

CREATE INDEX orders_status_date_idx
    ON migration_lab.orders (order_status, ordered_at DESC);

CREATE INDEX order_items_product_idx
    ON migration_lab.order_items (product_id);

CREATE INDEX payments_order_status_idx
    ON migration_lab.payment_transactions (order_id, payment_status);

CREATE INDEX audit_events_entity_time_idx
    ON migration_lab.audit_events (entity_name, entity_identifier, event_timestamp DESC);

CREATE FUNCTION migration_lab.calculate_order_total(input_order_id bigint)
RETURNS numeric
LANGUAGE sql
STABLE
AS $function$
    SELECT COALESCE(
        SUM(
            ROUND(
                (
                    oi.quantity::numeric
                    * oi.unit_price
                    * (1 - oi.discount_rate)
                    * (1 + oi.tax_rate)
                ),
                2
            )
        ),
        0
    )
    FROM migration_lab.order_items AS oi
    WHERE oi.order_id = input_order_id
$function$;

CREATE VIEW migration_lab.order_financial_summary AS
SELECT
    o.order_id,
    o.order_number,
    o.customer_id,
    c.customer_number,
    c.first_name || ' ' || c.last_name AS customer_name,
    o.order_status,
    o.currency_code,
    COUNT(oi.order_item_id) AS item_count,
    COALESCE(SUM(oi.quantity), 0) AS total_units,
    COALESCE(SUM(oi.line_subtotal), 0) AS subtotal_calculated,
    COALESCE(SUM(oi.line_discount), 0) AS discount_calculated,
    COALESCE(SUM(oi.line_tax), 0) AS tax_calculated,
    COALESCE(SUM(oi.line_total), 0) AS merchandise_total,
    COALESCE(SUM(pt.amount) FILTER (
        WHERE pt.payment_status IN ('authorized', 'settled')
    ), 0) AS captured_or_authorized_amount,
    o.ordered_at,
    o.fulfilled_at
FROM migration_lab.orders AS o
JOIN migration_lab.customers AS c
    ON c.customer_id = o.customer_id
LEFT JOIN migration_lab.order_items AS oi
    ON oi.order_id = o.order_id
LEFT JOIN migration_lab.payment_transactions AS pt
    ON pt.order_id = o.order_id
GROUP BY
    o.order_id,
    o.order_number,
    o.customer_id,
    c.customer_number,
    c.first_name,
    c.last_name,
    o.order_status,
    o.currency_code,
    o.ordered_at,
    o.fulfilled_at;

CREATE VIEW migration_lab.customer_activity_summary AS
SELECT
    c.customer_id,
    c.customer_number,
    c.first_name,
    c.last_name,
    c.email,
    c.customer_status,
    COALESCE(COUNT(DISTINCT o.order_id), 0) AS order_count,
    COALESCE(SUM(o.total_amount), 0) AS lifetime_order_value,
    MAX(o.ordered_at) AS last_order_at,
    COALESCE(SUM(pt.amount) FILTER (
        WHERE pt.payment_status = 'settled'
    ), 0) AS lifetime_settled_payments,
    CASE
        WHEN COUNT(DISTINCT o.order_id) = 0 THEN 'inactive'
        WHEN MAX(o.ordered_at) >= clock_timestamp() - interval '30 days'
            THEN 'recent'
        WHEN MAX(o.ordered_at) >= clock_timestamp() - interval '180 days'
            THEN 'returning'
        ELSE 'dormant'
    END AS engagement_segment
FROM migration_lab.customers AS c
LEFT JOIN migration_lab.orders AS o
    ON o.customer_id = c.customer_id
LEFT JOIN migration_lab.payment_transactions AS pt
    ON pt.order_id = o.order_id
GROUP BY
    c.customer_id,
    c.customer_number,
    c.first_name,
    c.last_name,
    c.email,
    c.customer_status;

INSERT INTO migration_lab.status_catalog
    (status_code, status_name, description, is_terminal, display_order)
VALUES
    ('active', 'Active', 'The entity is currently active', false, 10),
    ('pending', 'Pending', 'The entity is awaiting processing', false, 20),
    ('authorized', 'Authorized', 'The transaction has been authorized', false, 30),
    ('settled', 'Settled', 'The transaction has completed settlement', true, 40),
    ('cancelled', 'Cancelled', 'The entity was cancelled', true, 50);

GRANT USAGE ON SCHEMA migration_lab TO migration_app;
GRANT USAGE ON SCHEMA migration_lab TO migration_reader;
GRANT USAGE ON SCHEMA migration_lab TO migration_writer;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA migration_lab TO migration_app;
GRANT SELECT ON ALL TABLES IN SCHEMA migration_lab TO migration_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA migration_lab TO migration_writer;

GRANT SELECT ON migration_lab.order_financial_summary TO migration_reader;
GRANT SELECT ON migration_lab.customer_activity_summary TO migration_reader;
GRANT EXECUTE ON FUNCTION migration_lab.calculate_order_total(bigint) TO migration_app;
GRANT EXECUTE ON FUNCTION migration_lab.calculate_order_total(bigint) TO migration_reader;
GRANT EXECUTE ON FUNCTION migration_lab.calculate_order_total(bigint) TO migration_writer;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA migration_lab TO migration_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA migration_lab TO migration_writer;

REVOKE DELETE ON migration_lab.audit_events FROM migration_app;
REVOKE UPDATE ON migration_lab.audit_events FROM migration_app;
REVOKE DELETE ON migration_lab.audit_events FROM migration_writer;
REVOKE UPDATE ON migration_lab.audit_events FROM migration_writer;