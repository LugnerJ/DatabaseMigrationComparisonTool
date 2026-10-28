DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS customer_orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS product_categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS application_settings;

DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_administrator;

CREATE ROLE app_administrator
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    CREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE app_readonly
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE TABLE application_settings
(
    setting_id BIGSERIAL PRIMARY KEY,
    setting_key VARCHAR(150) NOT NULL UNIQUE,
    setting_value TEXT NOT NULL,
    description TEXT,
    is_sensitive BOOLEAN NOT NULL DEFAULT FALSE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT application_settings_key_format
        CHECK (length(trim(setting_key)) >= 3),
    CONSTRAINT application_settings_value_format
        CHECK (length(setting_value) > 0)
);

CREATE TABLE customers
(
    customer_id BIGSERIAL PRIMARY KEY,
    external_reference UUID NOT NULL UNIQUE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(320) NOT NULL UNIQUE,
    phone_number VARCHAR(40),
    birth_date DATE,
    preferred_currency CHAR(3) NOT NULL DEFAULT 'USD',
    account_status VARCHAR(20) NOT NULL DEFAULT 'active',
    marketing_consent BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_name_format
        CHECK (length(trim(first_name)) > 0 AND length(trim(last_name)) > 0),
    CONSTRAINT customers_currency_format
        CHECK (preferred_currency ~ '^[A-Z]{3}$'),
    CONSTRAINT customers_status_format
        CHECK (account_status IN ('active', 'inactive', 'suspended', 'closed'))
);

CREATE TABLE product_categories
(
    category_id BIGSERIAL PRIMARY KEY,
    parent_category_id BIGINT,
    category_code VARCHAR(50) NOT NULL UNIQUE,
    category_name VARCHAR(150) NOT NULL,
    category_description TEXT,
    display_order INTEGER NOT NULL DEFAULT 0,
    is_visible BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_categories_parent_fk
        FOREIGN KEY (parent_category_id)
        REFERENCES product_categories (category_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT product_categories_order_format
        CHECK (display_order >= 0),
    CONSTRAINT product_categories_name_format
        CHECK (length(trim(category_name)) >= 2)
);

CREATE TABLE products
(
    product_id BIGSERIAL PRIMARY KEY,
    category_id BIGINT NOT NULL,
    stock_keeping_unit VARCHAR(80) NOT NULL UNIQUE,
    product_name VARCHAR(200) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(14,2) NOT NULL,
    tax_rate NUMERIC(6,3) NOT NULL DEFAULT 0,
    available_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_threshold INTEGER NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    introduced_on DATE NOT NULL DEFAULT CURRENT_DATE,
    discontinued_on DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_category_fk
        FOREIGN KEY (category_id)
        REFERENCES product_categories (category_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT products_price_format
        CHECK (unit_price >= 0),
    CONSTRAINT products_tax_format
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT products_inventory_format
        CHECK (available_quantity >= 0 AND reorder_threshold >= 0),
    CONSTRAINT products_date_format
        CHECK (discontinued_on IS NULL OR discontinued_on >= introduced_on)
);

CREATE TABLE customer_orders
(
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    order_number VARCHAR(40) NOT NULL UNIQUE,
    order_status VARCHAR(25) NOT NULL DEFAULT 'pending',
    subtotal_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    shipping_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    placed_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at TIMESTAMPTZ,
    cancelled_at TIMESTAMPTZ,
    CONSTRAINT customer_orders_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT customer_orders_status_format
        CHECK (order_status IN ('pending', 'confirmed', 'processing', 'shipped', 'completed', 'cancelled')),
    CONSTRAINT customer_orders_amount_format
        CHECK (
            subtotal_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND discount_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT customer_orders_currency_format
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT customer_orders_completion_format
        CHECK (fulfilled_at IS NULL OR fulfilled_at >= placed_at),
    CONSTRAINT customer_orders_cancellation_format
        CHECK (cancelled_at IS NULL OR cancelled_at >= placed_at)
);

CREATE TABLE order_items
(
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(14,2) NOT NULL,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    line_total NUMERIC(14,2) NOT NULL,
    item_notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id)
        REFERENCES customer_orders (order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES products (product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT order_items_quantity_format
        CHECK (quantity > 0),
    CONSTRAINT order_items_amount_format
        CHECK (unit_price >= 0 AND tax_amount >= 0 AND line_total >= 0),
    CONSTRAINT order_items_unique_product
        UNIQUE (order_id, product_id)
);

CREATE TABLE payment_transactions
(
    payment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    transaction_reference VARCHAR(120) NOT NULL UNIQUE,
    payment_provider VARCHAR(60) NOT NULL,
    payment_method VARCHAR(30) NOT NULL,
    payment_status VARCHAR(25) NOT NULL DEFAULT 'initiated',
    amount NUMERIC(14,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    provider_response_code VARCHAR(40),
    provider_response_message TEXT,
    processed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transactions_order_fk
        FOREIGN KEY (order_id)
        REFERENCES customer_orders (order_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT payment_transactions_amount_format
        CHECK (amount > 0),
    CONSTRAINT payment_transactions_currency_format
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT payment_transactions_status_format
        CHECK (payment_status IN ('initiated', 'authorized', 'captured', 'failed', 'refunded', 'voided')),
    CONSTRAINT payment_transactions_processed_format
        CHECK (
            (payment_status IN ('initiated', 'failed') AND processed_at IS NULL)
            OR
            (payment_status IN ('authorized', 'captured', 'refunded', 'voided') AND processed_at IS NOT NULL)
        )
);

CREATE TABLE audit_events
(
    audit_event_id BIGSERIAL PRIMARY KEY,
    entity_name VARCHAR(100) NOT NULL,
    entity_identifier VARCHAR(150) NOT NULL,
    event_type VARCHAR(40) NOT NULL,
    actor_name VARCHAR(150) NOT NULL,
    event_timestamp TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    source_address VARCHAR(80),
    event_summary TEXT NOT NULL,
    previous_value TEXT,
    current_value TEXT,
    CONSTRAINT audit_events_entity_format
        CHECK (length(trim(entity_name)) > 0 AND length(trim(entity_identifier)) > 0),
    CONSTRAINT audit_events_event_type_format
        CHECK (event_type IN ('insert', 'update', 'delete', 'login', 'logout', 'access', 'export'))
);

CREATE INDEX customers_last_name_email_idx
    ON customers (last_name, first_name, email_address);

CREATE INDEX customers_status_created_idx
    ON customers (account_status, created_at DESC);

CREATE INDEX product_categories_parent_order_idx
    ON product_categories (parent_category_id, display_order);

CREATE INDEX products_category_active_idx
    ON products (category_id, is_active, product_name);

CREATE INDEX products_price_inventory_idx
    ON products (unit_price, available_quantity);

CREATE INDEX customer_orders_customer_date_idx
    ON customer_orders (customer_id, placed_at DESC);

CREATE INDEX customer_orders_status_date_idx
    ON customer_orders (order_status, placed_at DESC);

CREATE INDEX order_items_product_order_idx
    ON order_items (product_id, order_id);

CREATE INDEX payment_transactions_order_status_idx
    ON payment_transactions (order_id, payment_status);

CREATE INDEX payment_transactions_processed_idx
    ON payment_transactions (processed_at DESC);

CREATE INDEX audit_events_entity_time_idx
    ON audit_events (entity_name, entity_identifier, event_timestamp DESC);

REVOKE ALL ON TABLE application_settings FROM PUBLIC;
REVOKE ALL ON TABLE customers FROM PUBLIC;
REVOKE ALL ON TABLE product_categories FROM PUBLIC;
REVOKE ALL ON TABLE products FROM PUBLIC;
REVOKE ALL ON TABLE customer_orders FROM PUBLIC;
REVOKE ALL ON TABLE order_items FROM PUBLIC;
REVOKE ALL ON TABLE payment_transactions FROM PUBLIC;
REVOKE ALL ON TABLE audit_events FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_administrator;

GRANT SELECT ON TABLE customers TO app_readonly;
GRANT SELECT ON TABLE product_categories TO app_readonly;
GRANT SELECT ON TABLE products TO app_readonly;
GRANT SELECT ON TABLE customer_orders TO app_readonly;
GRANT SELECT ON TABLE order_items TO app_readonly;
GRANT SELECT ON TABLE payment_transactions TO app_readonly;
GRANT SELECT ON TABLE audit_events TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON TABLE customers TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE product_categories TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE products TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_orders TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE order_items TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE payment_transactions TO app_writer;
GRANT SELECT, INSERT ON TABLE audit_events TO app_writer;
GRANT SELECT ON TABLE application_settings TO app_writer;

GRANT ALL PRIVILEGES ON TABLE application_settings TO app_administrator;
GRANT ALL PRIVILEGES ON TABLE customers TO app_administrator;
GRANT ALL PRIVILEGES ON TABLE product_categories TO app_administrator;
GRANT ALL PRIVILEGES ON TABLE products TO app_administrator;
GRANT ALL PRIVILEGES ON TABLE customer_orders TO app_administrator;
GRANT ALL PRIVILEGES ON TABLE order_items TO app_administrator;
GRANT ALL PRIVILEGES ON TABLE payment_transactions TO app_administrator;
GRANT ALL PRIVILEGES ON TABLE audit_events TO app_administrator;

GRANT USAGE, SELECT ON SEQUENCE application_settings_setting_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE product_categories_category_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE customer_orders_order_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE payment_transactions_payment_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE audit_events_audit_event_id_seq TO app_writer;

GRANT USAGE, SELECT, UPDATE ON SEQUENCE application_settings_setting_id_seq TO app_administrator;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE customers_customer_id_seq TO app_administrator;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE product_categories_category_id_seq TO app_administrator;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE products_product_id_seq TO app_administrator;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE customer_orders_order_id_seq TO app_administrator;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE order_items_order_item_id_seq TO app_administrator;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE payment_transactions_payment_id_seq TO app_administrator;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE audit_events_audit_event_id_seq TO app_administrator;

GRANT app_readonly TO app_writer;
GRANT app_writer TO app_administrator;
GRANT app_readonly TO app_administrator;