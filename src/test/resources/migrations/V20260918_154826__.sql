DROP ROLE IF EXISTS app_read_only;
DROP ROLE IF EXISTS app_read_write;
DROP ROLE IF EXISTS app_reporting;
DROP USER IF EXISTS migration_owner;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

DROP TABLE IF EXISTS shipment_events;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory_movements;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS product_categories;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS addresses;
DROP TABLE IF EXISTS customers;

CREATE ROLE app_read_only;
CREATE ROLE app_read_write;
CREATE ROLE app_reporting;

CREATE USER migration_owner
    WITH PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    LOGIN;

CREATE USER application_user
    WITH PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    LOGIN;

CREATE USER reporting_user
    WITH PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    LOGIN;

GRANT app_read_write TO application_user;
GRANT app_reporting TO reporting_user;
GRANT app_read_only TO reporting_user;

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    external_reference VARCHAR(120) NOT NULL UNIQUE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(320) NOT NULL UNIQUE,
    phone_number VARCHAR(40),
    date_of_birth DATE,
    marketing_opt_in BOOLEAN NOT NULL DEFAULT FALSE,
    account_balance NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    loyalty_points INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_balance_nonnegative CHECK (account_balance >= 0),
    CONSTRAINT customers_points_nonnegative CHECK (loyalty_points >= 0)
);

CREATE TABLE addresses (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    address_type VARCHAR(30) NOT NULL,
    address_line_one VARCHAR(200) NOT NULL,
    address_line_two VARCHAR(200),
    city VARCHAR(120) NOT NULL,
    region VARCHAR(120),
    postal_code VARCHAR(30) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT addresses_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT addresses_type_valid
        CHECK (address_type IN ('billing', 'shipping', 'other'))
);

CREATE TABLE product_categories (
    category_id BIGSERIAL PRIMARY KEY,
    parent_category_id BIGINT,
    category_code VARCHAR(60) NOT NULL UNIQUE,
    category_name VARCHAR(160) NOT NULL,
    description TEXT,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    display_order INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_categories_parent_fk
        FOREIGN KEY (parent_category_id)
        REFERENCES product_categories (category_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT product_categories_display_order_valid
        CHECK (display_order >= 0)
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id BIGINT NOT NULL,
    sku VARCHAR(80) NOT NULL UNIQUE,
    product_name VARCHAR(200) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(18, 2) NOT NULL,
    cost_price NUMERIC(18, 2) NOT NULL,
    tax_rate NUMERIC(7, 4) NOT NULL DEFAULT 0.0000,
    weight_grams NUMERIC(12, 3),
    active BOOLEAN NOT NULL DEFAULT TRUE,
    discontinued_at TIMESTAMPTZ,
    attributes JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_category_fk
        FOREIGN KEY (category_id)
        REFERENCES product_categories (category_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT products_price_valid
        CHECK (unit_price >= 0 AND cost_price >= 0),
    CONSTRAINT products_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT products_weight_valid
        CHECK (weight_grams IS NULL OR weight_grams >= 0)
);

CREATE TABLE warehouses (
    warehouse_id BIGSERIAL PRIMARY KEY,
    warehouse_code VARCHAR(50) NOT NULL UNIQUE,
    warehouse_name VARCHAR(160) NOT NULL,
    address_id BIGINT,
    manager_name VARCHAR(160),
    contact_email VARCHAR(320),
    active BOOLEAN NOT NULL DEFAULT TRUE,
    capacity_units BIGINT NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT warehouses_address_fk
        FOREIGN KEY (address_id)
        REFERENCES addresses (address_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT warehouses_capacity_valid
        CHECK (capacity_units >= 0)
);

CREATE TABLE inventory (
    inventory_id BIGSERIAL PRIMARY KEY,
    warehouse_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity_on_hand BIGINT NOT NULL DEFAULT 0,
    quantity_reserved BIGINT NOT NULL DEFAULT 0,
    reorder_level BIGINT NOT NULL DEFAULT 0,
    reorder_quantity BIGINT NOT NULL DEFAULT 0,
    last_counted_at TIMESTAMPTZ,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT inventory_warehouse_fk
        FOREIGN KEY (warehouse_id)
        REFERENCES warehouses (warehouse_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT inventory_product_fk
        FOREIGN KEY (product_id)
        REFERENCES products (product_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT inventory_location_product_unique
        UNIQUE (warehouse_id, product_id),
    CONSTRAINT inventory_quantities_valid
        CHECK (
            quantity_on_hand >= 0
            AND quantity_reserved >= 0
            AND quantity_reserved <= quantity_on_hand
            AND reorder_level >= 0
            AND reorder_quantity >= 0
        )
);

CREATE TABLE inventory_movements (
    movement_id BIGSERIAL PRIMARY KEY,
    inventory_id BIGINT NOT NULL,
    movement_type VARCHAR(30) NOT NULL,
    quantity_delta BIGINT NOT NULL,
    reference_code VARCHAR(120),
    notes TEXT,
    performed_by VARCHAR(160) NOT NULL,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT inventory_movements_inventory_fk
        FOREIGN KEY (inventory_id)
        REFERENCES inventory (inventory_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT inventory_movements_type_valid
        CHECK (movement_type IN ('receipt', 'sale', 'return', 'adjustment', 'transfer'))
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    billing_address_id BIGINT,
    shipping_address_id BIGINT,
    order_number VARCHAR(80) NOT NULL UNIQUE,
    order_status VARCHAR(30) NOT NULL DEFAULT 'pending',
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    subtotal_amount NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    placed_at TIMESTAMPTZ,
    fulfilled_at TIMESTAMPTZ,
    cancelled_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT orders_billing_address_fk
        FOREIGN KEY (billing_address_id)
        REFERENCES addresses (address_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT orders_shipping_address_fk
        FOREIGN KEY (shipping_address_id)
        REFERENCES addresses (address_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT orders_status_valid
        CHECK (order_status IN ('pending', 'paid', 'processing', 'shipped', 'delivered', 'cancelled', 'refunded')),
    CONSTRAINT orders_amounts_valid
        CHECK (
            subtotal_amount >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND total_amount >= 0
            AND total_amount = subtotal_amount - discount_amount + tax_amount + shipping_amount
        )
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(18, 2) NOT NULL,
    discount_amount NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(18, 2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id)
        REFERENCES orders (order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES products (product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT order_items_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT order_items_amounts_valid
        CHECK (
            unit_price >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND line_total >= 0
            AND line_total = (quantity * unit_price) - discount_amount + tax_amount
        )
);

CREATE TABLE payments (
    payment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    payment_reference VARCHAR(120) NOT NULL UNIQUE,
    payment_provider VARCHAR(80) NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    payment_status VARCHAR(30) NOT NULL DEFAULT 'pending',
    amount NUMERIC(18, 2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    provider_response JSON,
    authorized_at TIMESTAMPTZ,
    captured_at TIMESTAMPTZ,
    failed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payments_order_fk
        FOREIGN KEY (order_id)
        REFERENCES orders (order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT payments_status_valid
        CHECK (payment_status IN ('pending', 'authorized', 'captured', 'failed', 'refunded')),
    CONSTRAINT payments_amount_valid
        CHECK (amount > 0)
);

CREATE TABLE shipments (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    warehouse_id BIGINT NOT NULL,
    tracking_number VARCHAR(160) UNIQUE,
    carrier_name VARCHAR(100),
    shipment_status VARCHAR(30) NOT NULL DEFAULT 'pending',
    shipped_at TIMESTAMPTZ,
    delivered_at TIMESTAMPTZ,
    shipping_label JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipments_order_fk
        FOREIGN KEY (order_id)
        REFERENCES orders (order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT shipments_warehouse_fk
        FOREIGN KEY (warehouse_id)
        REFERENCES warehouses (warehouse_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT shipments_status_valid
        CHECK (shipment_status IN ('pending', 'packed', 'shipped', 'in_transit', 'delivered', 'returned'))
);

CREATE TABLE shipment_events (
    shipment_event_id BIGSERIAL PRIMARY KEY,
    shipment_id BIGINT NOT NULL,
    event_code VARCHAR(80) NOT NULL,
    event_description TEXT,
    event_location VARCHAR(200),
    event_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    recorded_by VARCHAR(160),
    metadata JSON,
    CONSTRAINT shipment_events_shipment_fk
        FOREIGN KEY (shipment_id)
        REFERENCES shipments (shipment_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE INDEX customers_email_lower_idx
    ON customers (LOWER(email));

CREATE INDEX addresses_customer_type_idx
    ON addresses (customer_id, address_type);

CREATE INDEX products_category_active_idx
    ON products (category_id, active);

CREATE INDEX inventory_product_quantity_idx
    ON inventory (product_id, quantity_on_hand);

CREATE INDEX inventory_movements_inventory_time_idx
    ON inventory_movements (inventory_id, occurred_at DESC);

CREATE INDEX orders_customer_status_created_idx
    ON orders (customer_id, order_status, created_at DESC);

CREATE INDEX order_items_order_product_idx
    ON order_items (order_id, product_id);

CREATE INDEX payments_order_status_idx
    ON payments (order_id, payment_status);

CREATE INDEX shipments_order_status_idx
    ON shipments (order_id, shipment_status);

CREATE INDEX shipment_events_shipment_time_idx
    ON shipment_events (shipment_id, event_at DESC);

GRANT USAGE ON SCHEMA public TO app_read_only;
GRANT USAGE ON SCHEMA public TO app_read_write;
GRANT USAGE ON SCHEMA public TO app_reporting;

GRANT SELECT ON customers TO app_read_only;
GRANT SELECT ON addresses TO app_read_only;
GRANT SELECT ON product_categories TO app_read_only;
GRANT SELECT ON products TO app_read_only;
GRANT SELECT ON warehouses TO app_read_only;
GRANT SELECT ON inventory TO app_read_only;
GRANT SELECT ON inventory_movements TO app_read_only;
GRANT SELECT ON orders TO app_read_only;
GRANT SELECT ON order_items TO app_read_only;
GRANT SELECT ON payments TO app_read_only;
GRANT SELECT ON shipments TO app_read_only;
GRANT SELECT ON shipment_events TO app_read_only;

GRANT SELECT, INSERT, UPDATE ON customers TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON addresses TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_categories TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON warehouses TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory_movements TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON payments TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON shipments TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON shipment_events TO app_read_write;

GRANT SELECT ON customers TO app_reporting;
GRANT SELECT ON orders TO app_reporting;
GRANT SELECT ON order_items TO app_reporting;
GRANT SELECT ON payments TO app_reporting;
GRANT SELECT ON products TO app_reporting;
GRANT SELECT ON product_categories TO app_reporting;
GRANT SELECT ON inventory TO app_reporting;
GRANT SELECT ON warehouses TO app_reporting;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_read_write;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_read_only;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_reporting;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_owner;
GRANT INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_owner;