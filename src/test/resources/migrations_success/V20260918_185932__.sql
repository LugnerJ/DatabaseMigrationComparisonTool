DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS shipment_items;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS product_categories;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customer_addresses;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS application_settings;

DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_admin;

CREATE ROLE app_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE app_admin
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE TABLE application_settings (
    setting_key varchar(150) PRIMARY KEY,
    setting_value text NOT NULL,
    setting_type varchar(40) NOT NULL DEFAULT 'text',
    description text,
    is_sensitive boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id bigint PRIMARY KEY,
    external_reference varchar(120) UNIQUE,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email varchar(320) NOT NULL UNIQUE,
    phone_number varchar(40),
    preferred_locale varchar(20) NOT NULL DEFAULT 'en-US',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    account_status varchar(30) NOT NULL DEFAULT 'active',
    registration_source varchar(80),
    metadata json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer_addresses (
    address_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    address_type varchar(30) NOT NULL,
    recipient_name varchar(240) NOT NULL,
    address_line_one varchar(240) NOT NULL,
    address_line_two varchar(240),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code varchar(2) NOT NULL,
    is_default boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_customer_addresses_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id)
        ON UPDATE CASCADE
);

CREATE TABLE categories (
    category_id bigint PRIMARY KEY,
    parent_category_id bigint,
    category_name varchar(180) NOT NULL,
    category_slug varchar(220) NOT NULL UNIQUE,
    category_description text,
    display_order integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_categories_parent
        FOREIGN KEY (parent_category_id)
        REFERENCES categories (category_id)
        ON UPDATE CASCADE
);

CREATE TABLE products (
    product_id bigint PRIMARY KEY,
    category_id bigint NOT NULL,
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_slug varchar(260) NOT NULL UNIQUE,
    product_description text,
    unit_price numeric(14,2) NOT NULL,
    currency_code varchar(3) NOT NULL DEFAULT 'USD',
    stock_quantity integer NOT NULL DEFAULT 0,
    reorder_level integer NOT NULL DEFAULT 0,
    weight_grams numeric(12,3),
    is_active boolean NOT NULL DEFAULT true,
    attributes json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_products_category
        FOREIGN KEY (category_id)
        REFERENCES categories (category_id)
        ON UPDATE CASCADE
);

CREATE TABLE product_categories (
    product_id bigint NOT NULL,
    category_id bigint NOT NULL,
    assigned_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    assigned_by varchar(120),
    PRIMARY KEY (product_id, category_id),
    CONSTRAINT fk_product_categories_product
        FOREIGN KEY (product_id)
        REFERENCES products (product_id)
        ON UPDATE CASCADE,
    CONSTRAINT fk_product_categories_category
        FOREIGN KEY (category_id)
        REFERENCES categories (category_id)
        ON UPDATE CASCADE
);

CREATE TABLE orders (
    order_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    billing_address_id bigint,
    shipping_address_id bigint,
    order_number varchar(60) NOT NULL UNIQUE,
    order_status varchar(40) NOT NULL DEFAULT 'pending',
    payment_status varchar(40) NOT NULL DEFAULT 'unpaid',
    fulfillment_status varchar(40) NOT NULL DEFAULT 'unfulfilled',
    currency_code varchar(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    customer_note text,
    internal_note text,
    placed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_orders_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id)
        ON UPDATE CASCADE,
    CONSTRAINT fk_orders_billing_address
        FOREIGN KEY (billing_address_id)
        REFERENCES customer_addresses (address_id)
        ON UPDATE CASCADE,
    CONSTRAINT fk_orders_shipping_address
        FOREIGN KEY (shipping_address_id)
        REFERENCES customer_addresses (address_id)
        ON UPDATE CASCADE
);

CREATE TABLE order_items (
    order_item_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    product_sku varchar(80) NOT NULL,
    product_name varchar(240) NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_order_items_order
        FOREIGN KEY (order_id)
        REFERENCES orders (order_id)
        ON UPDATE CASCADE,
    CONSTRAINT fk_order_items_product
        FOREIGN KEY (product_id)
        REFERENCES products (product_id)
        ON UPDATE CASCADE
);

CREATE TABLE payment_transactions (
    payment_transaction_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    transaction_reference varchar(180) NOT NULL UNIQUE,
    payment_provider varchar(80) NOT NULL,
    transaction_type varchar(40) NOT NULL,
    transaction_status varchar(40) NOT NULL,
    amount numeric(14,2) NOT NULL,
    currency_code varchar(3) NOT NULL DEFAULT 'USD',
    provider_response json,
    processed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_payment_transactions_order
        FOREIGN KEY (order_id)
        REFERENCES orders (order_id)
        ON UPDATE CASCADE
);

CREATE TABLE shipments (
    shipment_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    shipment_reference varchar(120) NOT NULL UNIQUE,
    carrier_name varchar(100),
    service_level varchar(100),
    tracking_number varchar(180),
    shipment_status varchar(40) NOT NULL DEFAULT 'pending',
    shipped_at timestamptz,
    delivered_at timestamptz,
    estimated_delivery_at timestamptz,
    destination_country_code varchar(2),
    shipping_metadata json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_shipments_order
        FOREIGN KEY (order_id)
        REFERENCES orders (order_id)
        ON UPDATE CASCADE
);

CREATE TABLE shipment_items (
    shipment_id bigint NOT NULL,
    order_item_id bigint NOT NULL,
    quantity integer NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (shipment_id, order_item_id),
    CONSTRAINT fk_shipment_items_shipment
        FOREIGN KEY (shipment_id)
        REFERENCES shipments (shipment_id)
        ON UPDATE CASCADE,
    CONSTRAINT fk_shipment_items_order_item
        FOREIGN KEY (order_item_id)
        REFERENCES order_items (order_item_id)
        ON UPDATE CASCADE
);

CREATE TABLE audit_log (
    audit_id bigint PRIMARY KEY,
    actor_username varchar(180),
    action_name varchar(120) NOT NULL,
    entity_type varchar(120) NOT NULL,
    entity_identifier varchar(240),
    request_identifier varchar(180),
    source_ip_address varchar(80),
    before_state json,
    after_state json,
    event_metadata json,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_customers_account_status
    ON customers (account_status);

CREATE INDEX idx_customer_addresses_customer_id
    ON customer_addresses (customer_id);

CREATE INDEX idx_categories_parent_category_id
    ON categories (parent_category_id);

CREATE INDEX idx_products_category_id
    ON products (category_id);

CREATE INDEX idx_products_active_name
    ON products (is_active, product_name);

CREATE INDEX idx_orders_customer_id_created_at
    ON orders (customer_id, created_at);

CREATE INDEX idx_orders_status_created_at
    ON orders (order_status, created_at);

CREATE INDEX idx_order_items_order_id
    ON order_items (order_id);

CREATE INDEX idx_payment_transactions_order_id
    ON payment_transactions (order_id);

CREATE INDEX idx_shipments_order_id
    ON shipments (order_id);

CREATE INDEX idx_shipments_tracking_number
    ON shipments (tracking_number);

CREATE INDEX idx_audit_log_entity
    ON audit_log (entity_type, entity_identifier);

CREATE INDEX idx_audit_log_occurred_at
    ON audit_log (occurred_at);

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_admin;

GRANT SELECT ON application_settings TO app_reader;
GRANT SELECT ON customers TO app_reader;
GRANT SELECT ON customer_addresses TO app_reader;
GRANT SELECT ON categories TO app_reader;
GRANT SELECT ON products TO app_reader;
GRANT SELECT ON product_categories TO app_reader;
GRANT SELECT ON orders TO app_reader;
GRANT SELECT ON order_items TO app_reader;
GRANT SELECT ON payment_transactions TO app_reader;
GRANT SELECT ON shipments TO app_reader;
GRANT SELECT ON shipment_items TO app_reader;
GRANT SELECT ON audit_log TO app_reader;

GRANT SELECT, INSERT, UPDATE ON application_settings TO app_writer;
GRANT SELECT, INSERT, UPDATE ON customers TO app_writer;
GRANT SELECT, INSERT, UPDATE ON customer_addresses TO app_writer;
GRANT SELECT, INSERT, UPDATE ON categories TO app_writer;
GRANT SELECT, INSERT, UPDATE ON products TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_categories TO app_writer;
GRANT SELECT, INSERT, UPDATE ON orders TO app_writer;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_writer;
GRANT SELECT, INSERT, UPDATE ON payment_transactions TO app_writer;
GRANT SELECT, INSERT, UPDATE ON shipments TO app_writer;
GRANT SELECT, INSERT, UPDATE ON shipment_items TO app_writer;
GRANT SELECT, INSERT ON audit_log TO app_writer;

GRANT ALL PRIVILEGES ON application_settings TO app_admin;
GRANT ALL PRIVILEGES ON customers TO app_admin;
GRANT ALL PRIVILEGES ON customer_addresses TO app_admin;
GRANT ALL PRIVILEGES ON categories TO app_admin;
GRANT ALL PRIVILEGES ON products TO app_admin;
GRANT ALL PRIVILEGES ON product_categories TO app_admin;
GRANT ALL PRIVILEGES ON orders TO app_admin;
GRANT ALL PRIVILEGES ON order_items TO app_admin;
GRANT ALL PRIVILEGES ON payment_transactions TO app_admin;
GRANT ALL PRIVILEGES ON shipments TO app_admin;
GRANT ALL PRIVILEGES ON shipment_items TO app_admin;
GRANT ALL PRIVILEGES ON audit_log TO app_admin;

REVOKE INSERT, UPDATE, DELETE ON audit_log FROM app_reader;
REVOKE DELETE ON customers FROM app_writer;
REVOKE DELETE ON orders FROM app_writer;
REVOKE DELETE ON products FROM app_writer;