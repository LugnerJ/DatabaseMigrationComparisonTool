-- ==========================================================
-- Complex Multi-Table Migration with Roles, Grants and Seed Data
-- Target: PostgreSQL 16
-- ==========================================================

-- ----------------------------------------------------------
-- 1. Create a dedicated analytics database (best effort, standalone)
-- ----------------------------------------------------------
DROP DATABASE IF EXISTS analytics_db;
CREATE DATABASE analytics_db;

-- ----------------------------------------------------------
-- 2. Create dedicated schema for the shop application
-- ----------------------------------------------------------
CREATE SCHEMA IF NOT EXISTS shop;

-- ----------------------------------------------------------
-- 3. Roles / Users setup (drop existing first, then recreate)
-- ----------------------------------------------------------
DROP ROLE IF EXISTS shop_admin;
CREATE ROLE shop_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS shop_writer;
CREATE ROLE shop_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS shop_reader;
CREATE ROLE shop_reader WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ----------------------------------------------------------
-- 4. Table creation block (children dropped before parents)
-- ----------------------------------------------------------
BEGIN;

DROP TABLE IF EXISTS shop.order_items;
DROP TABLE IF EXISTS shop.payments;
DROP TABLE IF EXISTS shop.orders;
DROP TABLE IF EXISTS shop.products;
DROP TABLE IF EXISTS shop.categories;
DROP TABLE IF EXISTS shop.customers;
DROP TABLE IF EXISTS shop.audit_log;

CREATE TABLE shop.categories (
    category_id         BIGSERIAL PRIMARY KEY,
    category_name       VARCHAR(150) NOT NULL,
    category_description TEXT,
    parent_category_id  BIGINT,
    created_at          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    CONSTRAINT fk_categories_parent FOREIGN KEY (parent_category_id) REFERENCES shop.categories(category_id)
);

CREATE TABLE shop.customers (
    customer_id         BIGSERIAL PRIMARY KEY,
    first_name           VARCHAR(100) NOT NULL,
    last_name            VARCHAR(100) NOT NULL,
    email                VARCHAR(255) NOT NULL UNIQUE,
    phone_number         VARCHAR(30),
    date_of_birth        DATE,
    loyalty_points       INTEGER NOT NULL DEFAULT 0,
    metadata             JSONB,
    created_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE shop.products (
    product_id           BIGSERIAL PRIMARY KEY,
    product_name         VARCHAR(200) NOT NULL,
    product_sku          VARCHAR(64) NOT NULL UNIQUE,
    category_id          BIGINT NOT NULL,
    unit_price           NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    stock_quantity       INTEGER NOT NULL DEFAULT 0,
    is_active            BOOLEAN NOT NULL DEFAULT TRUE,
    product_details      JSONB,
    created_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    CONSTRAINT fk_products_category FOREIGN KEY (category_id) REFERENCES shop.categories(category_id)
);

CREATE TABLE shop.orders (
    order_id             BIGSERIAL PRIMARY KEY,
    customer_id          BIGINT NOT NULL,
    order_status         VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    order_total          NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    shipping_address      TEXT,
    billing_address       TEXT,
    placed_at            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES shop.customers(customer_id)
);

CREATE TABLE shop.order_items (
    order_item_id         BIGSERIAL PRIMARY KEY,
    order_id              BIGINT NOT NULL,
    product_id            BIGINT NOT NULL,
    quantity              INTEGER NOT NULL DEFAULT 1,
    unit_price            NUMERIC(12,2) NOT NULL,
    line_total            NUMERIC(14,2) NOT NULL,
    CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES shop.orders(order_id),
    CONSTRAINT fk_order_items_product FOREIGN KEY (product_id) REFERENCES shop.products(product_id)
);

CREATE TABLE shop.payments (
    payment_id            BIGSERIAL PRIMARY KEY,
    order_id               BIGINT NOT NULL,
    payment_method         VARCHAR(50) NOT NULL,
    payment_amount         NUMERIC(14,2) NOT NULL,
    payment_status         VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    transaction_reference  VARCHAR(100),
    paid_at                TIMESTAMP WITHOUT TIME ZONE,
    CONSTRAINT fk_payments_order FOREIGN KEY (order_id) REFERENCES shop.orders(order_id)
);

CREATE TABLE shop.audit_log (
    audit_id              BIGSERIAL PRIMARY KEY,
    table_name             VARCHAR(100) NOT NULL,
    operation_type         VARCHAR(20) NOT NULL,
    changed_by              VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    change_details          JSONB,
    changed_at              TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

COMMIT;

-- ----------------------------------------------------------
-- 5. ALTER TABLE statements (each runs autonomously / autocommit)
-- ----------------------------------------------------------
ALTER TABLE shop.customers ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10) DEFAULT 'en';

ALTER TABLE shop.products ADD COLUMN IF NOT EXISTS discontinued_at TIMESTAMP WITHOUT TIME ZONE;

ALTER TABLE shop.orders ADD COLUMN IF NOT EXISTS cancelled_reason TEXT;

ALTER TABLE shop.payments ADD COLUMN IF NOT EXISTS refunded_amount NUMERIC(14,2) DEFAULT 0.00;

ALTER TABLE shop.audit_log ADD COLUMN IF NOT EXISTS source_ip_text VARCHAR(64);

-- ----------------------------------------------------------
-- 6. Permission / Grant management
-- ----------------------------------------------------------
GRANT USAGE ON SCHEMA shop TO shop_admin, shop_writer, shop_reader;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA shop TO shop_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA shop TO shop_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA shop TO shop_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA shop TO shop_writer;

GRANT SELECT ON ALL TABLES IN SCHEMA shop TO shop_reader;

REVOKE ALL PRIVILEGES ON shop.audit_log FROM shop_writer;
GRANT SELECT ON shop.audit_log TO shop_writer;

REVOKE INSERT, UPDATE, DELETE ON shop.audit_log FROM shop_reader;
GRANT SELECT ON shop.audit_log TO shop_reader;

-- ----------------------------------------------------------
-- 7. Seed data block, committed separately to keep transactions short
-- ----------------------------------------------------------
BEGIN;

INSERT INTO shop.categories (category_name, category_description) VALUES
    ('Electronics', 'Devices, gadgets and accessories'),
    ('Books', 'Printed and digital reading material'),
    ('Clothing', 'Apparel for all age groups'),
    ('Home & Garden', 'Furniture and outdoor equipment');

INSERT INTO shop.customers (first_name, last_name, email, phone_number) VALUES
    ('Alice', 'Johnson', 'alice.johnson@example.com', '555-0100'),
    ('Bob', 'Smith', 'bob.smith@example.com', '555-0101'),
    ('Carla', 'Nguyen', 'carla.nguyen@example.com', '555-0102');

COMMIT;

BEGIN;

INSERT INTO shop.products (product_name, product_sku, category_id, unit_price, stock_quantity) VALUES
    ('Wireless Mouse', 'ELEC-0001', 1, 19.99, 150),
    ('Mechanical Keyboard', 'ELEC-0002', 1, 79.99, 80),
    ('Science Fiction Novel', 'BOOK-0001', 2, 14.50, 200),
    ('Cotton T-Shirt', 'CLOTH-0001', 3, 9.99, 300);

INSERT INTO shop.orders (customer_id, order_status, order_total, shipping_address) VALUES
    (1, 'CONFIRMED', 99.98, '123 Main Street, Springfield'),
    (2, 'PENDING', 14.50, '456 Oak Avenue, Rivertown');

COMMIT;

BEGIN;

INSERT INTO shop.order_items (order_id, product_id, quantity, unit_price, line_total) VALUES
    (1, 1, 1, 19.99, 19.99),
    (1, 2, 1, 79.99, 79.99),
    (2, 3, 1, 14.50, 14.50);

INSERT INTO shop.payments (order_id, payment_method, payment_amount, payment_status, paid_at) VALUES
    (1, 'CREDIT_CARD', 99.98, 'COMPLETED', NOW()),
    (2, 'PAYPAL', 14.50, 'PENDING', NULL);

COMMIT;