DROP VIEW IF EXISTS migration_demo.customer_activity_summary;
DROP VIEW IF EXISTS migration_demo.order_financial_summary;
DROP TABLE IF EXISTS migration_demo.audit_events;
DROP TABLE IF EXISTS migration_demo.order_items;
DROP TABLE IF EXISTS migration_demo.orders;
DROP TABLE IF EXISTS migration_demo.products;
DROP TABLE IF EXISTS migration_demo.customers;
DROP TABLE IF EXISTS migration_demo.addresses;
DROP TABLE IF EXISTS migration_demo.organizations;
DROP ROLE IF EXISTS migration_app_reader;
DROP ROLE IF EXISTS migration_app_writer;
DROP ROLE IF EXISTS migration_app_owner;

CREATE SCHEMA IF NOT EXISTS migration_demo;

CREATE ROLE migration_app_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE migration_app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE migration_app_reader
    NOLOGIN;

GRANT migration_app_reader TO migration_app_writer;
GRANT migration_app_owner TO migration_app_writer;
GRANT USAGE ON SCHEMA migration_demo TO migration_app_owner;
GRANT USAGE ON SCHEMA migration_demo TO migration_app_writer;
GRANT USAGE ON SCHEMA migration_demo TO migration_app_reader;

CREATE TABLE migration_demo.organizations
(
    organization_id bigint PRIMARY KEY,
    organization_code varchar(40) NOT NULL,
    organization_name varchar(200) NOT NULL,
    legal_name varchar(250),
    industry varchar(120),
    headquarters_country varchar(2),
    annual_revenue numeric(18,2),
    employee_count integer,
    active boolean NOT NULL DEFAULT true,
    metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organizations_code_unique UNIQUE (organization_code),
    CONSTRAINT organizations_name_unique UNIQUE (organization_name),
    CONSTRAINT organizations_revenue_nonnegative CHECK (annual_revenue IS NULL OR annual_revenue >= 0),
    CONSTRAINT organizations_employee_count_valid CHECK (employee_count IS NULL OR employee_count >= 0)
);

CREATE TABLE migration_demo.customers
(
    customer_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL,
    external_reference varchar(100) NOT NULL,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    email varchar(320) NOT NULL,
    phone varchar(40),
    customer_status varchar(30) NOT NULL DEFAULT 'active',
    lifetime_value numeric(18,2) NOT NULL DEFAULT 0,
    marketing_opt_in boolean NOT NULL DEFAULT false,
    registered_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_contacted_at timestamp with time zone,
    profile_data jsonb NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT customers_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES migration_demo.organizations (organization_id)
        ON DELETE CASCADE,
    CONSTRAINT customers_reference_unique
        UNIQUE (organization_id, external_reference),
    CONSTRAINT customers_email_unique
        UNIQUE (organization_id, email),
    CONSTRAINT customers_status_valid
        CHECK (customer_status IN ('active', 'inactive', 'prospect', 'suspended')),
    CONSTRAINT customers_lifetime_value_valid
        CHECK (lifetime_value >= 0),
    CONSTRAINT customers_contact_order_valid
        CHECK (last_contacted_at IS NULL OR last_contacted_at >= registered_at)
);

CREATE TABLE migration_demo.addresses
(
    address_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    address_type varchar(20) NOT NULL,
    address_line_1 varchar(200) NOT NULL,
    address_line_2 varchar(200),
    city varchar(120) NOT NULL,
    state_region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code varchar(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    valid_from date NOT NULL DEFAULT CURRENT_DATE,
    valid_until date,
    CONSTRAINT addresses_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES migration_demo.customers (customer_id)
        ON DELETE CASCADE,
    CONSTRAINT addresses_type_valid
        CHECK (address_type IN ('billing', 'shipping', 'office', 'other')),
    CONSTRAINT addresses_country_valid
        CHECK (length(country_code) = 2),
    CONSTRAINT addresses_date_range_valid
        CHECK (valid_until IS NULL OR valid_until >= valid_from)
);

CREATE TABLE migration_demo.products
(
    product_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL,
    sku varchar(80) NOT NULL,
    product_name varchar(240) NOT NULL,
    product_description text,
    category_name varchar(120),
    unit_price numeric(18,2) NOT NULL,
    cost_price numeric(18,2),
    currency_code varchar(3) NOT NULL DEFAULT 'USD',
    stock_quantity integer NOT NULL DEFAULT 0,
    reorder_level integer NOT NULL DEFAULT 0,
    discontinued boolean NOT NULL DEFAULT false,
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES migration_demo.organizations (organization_id)
        ON DELETE CASCADE,
    CONSTRAINT products_sku_unique
        UNIQUE (organization_id, sku),
    CONSTRAINT products_unit_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT products_cost_price_valid
        CHECK (cost_price IS NULL OR cost_price >= 0),
    CONSTRAINT products_stock_valid
        CHECK (stock_quantity >= 0),
    CONSTRAINT products_reorder_valid
        CHECK (reorder_level >= 0),
    CONSTRAINT products_currency_valid
        CHECK (length(currency_code) = 3)
);

CREATE TABLE migration_demo.orders
(
    order_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    billing_address_id bigint,
    shipping_address_id bigint,
    order_number varchar(60) NOT NULL,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    payment_status varchar(30) NOT NULL DEFAULT 'unpaid',
    fulfillment_status varchar(30) NOT NULL DEFAULT 'unfulfilled',
    subtotal numeric(18,2) NOT NULL DEFAULT 0,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    currency_code varchar(3) NOT NULL DEFAULT 'USD',
    placed_at timestamp with time zone,
    fulfilled_at timestamp with time zone,
    cancelled_at timestamp with time zone,
    notes text,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES migration_demo.organizations (organization_id)
        ON DELETE CASCADE,
    CONSTRAINT orders_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES migration_demo.customers (customer_id)
        ON DELETE RESTRICT,
    CONSTRAINT orders_billing_address_fk
        FOREIGN KEY (billing_address_id)
        REFERENCES migration_demo.addresses (address_id)
        ON DELETE RESTRICT,
    CONSTRAINT orders_shipping_address_fk
        FOREIGN KEY (shipping_address_id)
        REFERENCES migration_demo.addresses (address_id)
        ON DELETE RESTRICT,
    CONSTRAINT orders_number_unique
        UNIQUE (organization_id, order_number),
    CONSTRAINT orders_status_valid
        CHECK (order_status IN ('pending', 'confirmed', 'processing', 'completed', 'cancelled')),
    CONSTRAINT orders_payment_status_valid
        CHECK (payment_status IN ('unpaid', 'authorized', 'paid', 'refunded', 'failed')),
    CONSTRAINT orders_fulfillment_status_valid
        CHECK (fulfillment_status IN ('unfulfilled', 'partial', 'fulfilled', 'returned')),
    CONSTRAINT orders_amounts_valid
        CHECK (
            subtotal >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT orders_total_consistent
        CHECK (
            total_amount =
            subtotal - discount_amount + tax_amount + shipping_amount
        ),
    CONSTRAINT orders_placed_date_valid
        CHECK (placed_at IS NULL OR placed_at >= created_at),
    CONSTRAINT orders_fulfilled_date_valid
        CHECK (fulfilled_at IS NULL OR placed_at IS NOT NULL AND fulfilled_at >= placed_at),
    CONSTRAINT orders_cancelled_date_valid
        CHECK (cancelled_at IS NULL OR cancelled_at >= created_at)
);

CREATE TABLE migration_demo.order_items
(
    order_item_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    line_number integer NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    line_total numeric(18,2) NOT NULL,
    product_name_snapshot varchar(240) NOT NULL,
    sku_snapshot varchar(80) NOT NULL,
    item_metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id)
        REFERENCES migration_demo.orders (order_id)
        ON DELETE CASCADE,
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES migration_demo.products (product_id)
        ON DELETE RESTRICT,
    CONSTRAINT order_items_line_unique
        UNIQUE (order_id, line_number),
    CONSTRAINT order_items_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT order_items_unit_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_valid
        CHECK (discount_amount >= 0),
    CONSTRAINT order_items_tax_valid
        CHECK (tax_amount >= 0),
    CONSTRAINT order_items_total_valid
        CHECK (line_total = quantity * unit_price - discount_amount + tax_amount)
);

CREATE TABLE migration_demo.audit_events
(
    audit_event_id bigint PRIMARY KEY,
    organization_id bigint,
    customer_id bigint,
    order_id bigint,
    actor_name varchar(200) NOT NULL,
    event_type varchar(80) NOT NULL,
    event_source varchar(80) NOT NULL,
    event_description text,
    request_identifier varchar(120),
    event_payload jsonb NOT NULL DEFAULT '{}'::jsonb,
    occurred_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES migration_demo.organizations (organization_id)
        ON DELETE SET NULL,
    CONSTRAINT audit_events_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES migration_demo.customers (customer_id)
        ON DELETE SET NULL,
    CONSTRAINT audit_events_order_fk
        FOREIGN KEY (order_id)
        REFERENCES migration_demo.orders (order_id)
        ON DELETE SET NULL,
    CONSTRAINT audit_events_type_valid
        CHECK (length(trim(event_type)) > 0),
    CONSTRAINT audit_events_source_valid
        CHECK (length(trim(event_source)) > 0)
);

CREATE INDEX customers_organization_status_idx
    ON migration_demo.customers (organization_id, customer_status);

CREATE INDEX customers_last_contacted_idx
    ON migration_demo.customers (last_contacted_at DESC NULLS LAST);

CREATE INDEX addresses_customer_type_idx
    ON migration_demo.addresses (customer_id, address_type);

CREATE INDEX products_organization_category_idx
    ON migration_demo.products (organization_id, category_name);

CREATE INDEX products_available_stock_idx
    ON migration_demo.products (organization_id, stock_quantity)
    WHERE discontinued = false;

CREATE INDEX orders_customer_created_idx
    ON migration_demo.orders (customer_id, created_at DESC);

CREATE INDEX orders_organization_status_idx
    ON migration_demo.orders (organization_id, order_status, created_at DESC);

CREATE INDEX orders_payment_status_idx
    ON migration_demo.orders (payment_status)
    WHERE payment_status <> 'paid';

CREATE INDEX order_items_product_idx
    ON migration_demo.order_items (product_id);

CREATE INDEX audit_events_organization_time_idx
    ON migration_demo.audit_events (organization_id, occurred_at DESC);

CREATE INDEX audit_events_order_time_idx
    ON migration_demo.audit_events (order_id, occurred_at DESC);

CREATE VIEW migration_demo.order_financial_summary AS
SELECT
    o.order_id,
    o.organization_id,
    o.customer_id,
    o.order_number,
    o.order_status,
    o.payment_status,
    o.subtotal,
    o.discount_amount,
    o.tax_amount,
    o.shipping_amount,
    o.total_amount,
    COALESCE(SUM(oi.quantity), 0) AS total_units,
    COUNT(oi.order_item_id) AS item_count,
    CASE
        WHEN o.total_amount = 0 THEN 0::numeric
        ELSE ROUND(
            (
                (o.total_amount - o.discount_amount)
                / NULLIF(o.total_amount, 0)
            ) * 100,
            2
        )
    END AS retained_value_percentage,
    CASE
        WHEN o.order_status = 'cancelled' THEN 'closed'
        WHEN o.fulfillment_status = 'fulfilled'
             AND o.payment_status = 'paid' THEN 'completed'
        WHEN o.payment_status = 'failed' THEN 'requires_attention'
        ELSE 'in_progress'
    END AS operational_state,
    o.created_at,
    o.updated_at
FROM migration_demo.orders AS o
LEFT JOIN migration_demo.order_items AS oi
    ON oi.order_id = o.order_id
GROUP BY
    o.order_id,
    o.organization_id,
    o.customer_id,
    o.order_number,
    o.order_status,
    o.payment_status,
    o.subtotal,
    o.discount_amount,
    o.tax_amount,
    o.shipping_amount,
    o.total_amount,
    o.fulfillment_status,
    o.created_at,
    o.updated_at;

CREATE VIEW migration_demo.customer_activity_summary AS
SELECT
    c.customer_id,
    c.organization_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email,
    c.customer_status,
    COUNT(DISTINCT o.order_id) AS order_count,
    COALESCE(SUM(o.total_amount), 0::numeric) AS total_order_value,
    MAX(o.created_at) AS last_order_at,
    COUNT(DISTINCT ae.audit_event_id) AS audit_event_count,
    CASE
        WHEN COUNT(DISTINCT o.order_id) = 0 THEN 'no_orders'
        WHEN MAX(o.created_at) < CURRENT_TIMESTAMP - INTERVAL '365 days'
            THEN 'dormant'
        WHEN COALESCE(SUM(o.total_amount), 0::numeric) >= 10000
            THEN 'high_value'
        WHEN COUNT(DISTINCT o.order_id) >= 5
            THEN 'repeat_customer'
        ELSE 'active_customer'
    END AS engagement_segment,
    CASE
        WHEN c.marketing_opt_in
             AND c.customer_status = 'active'
             AND (
                 MAX(o.created_at) IS NULL
                 OR MAX(o.created_at) >= CURRENT_TIMESTAMP - INTERVAL '180 days'
             )
            THEN true
        ELSE false
    END AS eligible_for_marketing
FROM migration_demo.customers AS c
LEFT JOIN migration_demo.orders AS o
    ON o.customer_id = c.customer_id
LEFT JOIN migration_demo.audit_events AS ae
    ON ae.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.organization_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email,
    c.customer_status,
    c.marketing_opt_in;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON ALL TABLES IN SCHEMA migration_demo
    TO migration_app_owner;

GRANT SELECT, INSERT, UPDATE
    ON migration_demo.organizations,
       migration_demo.customers,
       migration_demo.addresses,
       migration_demo.products,
       migration_demo.orders,
       migration_demo.order_items,
       migration_demo.audit_events
    TO migration_app_writer;

GRANT SELECT
    ON migration_demo.order_financial_summary,
       migration_demo.customer_activity_summary
    TO migration_app_writer;

GRANT SELECT
    ON ALL TABLES IN SCHEMA migration_demo
    TO migration_app_reader;

REVOKE INSERT, UPDATE, DELETE
    ON migration_demo.order_financial_summary,
       migration_demo.customer_activity_summary
    FROM migration_app_writer;

REVOKE INSERT, UPDATE, DELETE
    ON ALL TABLES IN SCHEMA migration_demo
    FROM migration_app_reader;

GRANT USAGE, SELECT
    ON ALL SEQUENCES IN SCHEMA migration_demo
    TO migration_app_owner;

GRANT USAGE, SELECT
    ON ALL SEQUENCES IN SCHEMA migration_demo
    TO migration_app_writer;