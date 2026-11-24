DROP TABLE IF EXISTS audit_entries;
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS shipment_events;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS product_tags;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS app_users;

DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    CREATEDB
    CREATEROLE
    INHERIT;

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE app_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE TABLE app_users (
    user_id BIGSERIAL PRIMARY KEY,
    external_reference VARCHAR(128) NOT NULL UNIQUE,
    email VARCHAR(320) NOT NULL UNIQUE,
    display_name VARCHAR(200) NOT NULL,
    password_digest VARCHAR(500) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    last_login_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL UNIQUE REFERENCES app_users(user_id),
    customer_number VARCHAR(40) NOT NULL UNIQUE,
    legal_name VARCHAR(250) NOT NULL,
    billing_email VARCHAR(320) NOT NULL,
    phone_number VARCHAR(40),
    tax_identifier VARCHAR(100),
    status VARCHAR(30) NOT NULL DEFAULT 'active',
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id BIGSERIAL PRIMARY KEY,
    parent_category_id BIGINT REFERENCES categories(category_id),
    category_code VARCHAR(60) NOT NULL UNIQUE,
    category_name VARCHAR(180) NOT NULL,
    description TEXT,
    display_order INTEGER NOT NULL DEFAULT 0,
    is_visible BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id BIGINT NOT NULL REFERENCES categories(category_id),
    sku VARCHAR(80) NOT NULL UNIQUE,
    product_name VARCHAR(240) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(18, 4) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    inventory_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_threshold INTEGER NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_tags (
    product_id BIGINT NOT NULL REFERENCES products(product_id),
    tag_name VARCHAR(100) NOT NULL,
    tag_value VARCHAR(250) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (product_id, tag_name)
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id),
    order_number VARCHAR(50) NOT NULL UNIQUE,
    order_status VARCHAR(40) NOT NULL DEFAULT 'pending',
    subtotal_amount NUMERIC(18, 4) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(18, 4) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(18, 4) NOT NULL DEFAULT 0,
    shipping_amount NUMERIC(18, 4) NOT NULL DEFAULT 0,
    total_amount NUMERIC(18, 4) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    submitted_at TIMESTAMPTZ,
    fulfilled_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id),
    product_id BIGINT NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(18, 4) NOT NULL,
    discount_amount NUMERIC(18, 4) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(18, 4) NOT NULL DEFAULT 0,
    line_total NUMERIC(18, 4) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (order_id, product_id)
);

CREATE TABLE shipment_events (
    shipment_event_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id),
    event_code VARCHAR(60) NOT NULL,
    event_status VARCHAR(40) NOT NULL,
    carrier_name VARCHAR(120),
    tracking_reference VARCHAR(160),
    event_message TEXT,
    event_occurred_at TIMESTAMPTZ NOT NULL,
    recorded_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE payment_transactions (
    payment_transaction_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id),
    transaction_reference VARCHAR(160) NOT NULL UNIQUE,
    provider_name VARCHAR(100) NOT NULL,
    transaction_status VARCHAR(40) NOT NULL,
    amount NUMERIC(18, 4) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    provider_message TEXT,
    processed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_entries (
    audit_entry_id BIGSERIAL PRIMARY KEY,
    actor_user_id BIGINT REFERENCES app_users(user_id),
    entity_name VARCHAR(120) NOT NULL,
    entity_identifier VARCHAR(160) NOT NULL,
    action_name VARCHAR(80) NOT NULL,
    request_identifier VARCHAR(160),
    source_address VARCHAR(80),
    event_details TEXT,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE app_users OWNER TO app_owner;
ALTER TABLE customers OWNER TO app_owner;
ALTER TABLE categories OWNER TO app_owner;
ALTER TABLE products OWNER TO app_owner;
ALTER TABLE product_tags OWNER TO app_owner;
ALTER TABLE orders OWNER TO app_owner;
ALTER TABLE order_items OWNER TO app_owner;
ALTER TABLE shipment_events OWNER TO app_owner;
ALTER TABLE payment_transactions OWNER TO app_owner;
ALTER TABLE audit_entries OWNER TO app_owner;

CREATE INDEX customers_status_idx
    ON customers (status);

CREATE INDEX customers_created_at_idx
    ON customers (created_at);

CREATE INDEX categories_parent_category_id_idx
    ON categories (parent_category_id);

CREATE INDEX products_category_id_idx
    ON products (category_id);

CREATE INDEX products_active_name_idx
    ON products (is_active, product_name);

CREATE INDEX product_tags_tag_lookup_idx
    ON product_tags (tag_name, tag_value);

CREATE INDEX orders_customer_id_created_at_idx
    ON orders (customer_id, created_at DESC);

CREATE INDEX orders_status_created_at_idx
    ON orders (order_status, created_at DESC);

CREATE INDEX order_items_product_id_idx
    ON order_items (product_id);

CREATE INDEX shipment_events_order_id_occurred_at_idx
    ON shipment_events (order_id, event_occurred_at DESC);

CREATE INDEX payment_transactions_order_id_idx
    ON payment_transactions (order_id);

CREATE INDEX payment_transactions_status_processed_at_idx
    ON payment_transactions (transaction_status, processed_at);

CREATE INDEX audit_entries_entity_lookup_idx
    ON audit_entries (entity_name, entity_identifier, occurred_at DESC);

CREATE INDEX audit_entries_actor_user_id_idx
    ON audit_entries (actor_user_id);

REVOKE ALL ON TABLE app_users FROM PUBLIC;
REVOKE ALL ON TABLE customers FROM PUBLIC;
REVOKE ALL ON TABLE categories FROM PUBLIC;
REVOKE ALL ON TABLE products FROM PUBLIC;
REVOKE ALL ON TABLE product_tags FROM PUBLIC;
REVOKE ALL ON TABLE orders FROM PUBLIC;
REVOKE ALL ON TABLE order_items FROM PUBLIC;
REVOKE ALL ON TABLE shipment_events FROM PUBLIC;
REVOKE ALL ON TABLE payment_transactions FROM PUBLIC;
REVOKE ALL ON TABLE audit_entries FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_owner;

GRANT SELECT ON TABLE categories TO app_reader;
GRANT SELECT ON TABLE products TO app_reader;
GRANT SELECT ON TABLE product_tags TO app_reader;
GRANT SELECT ON TABLE customers TO app_reader;
GRANT SELECT ON TABLE orders TO app_reader;
GRANT SELECT ON TABLE order_items TO app_reader;
GRANT SELECT ON TABLE shipment_events TO app_reader;
GRANT SELECT ON TABLE payment_transactions TO app_reader;
GRANT SELECT ON TABLE audit_entries TO app_reader;

GRANT SELECT, INSERT, UPDATE ON TABLE customers TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE products TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE product_tags TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE orders TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE order_items TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE shipment_events TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE payment_transactions TO app_writer;
GRANT SELECT, INSERT ON TABLE audit_entries TO app_writer;
GRANT SELECT ON TABLE categories TO app_writer;

GRANT SELECT, INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER
    ON TABLE app_users TO app_owner;

GRANT SELECT, INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER
    ON TABLE customers TO app_owner;

GRANT SELECT, INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER
    ON TABLE categories TO app_owner;

GRANT SELECT, INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER
    ON TABLE products TO app_owner;

GRANT SELECT, INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER
    ON TABLE product_tags TO app_owner;

GRANT SELECT, INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER
    ON TABLE orders TO app_owner;

GRANT SELECT, INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER
    ON TABLE order_items TO app_owner;

GRANT SELECT, INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER
    ON TABLE shipment_events TO app_owner;

GRANT SELECT, INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER
    ON TABLE payment_transactions TO app_owner;

GRANT SELECT, INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER
    ON TABLE audit_entries TO app_owner;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_owner;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM app_reader;

GRANT app_reader TO app_writer;
GRANT app_writer TO app_owner;