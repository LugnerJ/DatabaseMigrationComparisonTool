DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS shipment_items;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS product_categories;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customer_addresses;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS inventory_movements;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS application_settings;

DROP ROLE IF EXISTS app_reporting_user;
DROP ROLE IF EXISTS app_migration_user;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_admin;

CREATE ROLE app_admin;
CREATE ROLE app_writer;
CREATE ROLE app_reader;

CREATE USER app_migration_user
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE USER app_reporting_user
    PASSWORD 'iAmAHighlySecure!Password!1';

GRANT app_admin TO app_migration_user;
GRANT app_reader TO app_reporting_user;
GRANT app_writer TO app_migration_user;

CREATE TABLE application_settings (
    setting_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    setting_key varchar(150) NOT NULL UNIQUE,
    setting_value text NOT NULL,
    description text,
    is_secret boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE warehouses (
    warehouse_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    warehouse_code varchar(40) NOT NULL UNIQUE,
    warehouse_name varchar(200) NOT NULL,
    address_line_1 varchar(200) NOT NULL,
    address_line_2 varchar(200),
    city varchar(100) NOT NULL,
    region varchar(100),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    capacity_units integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    external_reference varchar(100) NOT NULL UNIQUE,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    email varchar(320) NOT NULL UNIQUE,
    phone_number varchar(40),
    customer_status varchar(30) NOT NULL DEFAULT 'active',
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_seen_at timestamptz,
    profile_metadata json
);

CREATE TABLE customer_addresses (
    address_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customers(customer_id),
    address_type varchar(30) NOT NULL,
    recipient_name varchar(200) NOT NULL,
    address_line_1 varchar(200) NOT NULL,
    address_line_2 varchar(200),
    city varchar(100) NOT NULL,
    region varchar(100),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    is_default boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    parent_category_id bigint REFERENCES categories(category_id),
    category_code varchar(50) NOT NULL UNIQUE,
    category_name varchar(150) NOT NULL,
    category_description text,
    display_order integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_id bigint NOT NULL REFERENCES categories(category_id),
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(250) NOT NULL,
    product_description text,
    unit_price numeric(14,2) NOT NULL,
    cost_price numeric(14,2) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    weight_grams numeric(12,3),
    stock_keeping_unit varchar(80),
    is_discontinued boolean NOT NULL DEFAULT false,
    attributes json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_categories (
    product_id bigint NOT NULL REFERENCES products(product_id),
    category_id bigint NOT NULL REFERENCES categories(category_id),
    assigned_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (product_id, category_id)
);

CREATE TABLE inventory_movements (
    movement_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    warehouse_id bigint NOT NULL REFERENCES warehouses(warehouse_id),
    product_id bigint NOT NULL REFERENCES products(product_id),
    movement_type varchar(30) NOT NULL,
    quantity integer NOT NULL,
    reference_code varchar(100),
    notes text,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    recorded_by varchar(150) NOT NULL
);

CREATE TABLE orders (
    order_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customers(customer_id),
    billing_address_id bigint REFERENCES customer_addresses(address_id),
    shipping_address_id bigint REFERENCES customer_addresses(address_id),
    order_number varchar(60) NOT NULL UNIQUE,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    placed_at timestamptz,
    fulfilled_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES orders(order_id),
    product_id bigint NOT NULL REFERENCES products(product_id),
    sku_snapshot varchar(80) NOT NULL,
    product_name_snapshot varchar(250) NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipments (
    shipment_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES orders(order_id),
    warehouse_id bigint NOT NULL REFERENCES warehouses(warehouse_id),
    tracking_number varchar(150) UNIQUE,
    carrier_name varchar(100),
    shipment_status varchar(30) NOT NULL DEFAULT 'created',
    shipped_at timestamptz,
    delivered_at timestamptz,
    shipping_address json NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipment_items (
    shipment_item_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    shipment_id bigint NOT NULL REFERENCES shipments(shipment_id),
    order_item_id bigint NOT NULL REFERENCES order_items(order_item_id),
    quantity integer NOT NULL,
    packed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE payment_transactions (
    payment_transaction_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES orders(order_id),
    transaction_reference varchar(150) NOT NULL UNIQUE,
    provider_name varchar(100) NOT NULL,
    transaction_type varchar(30) NOT NULL,
    transaction_status varchar(30) NOT NULL,
    amount numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL,
    provider_response json,
    processed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_events (
    audit_event_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    event_timestamp timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actor_name varchar(150) NOT NULL,
    event_type varchar(100) NOT NULL,
    entity_name varchar(100) NOT NULL,
    entity_id varchar(100),
    request_identifier varchar(150),
    event_payload json,
    source_ip_address inet,
    success boolean NOT NULL DEFAULT true
);

CREATE INDEX idx_customers_status
    ON customers(customer_status);

CREATE INDEX idx_customer_addresses_customer
    ON customer_addresses(customer_id);

CREATE INDEX idx_categories_parent
    ON categories(parent_category_id);

CREATE INDEX idx_products_category
    ON products(category_id);

CREATE INDEX idx_products_active
    ON products(is_discontinued, category_id);

CREATE INDEX idx_inventory_product_warehouse
    ON inventory_movements(product_id, warehouse_id);

CREATE INDEX idx_inventory_occurred_at
    ON inventory_movements(occurred_at);

CREATE INDEX idx_orders_customer_created
    ON orders(customer_id, created_at);

CREATE INDEX idx_orders_status_created
    ON orders(order_status, created_at);

CREATE INDEX idx_order_items_order
    ON order_items(order_id);

CREATE INDEX idx_shipments_order
    ON shipments(order_id);

CREATE INDEX idx_shipments_status
    ON shipments(shipment_status);

CREATE INDEX idx_payment_transactions_order
    ON payment_transactions(order_id);

CREATE INDEX idx_payment_transactions_status
    ON payment_transactions(transaction_status);

CREATE INDEX idx_audit_events_entity
    ON audit_events(entity_name, entity_id);

CREATE INDEX idx_audit_events_timestamp
    ON audit_events(event_timestamp);

REVOKE ALL ON TABLE application_settings FROM PUBLIC;
REVOKE ALL ON TABLE warehouses FROM PUBLIC;
REVOKE ALL ON TABLE customers FROM PUBLIC;
REVOKE ALL ON TABLE customer_addresses FROM PUBLIC;
REVOKE ALL ON TABLE categories FROM PUBLIC;
REVOKE ALL ON TABLE products FROM PUBLIC;
REVOKE ALL ON TABLE product_categories FROM PUBLIC;
REVOKE ALL ON TABLE inventory_movements FROM PUBLIC;
REVOKE ALL ON TABLE orders FROM PUBLIC;
REVOKE ALL ON TABLE order_items FROM PUBLIC;
REVOKE ALL ON TABLE shipments FROM PUBLIC;
REVOKE ALL ON TABLE shipment_items FROM PUBLIC;
REVOKE ALL ON TABLE payment_transactions FROM PUBLIC;
REVOKE ALL ON TABLE audit_events FROM PUBLIC;

GRANT ALL PRIVILEGES ON TABLE application_settings TO app_admin;
GRANT ALL PRIVILEGES ON TABLE warehouses TO app_admin;
GRANT ALL PRIVILEGES ON TABLE customers TO app_admin;
GRANT ALL PRIVILEGES ON TABLE customer_addresses TO app_admin;
GRANT ALL PRIVILEGES ON TABLE categories TO app_admin;
GRANT ALL PRIVILEGES ON TABLE products TO app_admin;
GRANT ALL PRIVILEGES ON TABLE product_categories TO app_admin;
GRANT ALL PRIVILEGES ON TABLE inventory_movements TO app_admin;
GRANT ALL PRIVILEGES ON TABLE orders TO app_admin;
GRANT ALL PRIVILEGES ON TABLE order_items TO app_admin;
GRANT ALL PRIVILEGES ON TABLE shipments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE shipment_items TO app_admin;
GRANT ALL PRIVILEGES ON TABLE payment_transactions TO app_admin;
GRANT ALL PRIVILEGES ON TABLE audit_events TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customer_addresses TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipments TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipment_items TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE payment_transactions TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory_movements TO app_writer;

GRANT SELECT ON TABLE application_settings TO app_reader;
GRANT SELECT ON TABLE warehouses TO app_reader;
GRANT SELECT ON TABLE customers TO app_reader;
GRANT SELECT ON TABLE customer_addresses TO app_reader;
GRANT SELECT ON TABLE categories TO app_reader;
GRANT SELECT ON TABLE products TO app_reader;
GRANT SELECT ON TABLE product_categories TO app_reader;
GRANT SELECT ON TABLE inventory_movements TO app_reader;
GRANT SELECT ON TABLE orders TO app_reader;
GRANT SELECT ON TABLE order_items TO app_reader;
GRANT SELECT ON TABLE shipments TO app_reader;
GRANT SELECT ON TABLE shipment_items TO app_reader;
GRANT SELECT ON TABLE payment_transactions TO app_reader;
GRANT SELECT ON TABLE audit_events TO app_reader;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;