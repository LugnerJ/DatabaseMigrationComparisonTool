DROP TABLE IF EXISTS app.audit_events;
DROP TABLE IF EXISTS app.payment_transactions;
DROP TABLE IF EXISTS app.order_items;
DROP TABLE IF EXISTS app.orders;
DROP TABLE IF EXISTS app.product_tags;
DROP TABLE IF EXISTS app.tags;
DROP TABLE IF EXISTS app.products;
DROP TABLE IF EXISTS app.categories;
DROP TABLE IF EXISTS app.customers;

DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE app_readonly
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE SCHEMA IF NOT EXISTS app;

REVOKE ALL
    ON SCHEMA app
    FROM PUBLIC;

CREATE TABLE app.customers
(
    customer_id BIGSERIAL PRIMARY KEY,
    external_reference VARCHAR(120) NOT NULL,
    first_name VARCHAR(120) NOT NULL,
    last_name VARCHAR(120) NOT NULL,
    email VARCHAR(320) NOT NULL,
    phone_number VARCHAR(40),
    birth_date DATE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    marketing_consent BOOLEAN NOT NULL DEFAULT FALSE,
    profile_data JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_external_reference_unique UNIQUE (external_reference),
    CONSTRAINT customers_email_unique UNIQUE (email),
    CONSTRAINT customers_email_nonempty CHECK (length(trim(email)) > 3),
    CONSTRAINT customers_name_nonempty CHECK (
        length(trim(first_name)) > 0
        AND length(trim(last_name)) > 0
    )
);

CREATE TABLE app.categories
(
    category_id BIGSERIAL PRIMARY KEY,
    parent_category_id BIGINT,
    category_code VARCHAR(80) NOT NULL,
    category_name VARCHAR(180) NOT NULL,
    description TEXT,
    display_order INTEGER NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT categories_code_unique UNIQUE (category_code),
    CONSTRAINT categories_name_unique UNIQUE (category_name),
    CONSTRAINT categories_display_order_valid CHECK (display_order >= 0),
    CONSTRAINT categories_parent_fk
        FOREIGN KEY (parent_category_id)
        REFERENCES app.categories (category_id)
        ON DELETE RESTRICT
);

CREATE TABLE app.products
(
    product_id BIGSERIAL PRIMARY KEY,
    category_id BIGINT NOT NULL,
    sku VARCHAR(100) NOT NULL,
    product_name VARCHAR(240) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(14, 2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    available_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 0,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    attributes JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_sku_unique UNIQUE (sku),
    CONSTRAINT products_category_fk
        FOREIGN KEY (category_id)
        REFERENCES app.categories (category_id)
        ON DELETE RESTRICT,
    CONSTRAINT products_price_valid CHECK (unit_price >= 0),
    CONSTRAINT products_quantity_valid CHECK (
        available_quantity >= 0
        AND reorder_level >= 0
    ),
    CONSTRAINT products_currency_valid CHECK (
        currency_code ~ '^[A-Z]{3}$'
    )
);

CREATE TABLE app.tags
(
    tag_id BIGSERIAL PRIMARY KEY,
    tag_name VARCHAR(100) NOT NULL,
    tag_description TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tags_name_unique UNIQUE (tag_name),
    CONSTRAINT tags_name_nonempty CHECK (length(trim(tag_name)) > 0)
);

CREATE TABLE app.product_tags
(
    product_id BIGINT NOT NULL,
    tag_id BIGINT NOT NULL,
    assigned_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    assigned_by VARCHAR(160),
    PRIMARY KEY (product_id, tag_id),
    CONSTRAINT product_tags_product_fk
        FOREIGN KEY (product_id)
        REFERENCES app.products (product_id)
        ON DELETE CASCADE,
    CONSTRAINT product_tags_tag_fk
        FOREIGN KEY (tag_id)
        REFERENCES app.tags (tag_id)
        ON DELETE CASCADE
);

CREATE TABLE app.orders
(
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    order_reference VARCHAR(120) NOT NULL,
    order_status VARCHAR(40) NOT NULL DEFAULT 'pending',
    payment_status VARCHAR(40) NOT NULL DEFAULT 'unpaid',
    shipping_address JSON NOT NULL,
    billing_address JSON NOT NULL,
    subtotal_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    shipping_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    placed_at TIMESTAMPTZ,
    fulfilled_at TIMESTAMPTZ,
    cancelled_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_reference_unique UNIQUE (order_reference),
    CONSTRAINT orders_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES app.customers (customer_id)
        ON DELETE RESTRICT,
    CONSTRAINT orders_status_valid CHECK (
        order_status IN (
            'pending',
            'confirmed',
            'processing',
            'shipped',
            'completed',
            'cancelled'
        )
    ),
    CONSTRAINT orders_payment_status_valid CHECK (
        payment_status IN (
            'unpaid',
            'authorized',
            'paid',
            'partially_refunded',
            'refunded',
            'failed'
        )
    ),
    CONSTRAINT orders_amounts_valid CHECK (
        subtotal_amount >= 0
        AND tax_amount >= 0
        AND shipping_amount >= 0
        AND discount_amount >= 0
        AND total_amount >= 0
    ),
    CONSTRAINT orders_total_consistency CHECK (
        total_amount = subtotal_amount
        + tax_amount
        + shipping_amount
        - discount_amount
    )
);

CREATE TABLE app.order_items
(
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    product_sku VARCHAR(100) NOT NULL,
    product_name VARCHAR(240) NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(14, 2) NOT NULL,
    line_discount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    line_tax NUMERIC(14, 2) NOT NULL DEFAULT 0,
    line_total NUMERIC(14, 2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id)
        REFERENCES app.orders (order_id)
        ON DELETE CASCADE,
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES app.products (product_id)
        ON DELETE RESTRICT,
    CONSTRAINT order_items_quantity_valid CHECK (quantity > 0),
    CONSTRAINT order_items_prices_valid CHECK (
        unit_price >= 0
        AND line_discount >= 0
        AND line_tax >= 0
        AND line_total >= 0
    )
);

CREATE TABLE app.payment_transactions
(
    payment_transaction_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    transaction_reference VARCHAR(180) NOT NULL,
    provider_name VARCHAR(100) NOT NULL,
    transaction_type VARCHAR(40) NOT NULL,
    transaction_status VARCHAR(40) NOT NULL,
    amount NUMERIC(14, 2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    provider_response JSON,
    processed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transactions_reference_unique
        UNIQUE (transaction_reference),
    CONSTRAINT payment_transactions_order_fk
        FOREIGN KEY (order_id)
        REFERENCES app.orders (order_id)
        ON DELETE RESTRICT,
    CONSTRAINT payment_transactions_type_valid CHECK (
        transaction_type IN (
            'authorization',
            'capture',
            'sale',
            'refund',
            'void'
        )
    ),
    CONSTRAINT payment_transactions_status_valid CHECK (
        transaction_status IN (
            'pending',
            'successful',
            'failed',
            'reversed'
        )
    ),
    CONSTRAINT payment_transactions_amount_valid CHECK (amount >= 0),
    CONSTRAINT payment_transactions_currency_valid CHECK (
        currency_code ~ '^[A-Z]{3}$'
    )
);

CREATE TABLE app.audit_events
(
    audit_event_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT,
    order_id BIGINT,
    event_type VARCHAR(120) NOT NULL,
    event_source VARCHAR(120) NOT NULL,
    event_message TEXT,
    event_payload JSON,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES app.customers (customer_id)
        ON DELETE RESTRICT,
    CONSTRAINT audit_events_order_fk
        FOREIGN KEY (order_id)
        REFERENCES app.orders (order_id)
        ON DELETE RESTRICT,
    CONSTRAINT audit_events_context_valid CHECK (
        customer_id IS NOT NULL
        OR order_id IS NOT NULL
    )
);

CREATE INDEX customers_last_name_idx
    ON app.customers (last_name, first_name);

CREATE INDEX customers_active_idx
    ON app.customers (is_active, created_at);

CREATE INDEX categories_parent_idx
    ON app.categories (parent_category_id);

CREATE INDEX products_category_idx
    ON app.products (category_id);

CREATE INDEX products_active_price_idx
    ON app.products (is_discontinued, unit_price);

CREATE INDEX product_tags_tag_idx
    ON app.product_tags (tag_id, product_id);

CREATE INDEX orders_customer_created_idx
    ON app.orders (customer_id, created_at DESC);

CREATE INDEX orders_status_created_idx
    ON app.orders (order_status, created_at DESC);

CREATE INDEX order_items_product_idx
    ON app.order_items (product_id);

CREATE INDEX payment_transactions_order_idx
    ON app.payment_transactions (order_id, created_at DESC);

CREATE INDEX audit_events_customer_time_idx
    ON app.audit_events (customer_id, occurred_at DESC);

CREATE INDEX audit_events_order_time_idx
    ON app.audit_events (order_id, occurred_at DESC);

GRANT USAGE
    ON SCHEMA app
    TO app_owner;

GRANT USAGE
    ON SCHEMA app
    TO app_writer;

GRANT USAGE
    ON SCHEMA app
    TO app_readonly;

GRANT ALL PRIVILEGES
    ON ALL TABLES IN SCHEMA app
    TO app_owner;

GRANT ALL PRIVILEGES
    ON ALL SEQUENCES IN SCHEMA app
    TO app_owner;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON ALL TABLES IN SCHEMA app
    TO app_writer;

GRANT USAGE, SELECT
    ON ALL SEQUENCES IN SCHEMA app
    TO app_writer;

GRANT SELECT
    ON ALL TABLES IN SCHEMA app
    TO app_readonly;

REVOKE INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER
    ON ALL TABLES IN SCHEMA app
    FROM app_readonly;

REVOKE UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER
    ON ALL TABLES IN SCHEMA app
    FROM app_writer;

GRANT SELECT
    ON app.customers
    TO app_readonly;

GRANT SELECT
    ON app.categories
    TO app_readonly;

GRANT SELECT
    ON app.products
    TO app_readonly;

GRANT SELECT
    ON app.tags
    TO app_readonly;

GRANT SELECT
    ON app.product_tags
    TO app_readonly;

GRANT SELECT
    ON app.orders
    TO app_readonly;

GRANT SELECT
    ON app.order_items
    TO app_readonly;

GRANT SELECT
    ON app.payment_transactions
    TO app_readonly;

GRANT SELECT
    ON app.audit_events
    TO app_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON app.customers
    TO app_writer;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON app.categories
    TO app_writer;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON app.products
    TO app_writer;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON app.tags
    TO app_writer;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON app.product_tags
    TO app_writer;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON app.orders
    TO app_writer;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON app.order_items
    TO app_writer;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON app.payment_transactions
    TO app_writer;

GRANT SELECT, INSERT
    ON app.audit_events
    TO app_writer;