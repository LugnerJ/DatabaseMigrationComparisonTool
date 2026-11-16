CREATE SCHEMA IF NOT EXISTS complex_migration;

DROP TABLE IF EXISTS complex_migration.audit_events;
DROP TABLE IF EXISTS complex_migration.payment_transactions;
DROP TABLE IF EXISTS complex_migration.order_items;
DROP TABLE IF EXISTS complex_migration.orders;
DROP TABLE IF EXISTS complex_migration.product_tags;
DROP TABLE IF EXISTS complex_migration.products;
DROP TABLE IF EXISTS complex_migration.tags;
DROP TABLE IF EXISTS complex_migration.inventory_movements;
DROP TABLE IF EXISTS complex_migration.warehouses;
DROP TABLE IF EXISTS complex_migration.customer_addresses;
DROP TABLE IF EXISTS complex_migration.customers;

DROP ROLE IF EXISTS complex_app;
DROP ROLE IF EXISTS complex_readonly;
DROP ROLE IF EXISTS complex_reporting;

CREATE ROLE complex_app
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE complex_readonly
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE complex_reporting
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE TABLE complex_migration.customers (
    customer_id bigserial PRIMARY KEY,
    external_reference varchar(120) NOT NULL UNIQUE,
    email varchar(320) NOT NULL UNIQUE,
    display_name varchar(200) NOT NULL,
    phone_number varchar(40),
    status varchar(30) NOT NULL DEFAULT 'active',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_login_at timestamptz,
    CONSTRAINT customers_status_allowed
        CHECK (status IN ('active', 'inactive', 'suspended', 'pending'))
);

CREATE TABLE complex_migration.customer_addresses (
    address_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL,
    address_type varchar(30) NOT NULL,
    recipient_name varchar(200) NOT NULL,
    address_line_1 varchar(200) NOT NULL,
    address_line_2 varchar(200),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    is_default boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_addresses_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES complex_migration.customers(customer_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT customer_addresses_type_allowed
        CHECK (address_type IN ('billing', 'shipping', 'other'))
);

CREATE TABLE complex_migration.warehouses (
    warehouse_id bigserial PRIMARY KEY,
    warehouse_code varchar(40) NOT NULL UNIQUE,
    warehouse_name varchar(160) NOT NULL,
    timezone_name varchar(80) NOT NULL DEFAULT 'UTC',
    contact_email varchar(320),
    capacity_units integer NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    configuration jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT warehouses_capacity_nonnegative
        CHECK (capacity_units >= 0)
);

CREATE TABLE complex_migration.products (
    product_id bigserial PRIMARY KEY,
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    description text,
    unit_price numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    weight_grams numeric(12,3),
    active boolean NOT NULL DEFAULT true,
    product_metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT products_weight_nonnegative
        CHECK (weight_grams IS NULL OR weight_grams >= 0)
);

CREATE TABLE complex_migration.tags (
    tag_id bigserial PRIMARY KEY,
    tag_name varchar(100) NOT NULL UNIQUE,
    tag_description text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE complex_migration.product_tags (
    product_id bigint NOT NULL,
    tag_id bigint NOT NULL,
    assigned_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    assigned_by varchar(160),
    PRIMARY KEY (product_id, tag_id),
    CONSTRAINT product_tags_product_fk
        FOREIGN KEY (product_id)
        REFERENCES complex_migration.products(product_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT product_tags_tag_fk
        FOREIGN KEY (tag_id)
        REFERENCES complex_migration.tags(tag_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE complex_migration.orders (
    order_id bigserial PRIMARY KEY,
    order_number varchar(60) NOT NULL UNIQUE,
    customer_id bigint NOT NULL,
    billing_address_id bigint,
    shipping_address_id bigint,
    order_status varchar(30) NOT NULL DEFAULT 'placed',
    payment_status varchar(30) NOT NULL DEFAULT 'pending',
    fulfillment_status varchar(30) NOT NULL DEFAULT 'unfulfilled',
    subtotal numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    notes text,
    placed_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES complex_migration.customers(customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT orders_billing_address_fk
        FOREIGN KEY (billing_address_id)
        REFERENCES complex_migration.customer_addresses(address_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT orders_shipping_address_fk
        FOREIGN KEY (shipping_address_id)
        REFERENCES complex_migration.customer_addresses(address_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT orders_status_allowed
        CHECK (order_status IN ('draft', 'placed', 'confirmed', 'cancelled', 'completed')),
    CONSTRAINT orders_payment_status_allowed
        CHECK (payment_status IN ('pending', 'authorized', 'captured', 'refunded', 'failed')),
    CONSTRAINT orders_fulfillment_status_allowed
        CHECK (fulfillment_status IN ('unfulfilled', 'processing', 'shipped', 'delivered', 'returned')),
    CONSTRAINT orders_amounts_nonnegative
        CHECK (
            subtotal >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND discount_amount >= 0
            AND total_amount >= 0
        )
);

CREATE TABLE complex_migration.order_items (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    warehouse_id bigint,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    item_metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id)
        REFERENCES complex_migration.orders(order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES complex_migration.products(product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT order_items_warehouse_fk
        FOREIGN KEY (warehouse_id)
        REFERENCES complex_migration.warehouses(warehouse_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT order_items_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT order_items_amounts_valid
        CHECK (
            unit_price >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND line_total >= 0
        )
);

CREATE TABLE complex_migration.payment_transactions (
    transaction_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL,
    transaction_reference varchar(160) NOT NULL UNIQUE,
    provider_name varchar(80) NOT NULL,
    transaction_type varchar(30) NOT NULL,
    transaction_status varchar(30) NOT NULL,
    amount numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    provider_response jsonb NOT NULL DEFAULT '{}'::jsonb,
    processed_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transactions_order_fk
        FOREIGN KEY (order_id)
        REFERENCES complex_migration.orders(order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT payment_transactions_type_allowed
        CHECK (transaction_type IN ('authorization', 'capture', 'refund', 'void')),
    CONSTRAINT payment_transactions_status_allowed
        CHECK (transaction_status IN ('pending', 'successful', 'failed', 'cancelled')),
    CONSTRAINT payment_transactions_amount_positive
        CHECK (amount > 0)
);

CREATE TABLE complex_migration.inventory_movements (
    movement_id bigserial PRIMARY KEY,
    product_id bigint NOT NULL,
    warehouse_id bigint NOT NULL,
    movement_type varchar(30) NOT NULL,
    quantity integer NOT NULL,
    reference_type varchar(50),
    reference_id bigint,
    reason text,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    recorded_by varchar(160),
    movement_metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT inventory_movements_product_fk
        FOREIGN KEY (product_id)
        REFERENCES complex_migration.products(product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT inventory_movements_warehouse_fk
        FOREIGN KEY (warehouse_id)
        REFERENCES complex_migration.warehouses(warehouse_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT inventory_movements_type_allowed
        CHECK (movement_type IN ('receipt', 'sale', 'return', 'adjustment', 'transfer')),
    CONSTRAINT inventory_movements_quantity_nonzero
        CHECK (quantity <> 0)
);

CREATE TABLE complex_migration.audit_events (
    audit_event_id bigserial PRIMARY KEY,
    actor_name varchar(160),
    event_action varchar(100) NOT NULL,
    entity_name varchar(120) NOT NULL,
    entity_id bigint,
    request_id varchar(120),
    source_ip varchar(64),
    event_payload jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

DROP INDEX IF EXISTS complex_migration.orders_customer_status_idx;
DROP INDEX IF EXISTS complex_migration.order_items_product_idx;
DROP INDEX IF EXISTS complex_migration.inventory_movements_lookup_idx;
DROP INDEX IF EXISTS complex_migration.audit_events_entity_idx;
DROP INDEX IF EXISTS complex_migration.customers_status_idx;

CREATE INDEX orders_customer_status_idx
    ON complex_migration.orders (customer_id, order_status, placed_at DESC);

CREATE INDEX order_items_product_idx
    ON complex_migration.order_items (product_id, created_at DESC);

CREATE INDEX inventory_movements_lookup_idx
    ON complex_migration.inventory_movements (product_id, warehouse_id, occurred_at DESC);

CREATE INDEX audit_events_entity_idx
    ON complex_migration.audit_events (entity_name, entity_id, created_at DESC);

CREATE INDEX customers_status_idx
    ON complex_migration.customers (status, created_at DESC);

CREATE INDEX products_active_name_idx
    ON complex_migration.products (active, product_name);

CREATE INDEX payment_transactions_order_status_idx
    ON complex_migration.payment_transactions (order_id, transaction_status, processed_at DESC);

GRANT USAGE ON SCHEMA complex_migration TO complex_app;
GRANT USAGE ON SCHEMA complex_migration TO complex_readonly;
GRANT USAGE ON SCHEMA complex_migration TO complex_reporting;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON ALL TABLES IN SCHEMA complex_migration
    TO complex_app;

GRANT SELECT
    ON ALL TABLES IN SCHEMA complex_migration
    TO complex_readonly;

GRANT SELECT
    ON complex_migration.customers,
         complex_migration.products,
         complex_migration.tags,
         complex_migration.orders,
         complex_migration.order_items,
         complex_migration.payment_transactions,
         complex_migration.warehouses,
         complex_migration.inventory_movements
    TO complex_reporting;

GRANT USAGE, SELECT
    ON ALL SEQUENCES IN SCHEMA complex_migration
    TO complex_app;

GRANT USAGE, SELECT
    ON ALL SEQUENCES IN SCHEMA complex_migration
    TO complex_reporting;

REVOKE INSERT, UPDATE, DELETE
    ON ALL TABLES IN SCHEMA complex_migration
    FROM complex_readonly;

REVOKE TRUNCATE, REFERENCES, TRIGGER
    ON ALL TABLES IN SCHEMA complex_migration
    FROM complex_readonly;

REVOKE CREATE
    ON SCHEMA complex_migration
    FROM PUBLIC;

REVOKE ALL
    ON ALL TABLES IN SCHEMA complex_migration
    FROM PUBLIC;

REVOKE ALL
    ON ALL SEQUENCES IN SCHEMA complex_migration
    FROM PUBLIC;