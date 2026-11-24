DROP VIEW IF EXISTS migration_lab.v_customer_order_summary;
DROP VIEW IF EXISTS migration_lab.v_product_inventory;
DROP VIEW IF EXISTS migration_lab.v_monthly_revenue;
DROP FUNCTION IF EXISTS migration_lab.calculate_order_total(integer);
DROP TABLE IF EXISTS migration_lab.audit_events;
DROP TABLE IF EXISTS migration_lab.order_items;
DROP TABLE IF EXISTS migration_lab.orders;
DROP TABLE IF EXISTS migration_lab.inventory_movements;
DROP TABLE IF EXISTS migration_lab.products;
DROP TABLE IF EXISTS migration_lab.product_categories;
DROP TABLE IF EXISTS migration_lab.categories;
DROP TABLE IF EXISTS migration_lab.customers;
DROP TABLE IF EXISTS migration_lab.addresses;
DROP TABLE IF EXISTS migration_lab.payment_transactions;
DROP TABLE IF EXISTS migration_lab.shipping_events;
DROP TABLE IF EXISTS migration_lab.warehouses;
DROP TABLE IF EXISTS migration_lab.accounts;
DROP SCHEMA IF EXISTS migration_lab;
DROP ROLE IF EXISTS migration_readonly;
DROP ROLE IF EXISTS migration_writer;
DROP ROLE IF EXISTS migration_owner;

CREATE ROLE migration_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE migration_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE migration_readonly
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE SCHEMA migration_lab;

CREATE TABLE migration_lab.accounts (
    account_id integer PRIMARY KEY,
    account_name varchar(160) NOT NULL,
    account_status varchar(30) NOT NULL DEFAULT 'active',
    account_created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    account_metadata text,
    CONSTRAINT accounts_status_valid
        CHECK (account_status IN ('active', 'suspended', 'closed')),
    CONSTRAINT accounts_name_not_blank
        CHECK (length(btrim(account_name)) > 0)
);

CREATE TABLE migration_lab.customers (
    customer_id integer PRIMARY KEY,
    account_id integer NOT NULL REFERENCES migration_lab.accounts(account_id),
    external_reference varchar(100) NOT NULL,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    email_address varchar(320) NOT NULL,
    phone_number varchar(40),
    customer_status varchar(30) NOT NULL DEFAULT 'active',
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_reference_unique
        UNIQUE (account_id, external_reference),
    CONSTRAINT customers_email_unique
        UNIQUE (email_address),
    CONSTRAINT customers_status_valid
        CHECK (customer_status IN ('active', 'inactive', 'blocked')),
    CONSTRAINT customers_email_not_blank
        CHECK (length(btrim(email_address)) > 3)
);

CREATE TABLE migration_lab.addresses (
    address_id integer PRIMARY KEY,
    customer_id integer NOT NULL REFERENCES migration_lab.customers(customer_id),
    address_type varchar(30) NOT NULL,
    address_line_one varchar(200) NOT NULL,
    address_line_two varchar(200),
    city varchar(120) NOT NULL,
    region_name varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code varchar(3) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    CONSTRAINT addresses_type_valid
        CHECK (address_type IN ('billing', 'shipping', 'other')),
    CONSTRAINT addresses_country_valid
        CHECK (country_code = upper(country_code)),
    CONSTRAINT addresses_line_not_blank
        CHECK (length(btrim(address_line_one)) > 0)
);

CREATE TABLE migration_lab.categories (
    category_id integer PRIMARY KEY,
    parent_category_id integer REFERENCES migration_lab.categories(category_id),
    category_name varchar(150) NOT NULL,
    category_description text,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT categories_name_unique
        UNIQUE (category_name),
    CONSTRAINT categories_not_self_parented
        CHECK (parent_category_id IS NULL OR parent_category_id <> category_id)
);

CREATE TABLE migration_lab.product_categories (
    product_category_id integer PRIMARY KEY,
    category_id integer NOT NULL REFERENCES migration_lab.categories(category_id),
    category_code varchar(50) NOT NULL,
    category_label varchar(150) NOT NULL,
    display_order integer NOT NULL DEFAULT 0,
    CONSTRAINT product_categories_code_unique
        UNIQUE (category_id, category_code),
    CONSTRAINT product_categories_order_valid
        CHECK (display_order >= 0)
);

CREATE TABLE migration_lab.products (
    product_id integer PRIMARY KEY,
    product_category_id integer NOT NULL
        REFERENCES migration_lab.product_categories(product_category_id),
    sku varchar(80) NOT NULL,
    product_name varchar(200) NOT NULL,
    product_description text,
    unit_price numeric(14,2) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    product_status varchar(30) NOT NULL DEFAULT 'available',
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    retired_at timestamptz,
    CONSTRAINT products_sku_unique
        UNIQUE (sku),
    CONSTRAINT products_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT products_tax_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT products_status_valid
        CHECK (product_status IN ('available', 'unavailable', 'retired')),
    CONSTRAINT products_retirement_consistent
        CHECK (
            (product_status = 'retired' AND retired_at IS NOT NULL)
            OR
            (product_status <> 'retired' AND retired_at IS NULL)
        )
);

CREATE TABLE migration_lab.warehouses (
    warehouse_id integer PRIMARY KEY,
    warehouse_code varchar(40) NOT NULL,
    warehouse_name varchar(160) NOT NULL,
    city varchar(120) NOT NULL,
    region_name varchar(120),
    country_code varchar(3) NOT NULL,
    capacity_units bigint NOT NULL DEFAULT 0,
    warehouse_status varchar(30) NOT NULL DEFAULT 'operational',
    CONSTRAINT warehouses_code_unique
        UNIQUE (warehouse_code),
    CONSTRAINT warehouses_capacity_valid
        CHECK (capacity_units >= 0),
    CONSTRAINT warehouses_status_valid
        CHECK (warehouse_status IN ('operational', 'maintenance', 'closed'))
);

CREATE TABLE migration_lab.inventory_movements (
    movement_id integer PRIMARY KEY,
    warehouse_id integer NOT NULL REFERENCES migration_lab.warehouses(warehouse_id),
    product_id integer NOT NULL REFERENCES migration_lab.products(product_id),
    movement_type varchar(30) NOT NULL,
    quantity integer NOT NULL,
    reference_code varchar(100),
    movement_time timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    notes text,
    CONSTRAINT inventory_movement_type_valid
        CHECK (movement_type IN ('receipt', 'shipment', 'adjustment', 'return')),
    CONSTRAINT inventory_quantity_valid
        CHECK (quantity <> 0)
);

CREATE TABLE migration_lab.orders (
    order_id integer PRIMARY KEY,
    customer_id integer NOT NULL REFERENCES migration_lab.customers(customer_id),
    billing_address_id integer REFERENCES migration_lab.addresses(address_id),
    shipping_address_id integer REFERENCES migration_lab.addresses(address_id),
    order_number varchar(80) NOT NULL,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    currency_code varchar(3) NOT NULL DEFAULT 'USD',
    ordered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at timestamptz,
    notes text,
    CONSTRAINT orders_number_unique
        UNIQUE (order_number),
    CONSTRAINT orders_status_valid
        CHECK (order_status IN ('pending', 'paid', 'packed', 'shipped', 'completed', 'cancelled')),
    CONSTRAINT orders_currency_valid
        CHECK (currency_code = upper(currency_code)),
    CONSTRAINT orders_fulfillment_valid
        CHECK (
            fulfilled_at IS NULL
            OR fulfilled_at >= ordered_at
        )
);

CREATE TABLE migration_lab.order_items (
    order_item_id integer PRIMARY KEY,
    order_id integer NOT NULL REFERENCES migration_lab.orders(order_id),
    product_id integer NOT NULL REFERENCES migration_lab.products(product_id),
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    CONSTRAINT order_items_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT order_items_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_valid
        CHECK (discount_amount >= 0),
    CONSTRAINT order_items_tax_valid
        CHECK (tax_amount >= 0),
    CONSTRAINT order_items_product_once
        UNIQUE (order_id, product_id)
);

CREATE TABLE migration_lab.payment_transactions (
    payment_id integer PRIMARY KEY,
    order_id integer NOT NULL REFERENCES migration_lab.orders(order_id),
    transaction_reference varchar(120) NOT NULL,
    payment_method varchar(40) NOT NULL,
    payment_status varchar(30) NOT NULL,
    amount numeric(14,2) NOT NULL,
    processed_at timestamptz,
    failure_reason text,
    CONSTRAINT payment_reference_unique
        UNIQUE (transaction_reference),
    CONSTRAINT payment_method_valid
        CHECK (payment_method IN ('card', 'bank_transfer', 'wallet', 'cash')),
    CONSTRAINT payment_status_valid
        CHECK (payment_status IN ('authorized', 'captured', 'failed', 'refunded')),
    CONSTRAINT payment_amount_valid
        CHECK (amount > 0),
    CONSTRAINT payment_processing_consistent
        CHECK (
            (payment_status = 'failed' AND failure_reason IS NOT NULL)
            OR
            (payment_status <> 'failed')
        )
);

CREATE TABLE migration_lab.shipping_events (
    shipping_event_id integer PRIMARY KEY,
    order_id integer NOT NULL REFERENCES migration_lab.orders(order_id),
    carrier_name varchar(100) NOT NULL,
    tracking_number varchar(160),
    event_status varchar(40) NOT NULL,
    event_location varchar(200),
    event_time timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    event_description text,
    CONSTRAINT shipping_event_status_valid
        CHECK (event_status IN ('label_created', 'in_transit', 'delivered', 'exception', 'returned'))
);

CREATE TABLE migration_lab.audit_events (
    audit_event_id bigint PRIMARY KEY,
    account_id integer REFERENCES migration_lab.accounts(account_id),
    event_type varchar(80) NOT NULL,
    entity_name varchar(100) NOT NULL,
    entity_identifier varchar(120),
    event_message text NOT NULL,
    event_time timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    source_ip text,
    CONSTRAINT audit_event_type_not_blank
        CHECK (length(btrim(event_type)) > 0),
    CONSTRAINT audit_entity_name_not_blank
        CHECK (length(btrim(entity_name)) > 0)
);

CREATE INDEX products_category_status_idx
    ON migration_lab.products (product_category_id, product_status);

CREATE INDEX customers_account_status_idx
    ON migration_lab.customers (account_id, customer_status);

CREATE INDEX addresses_customer_primary_idx
    ON migration_lab.addresses (customer_id, is_primary);

CREATE INDEX inventory_product_time_idx
    ON migration_lab.inventory_movements (product_id, movement_time DESC);

CREATE INDEX orders_customer_time_idx
    ON migration_lab.orders (customer_id, ordered_at DESC);

CREATE INDEX orders_status_time_idx
    ON migration_lab.orders (order_status, ordered_at DESC);

CREATE INDEX order_items_product_idx
    ON migration_lab.order_items (product_id);

CREATE INDEX payments_order_status_idx
    ON migration_lab.payment_transactions (order_id, payment_status);

CREATE INDEX shipping_order_time_idx
    ON migration_lab.shipping_events (order_id, event_time DESC);

CREATE INDEX audit_entity_time_idx
    ON migration_lab.audit_events (entity_name, entity_identifier, event_time DESC);

CREATE FUNCTION migration_lab.calculate_order_total(input_order_id integer)
RETURNS numeric(16,2)
LANGUAGE SQL
STABLE
AS $function$
    SELECT COALESCE(
        SUM(
            (
                (oi.quantity * oi.unit_price)
                - oi.discount_amount
                + oi.tax_amount
            )
        ),
        0
    )::numeric(16,2)
    FROM migration_lab.order_items AS oi
    WHERE oi.order_id = input_order_id
$function$;

CREATE VIEW migration_lab.v_customer_order_summary AS
SELECT
    c.customer_id,
    c.external_reference,
    c.first_name || ' ' || c.last_name AS customer_name,
    c.email_address,
    COUNT(o.order_id)::bigint AS order_count,
    COUNT(o.order_id) FILTER (WHERE o.order_status = 'completed')::bigint
        AS completed_order_count,
    COALESCE(
        SUM(
            (
                SELECT migration_lab.calculate_order_total(o.order_id)
            )
        ),
        0
    )::numeric(16,2) AS lifetime_value,
    MAX(o.ordered_at) AS most_recent_order_at
FROM migration_lab.customers AS c
LEFT JOIN migration_lab.orders AS o
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email_address;

CREATE VIEW migration_lab.v_product_inventory AS
SELECT
    p.product_id,
    p.sku,
    p.product_name,
    pc.category_label,
    COALESCE(
        SUM(
            CASE
                WHEN im.movement_type IN ('receipt', 'return')
                    THEN im.quantity
                WHEN im.movement_type IN ('shipment', 'adjustment')
                    THEN -im.quantity
                ELSE 0
            END
        ),
        0
    )::bigint AS estimated_inventory_units,
    COUNT(im.movement_id)::bigint AS movement_count,
    MAX(im.movement_time) AS latest_movement_at
FROM migration_lab.products AS p
JOIN migration_lab.product_categories AS pc
    ON pc.product_category_id = p.product_category_id
LEFT JOIN migration_lab.inventory_movements AS im
    ON im.product_id = p.product_id
GROUP BY
    p.product_id,
    p.sku,
    p.product_name,
    pc.category_label;

CREATE VIEW migration_lab.v_monthly_revenue AS
SELECT
    date_trunc('month', o.ordered_at)::date AS revenue_month,
    o.currency_code,
    COUNT(DISTINCT o.order_id)::bigint AS order_count,
    COUNT(DISTINCT o.customer_id)::bigint AS customer_count,
    COALESCE(SUM(oi.quantity), 0)::bigint AS units_sold,
    COALESCE(
        SUM(
            oi.quantity * oi.unit_price
            - oi.discount_amount
            + oi.tax_amount
        ),
        0
    )::numeric(18,2) AS gross_revenue,
    COALESCE(
        AVG(
            oi.quantity * oi.unit_price
            - oi.discount_amount
            + oi.tax_amount
        ),
        0
    )::numeric(18,2) AS average_line_value
FROM migration_lab.orders AS o
JOIN migration_lab.order_items AS oi
    ON oi.order_id = o.order_id
WHERE o.order_status IN ('paid', 'packed', 'shipped', 'completed')
GROUP BY
    date_trunc('month', o.ordered_at)::date,
    o.currency_code;

GRANT USAGE ON SCHEMA migration_lab TO migration_readonly;
GRANT USAGE ON SCHEMA migration_lab TO migration_writer;
GRANT SELECT ON ALL TABLES IN SCHEMA migration_lab TO migration_readonly;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA migration_lab TO migration_readonly;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA migration_lab TO migration_writer;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA migration_lab TO migration_writer;
GRANT EXECUTE ON FUNCTION migration_lab.calculate_order_total(integer) TO migration_readonly;
GRANT EXECUTE ON FUNCTION migration_lab.calculate_order_total(integer) TO migration_writer;
GRANT SELECT ON migration_lab.v_customer_order_summary TO migration_readonly;
GRANT SELECT ON migration_lab.v_product_inventory TO migration_readonly;
GRANT SELECT ON migration_lab.v_monthly_revenue TO migration_readonly;
GRANT SELECT ON migration_lab.v_customer_order_summary TO migration_writer;
GRANT SELECT ON migration_lab.v_product_inventory TO migration_writer;
GRANT SELECT ON migration_lab.v_monthly_revenue TO migration_writer;
REVOKE INSERT, UPDATE, DELETE, TRUNCATE ON migration_lab.v_customer_order_summary FROM migration_readonly;
REVOKE INSERT, UPDATE, DELETE, TRUNCATE ON migration_lab.v_product_inventory FROM migration_readonly;
REVOKE INSERT, UPDATE, DELETE, TRUNCATE ON migration_lab.v_monthly_revenue FROM migration_readonly;