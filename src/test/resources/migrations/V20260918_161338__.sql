DROP VIEW IF EXISTS customer_summary;
DROP VIEW IF EXISTS order_summary;
DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS shipment_items;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS warehouses;
DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS migration_owner;

CREATE ROLE migration_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE application_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE reporting_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE TABLE customers (
    customer_id bigint PRIMARY KEY,
    external_reference varchar(80) NOT NULL UNIQUE,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email varchar(320) NOT NULL UNIQUE,
    phone_number varchar(40),
    date_of_birth date,
    customer_status varchar(30) NOT NULL DEFAULT 'active',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    metadata text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_status_valid
        CHECK (customer_status IN ('active', 'inactive', 'suspended', 'archived')),
    CONSTRAINT customers_currency_valid
        CHECK (preferred_currency ~ '^[A-Z]{3}$')
);

CREATE TABLE warehouses (
    warehouse_id bigint PRIMARY KEY,
    warehouse_code varchar(40) NOT NULL UNIQUE,
    warehouse_name varchar(160) NOT NULL,
    address_line_one varchar(200) NOT NULL,
    address_line_two varchar(200),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    capacity_units integer NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT warehouses_capacity_nonnegative
        CHECK (capacity_units >= 0),
    CONSTRAINT warehouses_country_valid
        CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE products (
    product_id bigint PRIMARY KEY,
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    product_category varchar(120) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    cost_price numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    weight_grams numeric(12,3),
    reorder_level integer NOT NULL DEFAULT 0,
    discontinued boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT products_cost_price_nonnegative
        CHECK (cost_price >= 0),
    CONSTRAINT products_weight_nonnegative
        CHECK (weight_grams IS NULL OR weight_grams >= 0),
    CONSTRAINT products_reorder_level_nonnegative
        CHECK (reorder_level >= 0),
    CONSTRAINT products_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE orders (
    order_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    order_number varchar(80) NOT NULL UNIQUE,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    payment_status varchar(30) NOT NULL DEFAULT 'unpaid',
    fulfillment_status varchar(30) NOT NULL DEFAULT 'unfulfilled',
    billing_name varchar(240) NOT NULL,
    billing_address text NOT NULL,
    shipping_name varchar(240) NOT NULL,
    shipping_address text NOT NULL,
    subtotal numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    placed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT orders_status_valid
        CHECK (order_status IN ('pending', 'confirmed', 'cancelled', 'completed')),
    CONSTRAINT orders_payment_status_valid
        CHECK (payment_status IN ('unpaid', 'authorized', 'paid', 'refunded', 'failed')),
    CONSTRAINT orders_fulfillment_status_valid
        CHECK (fulfillment_status IN ('unfulfilled', 'partially_fulfilled', 'fulfilled')),
    CONSTRAINT orders_amounts_nonnegative
        CHECK (
            subtotal >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND discount_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT orders_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE order_items (
    order_item_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id) REFERENCES orders(order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id) REFERENCES products(product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT order_items_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT order_items_amounts_nonnegative
        CHECK (
            unit_price >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND line_total >= 0
        ),
    CONSTRAINT order_items_order_product_unique
        UNIQUE (order_id, product_id)
);

CREATE TABLE shipments (
    shipment_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    warehouse_id bigint NOT NULL,
    tracking_number varchar(160) UNIQUE,
    carrier_name varchar(120),
    shipment_status varchar(30) NOT NULL DEFAULT 'preparing',
    shipped_at timestamptz,
    delivered_at timestamptz,
    shipping_address text NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipments_order_fk
        FOREIGN KEY (order_id) REFERENCES orders(order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT shipments_warehouse_fk
        FOREIGN KEY (warehouse_id) REFERENCES warehouses(warehouse_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT shipments_status_valid
        CHECK (shipment_status IN ('preparing', 'shipped', 'in_transit', 'delivered', 'lost', 'cancelled')),
    CONSTRAINT shipments_delivery_order_valid
        CHECK (delivered_at IS NULL OR shipped_at IS NULL OR delivered_at >= shipped_at)
);

CREATE TABLE shipment_items (
    shipment_item_id bigint PRIMARY KEY,
    shipment_id bigint NOT NULL,
    order_item_id bigint NOT NULL,
    quantity integer NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_items_shipment_fk
        FOREIGN KEY (shipment_id) REFERENCES shipments(shipment_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT shipment_items_order_item_fk
        FOREIGN KEY (order_item_id) REFERENCES order_items(order_item_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT shipment_items_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT shipment_items_unique_item
        UNIQUE (shipment_id, order_item_id)
);

CREATE TABLE payment_transactions (
    payment_transaction_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    provider_name varchar(100) NOT NULL,
    provider_transaction_reference varchar(180) NOT NULL UNIQUE,
    transaction_type varchar(30) NOT NULL,
    transaction_status varchar(30) NOT NULL,
    amount numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    processed_at timestamptz,
    failure_reason text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transactions_order_fk
        FOREIGN KEY (order_id) REFERENCES orders(order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT payment_transactions_type_valid
        CHECK (transaction_type IN ('authorization', 'capture', 'sale', 'refund', 'void')),
    CONSTRAINT payment_transactions_status_valid
        CHECK (transaction_status IN ('pending', 'successful', 'failed', 'cancelled')),
    CONSTRAINT payment_transactions_amount_positive
        CHECK (amount > 0),
    CONSTRAINT payment_transactions_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE audit_events (
    audit_event_id bigint PRIMARY KEY,
    entity_name varchar(120) NOT NULL,
    entity_identifier varchar(180) NOT NULL,
    event_action varchar(40) NOT NULL,
    actor_name varchar(160) NOT NULL,
    event_payload text,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_action_valid
        CHECK (event_action IN ('create', 'update', 'delete', 'read', 'export', 'login', 'logout'))
);

CREATE INDEX customers_status_created_idx
    ON customers (customer_status, created_at DESC);

CREATE INDEX products_category_active_idx
    ON products (product_category, discontinued, product_name);

CREATE INDEX orders_customer_created_idx
    ON orders (customer_id, created_at DESC);

CREATE INDEX orders_status_created_idx
    ON orders (order_status, created_at DESC);

CREATE INDEX order_items_product_idx
    ON order_items (product_id);

CREATE INDEX shipments_order_status_idx
    ON shipments (order_id, shipment_status);

CREATE INDEX payment_transactions_order_processed_idx
    ON payment_transactions (order_id, processed_at DESC);

CREATE INDEX audit_events_entity_time_idx
    ON audit_events (entity_name, entity_identifier, occurred_at DESC);

CREATE VIEW customer_summary AS
SELECT
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email,
    c.customer_status,
    c.created_at,
    COUNT(DISTINCT o.order_id) AS order_count,
    COALESCE(SUM(o.total_amount), 0::numeric) AS lifetime_order_value,
    MAX(o.created_at) AS last_order_at
FROM customers AS c
LEFT JOIN orders AS o
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email,
    c.customer_status,
    c.created_at;

CREATE VIEW order_summary AS
SELECT
    o.order_id,
    o.order_number,
    o.customer_id,
    c.email AS customer_email,
    o.order_status,
    o.payment_status,
    o.fulfillment_status,
    o.subtotal,
    o.tax_amount,
    o.shipping_amount,
    o.discount_amount,
    o.total_amount,
    COUNT(oi.order_item_id) AS item_line_count,
    COALESCE(SUM(oi.quantity), 0) AS item_quantity,
    o.created_at,
    o.updated_at
FROM orders AS o
JOIN customers AS c
    ON c.customer_id = o.customer_id
LEFT JOIN order_items AS oi
    ON oi.order_id = o.order_id
GROUP BY
    o.order_id,
    o.order_number,
    o.customer_id,
    c.email,
    o.order_status,
    o.payment_status,
    o.fulfillment_status,
    o.subtotal,
    o.tax_amount,
    o.shipping_amount,
    o.discount_amount,
    o.total_amount,
    o.created_at,
    o.updated_at;

REVOKE ALL PRIVILEGES ON TABLE customers FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE warehouses FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE products FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE orders FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE order_items FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE shipments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE shipment_items FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE payment_transactions FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE audit_events FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE customer_summary FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE order_summary FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO application_user;
GRANT USAGE ON SCHEMA public TO reporting_user;

GRANT SELECT, INSERT, UPDATE ON customers TO application_user;
GRANT SELECT, INSERT, UPDATE ON warehouses TO application_user;
GRANT SELECT, INSERT, UPDATE ON products TO application_user;
GRANT SELECT, INSERT, UPDATE ON orders TO application_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO application_user;
GRANT SELECT, INSERT, UPDATE ON shipments TO application_user;
GRANT SELECT, INSERT, UPDATE ON shipment_items TO application_user;
GRANT SELECT, INSERT, UPDATE ON payment_transactions TO application_user;
GRANT INSERT ON audit_events TO application_user;

GRANT SELECT ON customers TO reporting_user;
GRANT SELECT ON warehouses TO reporting_user;
GRANT SELECT ON products TO reporting_user;
GRANT SELECT ON orders TO reporting_user;
GRANT SELECT ON order_items TO reporting_user;
GRANT SELECT ON shipments TO reporting_user;
GRANT SELECT ON shipment_items TO reporting_user;
GRANT SELECT ON payment_transactions TO reporting_user;
GRANT SELECT ON audit_events TO reporting_user;
GRANT SELECT ON customer_summary TO reporting_user;
GRANT SELECT ON order_summary TO reporting_user;

GRANT ALL PRIVILEGES ON customers TO migration_owner;
GRANT ALL PRIVILEGES ON warehouses TO migration_owner;
GRANT ALL PRIVILEGES ON products TO migration_owner;
GRANT ALL PRIVILEGES ON orders TO migration_owner;
GRANT ALL PRIVILEGES ON order_items TO migration_owner;
GRANT ALL PRIVILEGES ON shipments TO migration_owner;
GRANT ALL PRIVILEGES ON shipment_items TO migration_owner;
GRANT ALL PRIVILEGES ON payment_transactions TO migration_owner;
GRANT ALL PRIVILEGES ON audit_events TO migration_owner;
GRANT ALL PRIVILEGES ON customer_summary TO migration_owner;
GRANT ALL PRIVILEGES ON order_summary TO migration_owner;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_owner;