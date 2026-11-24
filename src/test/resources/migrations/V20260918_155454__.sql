DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS shipment_items;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS product_categories;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS inventory_movements;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS addresses;
DROP TABLE IF EXISTS application_settings;

DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner NOLOGIN;
CREATE ROLE app_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE application_settings (
    setting_id bigserial PRIMARY KEY,
    setting_key varchar(160) NOT NULL UNIQUE,
    setting_value text NOT NULL,
    description varchar(500),
    is_sensitive boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE addresses (
    address_id bigserial PRIMARY KEY,
    address_line_1 varchar(240) NOT NULL,
    address_line_2 varchar(240),
    city varchar(120) NOT NULL,
    state_region varchar(120),
    postal_code varchar(32) NOT NULL,
    country_code char(2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id bigserial PRIMARY KEY,
    primary_address_id bigint REFERENCES addresses(address_id),
    customer_number varchar(40) NOT NULL UNIQUE,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email varchar(320) NOT NULL UNIQUE,
    phone_number varchar(40),
    status varchar(32) NOT NULL DEFAULT 'active',
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_login_at timestamptz
);

CREATE TABLE warehouses (
    warehouse_id bigserial PRIMARY KEY,
    warehouse_code varchar(40) NOT NULL UNIQUE,
    warehouse_name varchar(180) NOT NULL,
    address_id bigint NOT NULL REFERENCES addresses(address_id),
    manager_name varchar(180),
    timezone_name varchar(80) NOT NULL DEFAULT 'UTC',
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_categories (
    category_id bigserial PRIMARY KEY,
    parent_category_id bigint REFERENCES product_categories(category_id),
    category_code varchar(50) NOT NULL UNIQUE,
    category_name varchar(180) NOT NULL,
    category_description text,
    display_order integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id bigserial PRIMARY KEY,
    category_id bigint NOT NULL REFERENCES product_categories(category_id),
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    unit_price numeric(14,2) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    weight_grams numeric(12,3),
    is_taxable boolean NOT NULL DEFAULT true,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory_movements (
    movement_id bigserial PRIMARY KEY,
    warehouse_id bigint NOT NULL REFERENCES warehouses(warehouse_id),
    product_id bigint NOT NULL REFERENCES products(product_id),
    movement_type varchar(32) NOT NULL,
    quantity numeric(14,3) NOT NULL,
    reference_code varchar(100),
    movement_note text,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_by varchar(160) NOT NULL
);

CREATE TABLE orders (
    order_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customers(customer_id),
    shipping_address_id bigint NOT NULL REFERENCES addresses(address_id),
    billing_address_id bigint NOT NULL REFERENCES addresses(address_id),
    order_number varchar(50) NOT NULL UNIQUE,
    order_status varchar(32) NOT NULL DEFAULT 'pending',
    subtotal_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    placed_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at timestamptz,
    cancelled_at timestamptz
);

CREATE TABLE order_items (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES orders(order_id),
    product_id bigint NOT NULL REFERENCES products(product_id),
    quantity numeric(14,3) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    item_note text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (order_id, product_id)
);

CREATE TABLE shipments (
    shipment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES orders(order_id),
    warehouse_id bigint NOT NULL REFERENCES warehouses(warehouse_id),
    tracking_number varchar(160) UNIQUE,
    carrier_name varchar(100),
    shipment_status varchar(32) NOT NULL DEFAULT 'pending',
    shipped_at timestamptz,
    delivered_at timestamptz,
    estimated_delivery_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipment_items (
    shipment_item_id bigserial PRIMARY KEY,
    shipment_id bigint NOT NULL REFERENCES shipments(shipment_id),
    order_item_id bigint NOT NULL REFERENCES order_items(order_item_id),
    quantity numeric(14,3) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (shipment_id, order_item_id)
);

CREATE TABLE payment_transactions (
    payment_transaction_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES orders(order_id),
    transaction_reference varchar(180) NOT NULL UNIQUE,
    payment_provider varchar(80) NOT NULL,
    transaction_type varchar(32) NOT NULL,
    transaction_status varchar(32) NOT NULL,
    amount numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    provider_response text,
    processed_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_events (
    audit_event_id bigserial PRIMARY KEY,
    customer_id bigint REFERENCES customers(customer_id),
    event_type varchar(100) NOT NULL,
    entity_name varchar(120) NOT NULL,
    entity_id bigint,
    event_actor varchar(180) NOT NULL,
    event_summary text NOT NULL,
    event_payload text,
    source_ip_address inet,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_customers_status ON customers(status);
CREATE INDEX idx_customers_registered_at ON customers(registered_at);
CREATE INDEX idx_products_category_id ON products(category_id);
CREATE INDEX idx_products_active_name ON products(is_active, product_name);
CREATE INDEX idx_inventory_movements_product_id ON inventory_movements(product_id);
CREATE INDEX idx_inventory_movements_warehouse_id ON inventory_movements(warehouse_id);
CREATE INDEX idx_inventory_movements_occurred_at ON inventory_movements(occurred_at);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_orders_status_placed_at ON orders(order_status, placed_at);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);
CREATE INDEX idx_shipments_order_id ON shipments(order_id);
CREATE INDEX idx_shipments_status ON shipments(shipment_status);
CREATE INDEX idx_payment_transactions_order_id ON payment_transactions(order_id);
CREATE INDEX idx_audit_events_customer_id ON audit_events(customer_id);
CREATE INDEX idx_audit_events_occurred_at ON audit_events(occurred_at);

REVOKE ALL PRIVILEGES ON TABLE application_settings FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE addresses FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE customers FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE warehouses FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE product_categories FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE products FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE inventory_movements FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE orders FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE order_items FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE shipments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE shipment_items FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE payment_transactions FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE audit_events FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_owner;

GRANT SELECT ON TABLE application_settings TO app_reader;
GRANT SELECT ON TABLE addresses TO app_reader;
GRANT SELECT ON TABLE customers TO app_reader;
GRANT SELECT ON TABLE warehouses TO app_reader;
GRANT SELECT ON TABLE product_categories TO app_reader;
GRANT SELECT ON TABLE products TO app_reader;
GRANT SELECT ON TABLE inventory_movements TO app_reader;
GRANT SELECT ON TABLE orders TO app_reader;
GRANT SELECT ON TABLE order_items TO app_reader;
GRANT SELECT ON TABLE shipments TO app_reader;
GRANT SELECT ON TABLE shipment_items TO app_reader;
GRANT SELECT ON TABLE payment_transactions TO app_reader;
GRANT SELECT ON TABLE audit_events TO app_reader;

GRANT SELECT, INSERT, UPDATE ON TABLE addresses TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE customers TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE warehouses TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE product_categories TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE products TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE inventory_movements TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE orders TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE order_items TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE shipments TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE shipment_items TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE payment_transactions TO app_writer;
GRANT SELECT, INSERT ON TABLE audit_events TO app_writer;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE application_settings TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE addresses TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE warehouses TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE product_categories TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory_movements TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipments TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipment_items TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE payment_transactions TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_events TO app_owner;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_owner;
GRANT app_reader TO app_writer;
GRANT app_reader TO app_owner;
GRANT app_writer TO app_owner;