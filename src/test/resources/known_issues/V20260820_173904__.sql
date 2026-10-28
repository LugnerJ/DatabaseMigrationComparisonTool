DROP VIEW IF EXISTS analytics.customer_revenue_summary;
DROP VIEW IF EXISTS analytics.order_fulfillment_summary;
DROP TABLE IF EXISTS analytics.audit_event;
DROP TABLE IF EXISTS analytics.payment_transaction;
DROP TABLE IF EXISTS analytics.shipment;
DROP TABLE IF EXISTS analytics.order_item;
DROP TABLE IF EXISTS analytics.sales_order;
DROP TABLE IF EXISTS analytics.product_category;
DROP TABLE IF EXISTS analytics.product;
DROP TABLE IF EXISTS analytics.customer_address;
DROP TABLE IF EXISTS analytics.customer;
DROP TABLE IF EXISTS analytics.warehouse_inventory;
DROP TABLE IF EXISTS analytics.warehouse;
DROP TABLE IF EXISTS analytics.employee;
DROP TABLE IF EXISTS analytics.department;
DROP TABLE IF EXISTS analytics.company_setting;
DROP TABLE IF EXISTS analytics.currency_rate;
DROP TABLE IF EXISTS analytics.tax_rate;
DROP ROLE IF EXISTS reporting_reader;
DROP ROLE IF EXISTS application_writer;
DROP ROLE IF EXISTS migration_owner;

CREATE ROLE migration_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE application_writer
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

CREATE SCHEMA IF NOT EXISTS analytics;

REVOKE ALL ON SCHEMA analytics FROM PUBLIC;
GRANT USAGE ON SCHEMA analytics TO application_writer;
GRANT USAGE ON SCHEMA analytics TO reporting_reader;
GRANT CREATE ON SCHEMA analytics TO migration_owner;

CREATE TABLE analytics.department (
    department_id bigserial PRIMARY KEY,
    department_code varchar(32) NOT NULL UNIQUE,
    department_name varchar(160) NOT NULL,
    description text,
    manager_employee_id bigint,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE analytics.employee (
    employee_id bigserial PRIMARY KEY,
    department_id bigint NOT NULL REFERENCES analytics.department(department_id),
    employee_number varchar(40) NOT NULL UNIQUE,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    email varchar(320) NOT NULL UNIQUE,
    title varchar(160),
    hired_at date NOT NULL,
    terminated_at date,
    salary numeric(14,2),
    metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT now()
);

ALTER TABLE analytics.department
    ADD CONSTRAINT department_manager_fk
    FOREIGN KEY (manager_employee_id)
    REFERENCES analytics.employee(employee_id);

CREATE TABLE analytics.warehouse (
    warehouse_id bigserial PRIMARY KEY,
    warehouse_code varchar(32) NOT NULL UNIQUE,
    warehouse_name varchar(160) NOT NULL,
    address_line_1 varchar(200) NOT NULL,
    address_line_2 varchar(200),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(32) NOT NULL,
    country_code char(2) NOT NULL,
    capacity_units bigint NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE analytics.warehouse_inventory (
    warehouse_inventory_id bigserial PRIMARY KEY,
    warehouse_id bigint NOT NULL REFERENCES analytics.warehouse(warehouse_id),
    sku varchar(80) NOT NULL,
    quantity_on_hand bigint NOT NULL DEFAULT 0,
    quantity_reserved bigint NOT NULL DEFAULT 0,
    reorder_level bigint NOT NULL DEFAULT 0,
    reorder_quantity bigint NOT NULL DEFAULT 0,
    last_counted_at timestamptz,
    updated_at timestamptz NOT NULL DEFAULT now(),
    UNIQUE (warehouse_id, sku)
);

CREATE TABLE analytics.customer (
    customer_id bigserial PRIMARY KEY,
    external_reference varchar(100) NOT NULL UNIQUE,
    legal_name varchar(240) NOT NULL,
    display_name varchar(240) NOT NULL,
    email varchar(320) NOT NULL,
    phone varchar(64),
    customer_tier varchar(40) NOT NULL DEFAULT 'standard',
    credit_limit numeric(16,2) NOT NULL DEFAULT 0,
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    marketing_consent boolean NOT NULL DEFAULT false,
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE analytics.customer_address (
    customer_address_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES analytics.customer(customer_id),
    address_type varchar(24) NOT NULL,
    recipient_name varchar(240) NOT NULL,
    address_line_1 varchar(200) NOT NULL,
    address_line_2 varchar(200),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(32) NOT NULL,
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE analytics.product_category (
    category_id bigserial PRIMARY KEY,
    parent_category_id bigint REFERENCES analytics.product_category(category_id),
    category_code varchar(48) NOT NULL UNIQUE,
    category_name varchar(180) NOT NULL,
    category_path text NOT NULL,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE analytics.product (
    product_id bigserial PRIMARY KEY,
    category_id bigint NOT NULL REFERENCES analytics.product_category(category_id),
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    unit_price numeric(16,4) NOT NULL,
    cost_price numeric(16,4),
    taxable boolean NOT NULL DEFAULT true,
    discontinued boolean NOT NULL DEFAULT false,
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE analytics.sales_order (
    order_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES analytics.customer(customer_id),
    billing_address_id bigint REFERENCES analytics.customer_address(customer_address_id),
    shipping_address_id bigint REFERENCES analytics.customer_address(customer_address_id),
    order_number varchar(64) NOT NULL UNIQUE,
    order_status varchar(32) NOT NULL DEFAULT 'pending',
    order_currency char(3) NOT NULL,
    subtotal numeric(18,2) NOT NULL DEFAULT 0,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    placed_at timestamptz,
    fulfilled_at timestamptz,
    cancelled_at timestamptz,
    notes text,
    metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE analytics.order_item (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES analytics.sales_order(order_id),
    product_id bigint NOT NULL REFERENCES analytics.product(product_id),
    quantity numeric(14,3) NOT NULL,
    unit_price numeric(16,4) NOT NULL,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    line_total numeric(18,2) NOT NULL,
    fulfillment_status varchar(32) NOT NULL DEFAULT 'unfulfilled',
    created_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE analytics.shipment (
    shipment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES analytics.sales_order(order_id),
    warehouse_id bigint NOT NULL REFERENCES analytics.warehouse(warehouse_id),
    tracking_number varchar(160),
    carrier_name varchar(120),
    shipment_status varchar(32) NOT NULL DEFAULT 'queued',
    shipped_at timestamptz,
    delivered_at timestamptz,
    shipping_cost numeric(16,2) NOT NULL DEFAULT 0,
    package_count integer NOT NULL DEFAULT 1,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE analytics.payment_transaction (
    payment_transaction_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES analytics.sales_order(order_id),
    transaction_reference varchar(160) NOT NULL UNIQUE,
    provider_name varchar(80) NOT NULL,
    transaction_type varchar(32) NOT NULL,
    transaction_status varchar(32) NOT NULL,
    amount numeric(18,2) NOT NULL,
    currency_code char(3) NOT NULL,
    processed_at timestamptz,
    provider_response jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE analytics.tax_rate (
    tax_rate_id bigserial PRIMARY KEY,
    country_code char(2) NOT NULL,
    region_code varchar(32),
    tax_name varchar(120) NOT NULL,
    rate numeric(9,6) NOT NULL,
    effective_from date NOT NULL,
    effective_to date,
    active boolean NOT NULL DEFAULT true,
    UNIQUE (country_code, region_code, tax_name, effective_from)
);

CREATE TABLE analytics.currency_rate (
    currency_rate_id bigserial PRIMARY KEY,
    base_currency char(3) NOT NULL,
    quote_currency char(3) NOT NULL,
    exchange_rate numeric(20,10) NOT NULL,
    observed_at timestamptz NOT NULL,
    source_name varchar(120) NOT NULL,
    UNIQUE (base_currency, quote_currency, observed_at)
);

CREATE TABLE analytics.company_setting (
    setting_id bigserial PRIMARY KEY,
    setting_key varchar(160) NOT NULL UNIQUE,
    setting_value text,
    setting_type varchar(32) NOT NULL DEFAULT 'text',
    encrypted boolean NOT NULL DEFAULT false,
    description text,
    updated_by_employee_id bigint REFERENCES analytics.employee(employee_id),
    updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE analytics.audit_event (
    audit_event_id bigserial PRIMARY KEY,
    event_timestamp timestamptz NOT NULL DEFAULT now(),
    actor_employee_id bigint REFERENCES analytics.employee(employee_id),
    actor_role varchar(120),
    event_type varchar(100) NOT NULL,
    entity_name varchar(120) NOT NULL,
    entity_id varchar(160),
    request_identifier varchar(160),
    client_address text,
    event_payload jsonb NOT NULL DEFAULT '{}'::jsonb
);

CREATE INDEX department_active_name_idx
    ON analytics.department (active, department_name);

CREATE INDEX employee_department_active_idx
    ON analytics.employee (department_id, active);

CREATE INDEX warehouse_inventory_sku_idx
    ON analytics.warehouse_inventory (sku);

CREATE INDEX customer_email_lower_idx
    ON analytics.customer (lower(email));

CREATE INDEX customer_address_customer_type_idx
    ON analytics.customer_address (customer_id, address_type);

CREATE INDEX product_category_parent_idx
    ON analytics.product_category (parent_category_id);

CREATE INDEX product_category_active_name_idx
    ON analytics.product_category (active, category_name);

CREATE INDEX sales_order_customer_created_idx
    ON analytics.sales_order (customer_id, created_at DESC);

CREATE INDEX sales_order_status_placed_idx
    ON analytics.sales_order (order_status, placed_at DESC);

CREATE INDEX order_item_order_product_idx
    ON analytics.order_item (order_id, product_id);

CREATE INDEX shipment_order_status_idx
    ON analytics.shipment (order_id, shipment_status);

CREATE INDEX payment_transaction_order_status_idx
    ON analytics.payment_transaction (order_id, transaction_status);

CREATE INDEX audit_event_entity_timestamp_idx
    ON analytics.audit_event (entity_name, entity_id, event_timestamp DESC);

CREATE VIEW analytics.order_fulfillment_summary AS
SELECT
    so.order_id,
    so.order_number,
    so.customer_id,
    c.display_name AS customer_name,
    so.order_status,
    so.total_amount,
    COALESCE(SUM(oi.quantity), 0) AS ordered_units,
    COALESCE(
        SUM(
            CASE
                WHEN oi.fulfillment_status IN ('fulfilled', 'partially_fulfilled')
                THEN oi.quantity
                ELSE 0
            END
        ),
        0
    ) AS fulfilled_units,
    COUNT(DISTINCT sh.shipment_id) AS shipment_count,
    MAX(sh.delivered_at) AS last_delivery_at,
    CASE
        WHEN so.cancelled_at IS NOT NULL THEN 'cancelled'
        WHEN so.fulfilled_at IS NOT NULL THEN 'fulfilled'
        WHEN COUNT(sh.shipment_id) > 0 THEN 'in_transit'
        ELSE 'awaiting_fulfillment'
    END AS derived_fulfillment_state
FROM analytics.sales_order AS so
JOIN analytics.customer AS c
    ON c.customer_id = so.customer_id
LEFT JOIN analytics.order_item AS oi
    ON oi.order_id = so.order_id
LEFT JOIN analytics.shipment AS sh
    ON sh.order_id = so.order_id
GROUP BY
    so.order_id,
    so.order_number,
    so.customer_id,
    c.display_name,
    so.order_status,
    so.total_amount,
    so.cancelled_at,
    so.fulfilled_at;

CREATE VIEW analytics.customer_revenue_summary AS
SELECT
    c.customer_id,
    c.external_reference,
    c.display_name,
    c.customer_tier,
    COUNT(so.order_id) AS order_count,
    COUNT(so.order_id) FILTER (
        WHERE so.order_status NOT IN ('cancelled', 'rejected')
    ) AS completed_or_active_order_count,
    COALESCE(
        SUM(so.total_amount) FILTER (
            WHERE so.order_status NOT IN ('cancelled', 'rejected')
        ),
        0
    ) AS gross_revenue,
    COALESCE(
        AVG(so.total_amount) FILTER (
            WHERE so.order_status NOT IN ('cancelled', 'rejected')
        ),
        0
    ) AS average_order_value,
    MAX(so.placed_at) AS most_recent_order_at,
    date_trunc(
        'month',
        MAX(so.placed_at)
    ) AS most_recent_order_month,
    CASE
        WHEN COALESCE(
            SUM(so.total_amount) FILTER (
                WHERE so.order_status NOT IN ('cancelled', 'rejected')
            ),
            0
        ) >= 100000 THEN 'enterprise'
        WHEN COALESCE(
            SUM(so.total_amount) FILTER (
                WHERE so.order_status NOT IN ('cancelled', 'rejected')
            ),
            0
        ) >= 25000 THEN 'strategic'
        WHEN COUNT(so.order_id) FILTER (
            WHERE so.order_status NOT IN ('cancelled', 'rejected')
        ) >= 10 THEN 'loyal'
        ELSE 'developing'
    END AS calculated_segment
FROM analytics.customer AS c
LEFT JOIN analytics.sales_order AS so
    ON so.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.external_reference,
    c.display_name,
    c.customer_tier;

REVOKE ALL ON ALL TABLES IN SCHEMA analytics FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA analytics FROM PUBLIC;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA analytics TO application_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA analytics TO application_writer;
GRANT SELECT ON ALL TABLES IN SCHEMA analytics TO reporting_reader;
GRANT SELECT ON analytics.order_fulfillment_summary TO reporting_reader;
GRANT SELECT ON analytics.customer_revenue_summary TO reporting_reader;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA analytics TO migration_owner;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA analytics TO migration_owner;
GRANT USAGE ON SCHEMA analytics TO migration_owner;

ALTER DEFAULT PRIVILEGES IN SCHEMA analytics GRANT SELECT ON TABLES TO reporting_reader;
ALTER DEFAULT PRIVILEGES IN SCHEMA analytics GRANT SELECT, INSERT, UPDATE ON TABLES TO application_writer;
ALTER DEFAULT PRIVILEGES IN SCHEMA analytics GRANT USAGE, SELECT ON SEQUENCES TO application_writer;