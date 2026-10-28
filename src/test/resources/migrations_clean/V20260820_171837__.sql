DROP VIEW IF EXISTS commerce_migration.customer_order_summary;
DROP VIEW IF EXISTS commerce_migration.inventory_position_summary;
DROP TABLE IF EXISTS commerce_migration.payment_transactions;
DROP TABLE IF EXISTS commerce_migration.shipments;
DROP TABLE IF EXISTS commerce_migration.order_items;
DROP TABLE IF EXISTS commerce_migration.orders;
DROP TABLE IF EXISTS commerce_migration.inventory_movements;
DROP TABLE IF EXISTS commerce_migration.products;
DROP TABLE IF EXISTS commerce_migration.customers;
DROP TABLE IF EXISTS commerce_migration.warehouses;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_runtime;
DROP ROLE IF EXISTS app_owner;

CREATE SCHEMA IF NOT EXISTS commerce_migration;

CREATE ROLE app_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    CREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE app_runtime
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE app_readonly
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT;

GRANT USAGE ON SCHEMA commerce_migration TO app_runtime;
GRANT USAGE ON SCHEMA commerce_migration TO app_readonly;
GRANT app_readonly TO app_runtime;

CREATE TABLE commerce_migration.customers
(
    customer_id              bigint PRIMARY KEY,
    external_reference       varchar(120) NOT NULL UNIQUE,
    first_name               varchar(100) NOT NULL,
    last_name                varchar(100) NOT NULL,
    email_address            varchar(320) NOT NULL UNIQUE,
    phone_number             varchar(40),
    status                   varchar(30) NOT NULL DEFAULT 'active',
    marketing_opt_in         boolean NOT NULL DEFAULT false,
    registered_at            timestamptz NOT NULL DEFAULT now(),
    updated_at               timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT customers_status_allowed
        CHECK (status IN ('active', 'inactive', 'blocked')),
    CONSTRAINT customers_email_nonempty
        CHECK (length(trim(email_address)) > 3),
    CONSTRAINT customers_name_nonempty
        CHECK (length(trim(first_name)) > 0 AND length(trim(last_name)) > 0)
);

CREATE TABLE commerce_migration.warehouses
(
    warehouse_id             bigint PRIMARY KEY,
    warehouse_code           varchar(40) NOT NULL UNIQUE,
    warehouse_name           varchar(160) NOT NULL,
    street_address           varchar(240) NOT NULL,
    address_locality         varchar(120) NOT NULL,
    address_region           varchar(120),
    postal_code              varchar(30) NOT NULL,
    country_code             char(2) NOT NULL,
    timezone_name            varchar(80) NOT NULL DEFAULT 'UTC',
    active                   boolean NOT NULL DEFAULT true,
    created_at               timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT warehouses_country_code_format
        CHECK (country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT warehouses_code_nonempty
        CHECK (length(trim(warehouse_code)) > 0)
);

CREATE TABLE commerce_migration.products
(
    product_id               bigint PRIMARY KEY,
    sku                      varchar(80) NOT NULL UNIQUE,
    product_name             varchar(220) NOT NULL,
    description              text,
    category_name            varchar(120) NOT NULL,
    unit_price               numeric(14,2) NOT NULL,
    currency_code            char(3) NOT NULL DEFAULT 'USD',
    weight_grams             numeric(12,3),
    active                   boolean NOT NULL DEFAULT true,
    created_at               timestamptz NOT NULL DEFAULT now(),
    updated_at               timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT products_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT products_weight_positive
        CHECK (weight_grams IS NULL OR weight_grams > 0),
    CONSTRAINT products_currency_format
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT products_name_nonempty
        CHECK (length(trim(product_name)) > 0)
);

CREATE TABLE commerce_migration.inventory_movements
(
    movement_id              bigint PRIMARY KEY,
    product_id               bigint NOT NULL,
    warehouse_id             bigint NOT NULL,
    movement_type            varchar(30) NOT NULL,
    quantity                 numeric(14,3) NOT NULL,
    reference_code           varchar(100),
    notes                    text,
    occurred_at              timestamptz NOT NULL DEFAULT now(),
    recorded_by              varchar(120) NOT NULL,
    CONSTRAINT inventory_movements_product_fk
        FOREIGN KEY (product_id)
        REFERENCES commerce_migration.products (product_id)
        ON UPDATE CASCADE,
    CONSTRAINT inventory_movements_warehouse_fk
        FOREIGN KEY (warehouse_id)
        REFERENCES commerce_migration.warehouses (warehouse_id)
        ON UPDATE CASCADE,
    CONSTRAINT inventory_movements_type_allowed
        CHECK (movement_type IN ('receipt', 'shipment', 'adjustment', 'return', 'transfer')),
    CONSTRAINT inventory_movements_quantity_positive
        CHECK (quantity > 0)
);

CREATE TABLE commerce_migration.orders
(
    order_id                 bigint PRIMARY KEY,
    customer_id              bigint NOT NULL,
    order_number             varchar(50) NOT NULL UNIQUE,
    order_status             varchar(30) NOT NULL DEFAULT 'pending',
    payment_status           varchar(30) NOT NULL DEFAULT 'unpaid',
    fulfillment_status       varchar(30) NOT NULL DEFAULT 'unfulfilled',
    currency_code            char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount          numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount               numeric(14,2) NOT NULL DEFAULT 0,
    shipping_amount          numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount          numeric(14,2) NOT NULL DEFAULT 0,
    total_amount             numeric(14,2) NOT NULL DEFAULT 0,
    placed_at                timestamptz,
    created_at               timestamptz NOT NULL DEFAULT now(),
    updated_at               timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT orders_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES commerce_migration.customers (customer_id)
        ON UPDATE CASCADE,
    CONSTRAINT orders_status_allowed
        CHECK (order_status IN ('pending', 'confirmed', 'processing', 'completed', 'cancelled')),
    CONSTRAINT orders_payment_status_allowed
        CHECK (payment_status IN ('unpaid', 'authorized', 'paid', 'refunded', 'failed')),
    CONSTRAINT orders_fulfillment_status_allowed
        CHECK (fulfillment_status IN ('unfulfilled', 'partially_fulfilled', 'fulfilled', 'returned')),
    CONSTRAINT orders_amounts_nonnegative
        CHECK (
            subtotal_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND discount_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT orders_currency_format
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE commerce_migration.order_items
(
    order_item_id            bigint PRIMARY KEY,
    order_id                 bigint NOT NULL,
    product_id               bigint NOT NULL,
    quantity                 numeric(12,3) NOT NULL,
    unit_price               numeric(14,2) NOT NULL,
    discount_amount          numeric(14,2) NOT NULL DEFAULT 0,
    line_total               numeric(14,2) NOT NULL,
    item_status              varchar(30) NOT NULL DEFAULT 'open',
    created_at               timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id)
        REFERENCES commerce_migration.orders (order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES commerce_migration.products (product_id)
        ON UPDATE CASCADE,
    CONSTRAINT order_items_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT order_items_price_nonnegative
        CHECK (unit_price >= 0 AND discount_amount >= 0 AND line_total >= 0),
    CONSTRAINT order_items_status_allowed
        CHECK (item_status IN ('open', 'backordered', 'fulfilled', 'cancelled', 'returned')),
    CONSTRAINT order_items_unique_product_per_order
        UNIQUE (order_id, product_id)
);

CREATE TABLE commerce_migration.shipments
(
    shipment_id              bigint PRIMARY KEY,
    order_id                 bigint NOT NULL,
    warehouse_id             bigint NOT NULL,
    tracking_number          varchar(160) UNIQUE,
    carrier_name             varchar(100),
    service_level            varchar(80),
    shipment_status          varchar(30) NOT NULL DEFAULT 'label_pending',
    shipped_at               timestamptz,
    delivered_at             timestamptz,
    created_at               timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT shipments_order_fk
        FOREIGN KEY (order_id)
        REFERENCES commerce_migration.orders (order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT shipments_warehouse_fk
        FOREIGN KEY (warehouse_id)
        REFERENCES commerce_migration.warehouses (warehouse_id)
        ON UPDATE CASCADE,
    CONSTRAINT shipments_status_allowed
        CHECK (shipment_status IN ('label_pending', 'in_transit', 'delivered', 'delayed', 'lost', 'cancelled')),
    CONSTRAINT shipments_delivery_sequence
        CHECK (delivered_at IS NULL OR shipped_at IS NULL OR delivered_at >= shipped_at)
);

CREATE TABLE commerce_migration.payment_transactions
(
    transaction_id           bigint PRIMARY KEY,
    order_id                 bigint NOT NULL,
    provider_name            varchar(80) NOT NULL,
    provider_transaction_id  varchar(180) NOT NULL,
    transaction_type         varchar(30) NOT NULL,
    transaction_status       varchar(30) NOT NULL,
    amount                   numeric(14,2) NOT NULL,
    currency_code            char(3) NOT NULL,
    response_code            varchar(80),
    processed_at             timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT payment_transactions_order_fk
        FOREIGN KEY (order_id)
        REFERENCES commerce_migration.orders (order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT payment_transactions_provider_reference_unique
        UNIQUE (provider_name, provider_transaction_id),
    CONSTRAINT payment_transactions_type_allowed
        CHECK (transaction_type IN ('authorization', 'capture', 'refund', 'void')),
    CONSTRAINT payment_transactions_status_allowed
        CHECK (transaction_status IN ('pending', 'approved', 'declined', 'settled', 'failed')),
    CONSTRAINT payment_transactions_amount_positive
        CHECK (amount > 0),
    CONSTRAINT payment_transactions_currency_format
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE INDEX customers_status_idx
    ON commerce_migration.customers (status);

CREATE INDEX customers_registered_at_idx
    ON commerce_migration.customers (registered_at DESC);

CREATE INDEX products_category_active_idx
    ON commerce_migration.products (category_name, active);

CREATE INDEX inventory_movements_product_warehouse_idx
    ON commerce_migration.inventory_movements (product_id, warehouse_id);

CREATE INDEX inventory_movements_occurred_at_idx
    ON commerce_migration.inventory_movements (occurred_at DESC);

CREATE INDEX orders_customer_created_at_idx
    ON commerce_migration.orders (customer_id, created_at DESC);

CREATE INDEX orders_status_created_at_idx
    ON commerce_migration.orders (order_status, created_at DESC);

CREATE INDEX order_items_product_idx
    ON commerce_migration.order_items (product_id);

CREATE INDEX shipments_order_status_idx
    ON commerce_migration.shipments (order_id, shipment_status);

CREATE INDEX payment_transactions_order_processed_idx
    ON commerce_migration.payment_transactions (order_id, processed_at DESC);

CREATE VIEW commerce_migration.customer_order_summary AS
SELECT
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email_address,
    count(o.order_id) AS order_count,
    coalesce(sum(o.total_amount), 0::numeric) AS lifetime_order_value,
    max(o.created_at) AS most_recent_order_at
FROM commerce_migration.customers AS c
LEFT JOIN commerce_migration.orders AS o
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email_address;

CREATE VIEW commerce_migration.inventory_position_summary AS
SELECT
    p.product_id,
    p.sku,
    p.product_name,
    w.warehouse_id,
    w.warehouse_code,
    w.warehouse_name,
    coalesce(sum(
        CASE
            WHEN im.movement_type IN ('receipt', 'return')
                THEN im.quantity
            WHEN im.movement_type IN ('shipment', 'transfer')
                THEN -im.quantity
            ELSE 0
        END
    ), 0::numeric) AS available_quantity
FROM commerce_migration.products AS p
CROSS JOIN commerce_migration.warehouses AS w
LEFT JOIN commerce_migration.inventory_movements AS im
    ON im.product_id = p.product_id
   AND im.warehouse_id = w.warehouse_id
GROUP BY
    p.product_id,
    p.sku,
    p.product_name,
    w.warehouse_id,
    w.warehouse_code,
    w.warehouse_name;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON commerce_migration.customers
    TO app_runtime;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON commerce_migration.warehouses
    TO app_runtime;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON commerce_migration.products
    TO app_runtime;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON commerce_migration.inventory_movements
    TO app_runtime;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON commerce_migration.orders
    TO app_runtime;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON commerce_migration.order_items
    TO app_runtime;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON commerce_migration.shipments
    TO app_runtime;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON commerce_migration.payment_transactions
    TO app_runtime;

GRANT SELECT
    ON commerce_migration.customers
    TO app_readonly;

GRANT SELECT
    ON commerce_migration.warehouses
    TO app_readonly;

GRANT SELECT
    ON commerce_migration.products
    TO app_readonly;

GRANT SELECT
    ON commerce_migration.inventory_movements
    TO app_readonly;

GRANT SELECT
    ON commerce_migration.orders
    TO app_readonly;

GRANT SELECT
    ON commerce_migration.order_items
    TO app_readonly;

GRANT SELECT
    ON commerce_migration.shipments
    TO app_readonly;

GRANT SELECT
    ON commerce_migration.payment_transactions
    TO app_readonly;

GRANT SELECT
    ON commerce_migration.customer_order_summary
    TO app_runtime;

GRANT SELECT
    ON commerce_migration.inventory_position_summary
    TO app_runtime;

GRANT SELECT
    ON commerce_migration.customer_order_summary
    TO app_readonly;

GRANT SELECT
    ON commerce_migration.inventory_position_summary
    TO app_readonly;

GRANT ALL PRIVILEGES
    ON ALL TABLES IN SCHEMA commerce_migration
    TO app_owner;

GRANT USAGE
    ON SCHEMA commerce_migration
    TO app_owner;

GRANT app_owner TO app_runtime;