-- ============================================================
-- Migration: E-Commerce Platform Schema, Roles and Permissions
-- Target: PostgreSQL 16
-- ============================================================

-- ------------------------------------------------------------
-- Drop existing tables (children first) if they already exist
-- ------------------------------------------------------------
DROP TABLE IF EXISTS public.audit_log;
DROP TABLE IF EXISTS public.payments;
DROP TABLE IF EXISTS public.order_items;
DROP TABLE IF EXISTS public.orders;
DROP TABLE IF EXISTS public.addresses;
DROP TABLE IF EXISTS public.products;
DROP TABLE IF EXISTS public.categories;
DROP TABLE IF EXISTS public.customers;

-- ------------------------------------------------------------
-- Drop and recreate helper sequence for human readable order numbers
-- ------------------------------------------------------------
DROP SEQUENCE IF EXISTS public.order_number_seq;
CREATE SEQUENCE public.order_number_seq
    START WITH 100000
    INCREMENT BY 1
    NO MAXVALUE
    NO MINVALUE
    CACHE 1;

-- ------------------------------------------------------------
-- Table: categories
-- ------------------------------------------------------------
CREATE TABLE public.categories (
    category_id BIGSERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL,
    category_description TEXT,
    parent_category_id BIGINT NULL REFERENCES public.categories(category_id) ON DELETE RESTRICT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
    CONSTRAINT categories_name_not_blank_check CHECK (length(btrim(category_name)) > 0)
);

-- ------------------------------------------------------------
-- Table: products
-- ------------------------------------------------------------
CREATE TABLE public.products (
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(64) NOT NULL UNIQUE,
    product_name VARCHAR(255) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    category_id BIGINT NULL REFERENCES public.categories(category_id) ON DELETE RESTRICT,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
    CONSTRAINT products_price_non_negative_check CHECK (unit_price >= 0),
    CONSTRAINT products_stock_non_negative_check CHECK (stock_quantity >= 0)
);

-- ------------------------------------------------------------
-- Table: customers
-- ------------------------------------------------------------
CREATE TABLE public.customers (
    customer_id BIGSERIAL PRIMARY KEY,
    email VARCHAR(320) NOT NULL UNIQUE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    phone_number VARCHAR(32),
    date_of_birth DATE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
    CONSTRAINT customers_email_format_check CHECK (email LIKE '%@%')
);

-- ------------------------------------------------------------
-- Table: addresses
-- ------------------------------------------------------------
CREATE TABLE public.addresses (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES public.customers(customer_id) ON DELETE CASCADE,
    address_line_1 VARCHAR(255) NOT NULL,
    address_line_2 VARCHAR(255),
    city VARCHAR(120) NOT NULL,
    state_province VARCHAR(120),
    postal_code VARCHAR(20) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_default_shipping BOOLEAN NOT NULL DEFAULT FALSE,
    is_default_billing BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now()
);

-- ------------------------------------------------------------
-- Table: orders
-- ------------------------------------------------------------
CREATE TABLE public.orders (
    order_id BIGSERIAL PRIMARY KEY,
    order_number BIGINT NOT NULL DEFAULT nextval('public.order_number_seq'),
    customer_id BIGINT NOT NULL REFERENCES public.customers(customer_id) ON DELETE RESTRICT,
    shipping_address_id BIGINT NULL REFERENCES public.addresses(address_id) ON DELETE RESTRICT,
    billing_address_id BIGINT NULL REFERENCES public.addresses(address_id) ON DELETE RESTRICT,
    order_status VARCHAR(32) NOT NULL DEFAULT 'PENDING',
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
    CONSTRAINT orders_status_allowed_values_check CHECK (order_status IN ('PENDING','PROCESSING','SHIPPED','DELIVERED','CANCELLED','REFUNDED')),
    CONSTRAINT orders_total_non_negative_check CHECK (total_amount >= 0)
);

-- ------------------------------------------------------------
-- Table: order_items
-- ------------------------------------------------------------
CREATE TABLE public.order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES public.orders(order_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES public.products(product_id) ON DELETE RESTRICT,
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price NUMERIC(12,2) NOT NULL,
    line_subtotal NUMERIC(14,2) NOT NULL,
    CONSTRAINT order_items_quantity_positive_check CHECK (quantity > 0),
    CONSTRAINT order_items_unit_price_non_negative_check CHECK (unit_price >= 0)
);

-- ------------------------------------------------------------
-- Table: payments
-- ------------------------------------------------------------
CREATE TABLE public.payments (
    payment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES public.orders(order_id) ON DELETE CASCADE,
    payment_method VARCHAR(32) NOT NULL,
    payment_status VARCHAR(32) NOT NULL DEFAULT 'INITIATED',
    amount NUMERIC(14,2) NOT NULL,
    transaction_reference VARCHAR(128),
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
    CONSTRAINT payments_method_allowed_values_check CHECK (payment_method IN ('CREDIT_CARD','DEBIT_CARD','PAYPAL','BANK_TRANSFER','CRYPTO')),
    CONSTRAINT payments_status_allowed_values_check CHECK (payment_status IN ('INITIATED','AUTHORIZED','CAPTURED','FAILED','REFUNDED')),
    CONSTRAINT payments_amount_non_negative_check CHECK (amount >= 0)
);

-- ------------------------------------------------------------
-- Table: audit_log
-- ------------------------------------------------------------
CREATE TABLE public.audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(128) NOT NULL,
    operation_type VARCHAR(16) NOT NULL,
    changed_by VARCHAR(128) NOT NULL DEFAULT current_user,
    changed_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
    old_data JSONB,
    new_data JSONB,
    CONSTRAINT audit_log_operation_allowed_values_check CHECK (operation_type IN ('INSERT','UPDATE','DELETE'))
);

-- ------------------------------------------------------------
-- Additional column via autocommit ALTER TABLE (new column, no check on existing column)
-- ------------------------------------------------------------
ALTER TABLE public.customers ADD COLUMN loyalty_points INTEGER NOT NULL DEFAULT 0;

-- ------------------------------------------------------------
-- Indexes: drop if exist, then create
-- ------------------------------------------------------------
DROP INDEX IF EXISTS public.idx_categories_parent_category_id;
CREATE INDEX idx_categories_parent_category_id ON public.categories(parent_category_id);

DROP INDEX IF EXISTS public.idx_products_category_id;
CREATE INDEX idx_products_category_id ON public.products(category_id);

DROP INDEX IF EXISTS public.idx_products_sku;
CREATE INDEX idx_products_sku ON public.products(sku);

DROP INDEX IF EXISTS public.idx_customers_email;
CREATE INDEX idx_customers_email ON public.customers(email);

DROP INDEX IF EXISTS public.idx_addresses_customer_id;
CREATE INDEX idx_addresses_customer_id ON public.addresses(customer_id);

DROP INDEX IF EXISTS public.idx_orders_customer_id;
CREATE INDEX idx_orders_customer_id ON public.orders(customer_id);

DROP INDEX IF EXISTS public.idx_orders_order_status;
CREATE INDEX idx_orders_order_status ON public.orders(order_status);

DROP INDEX IF EXISTS public.idx_order_items_order_id;
CREATE INDEX idx_order_items_order_id ON public.order_items(order_id);

DROP INDEX IF EXISTS public.idx_order_items_product_id;
CREATE INDEX idx_order_items_product_id ON public.order_items(product_id);

DROP INDEX IF EXISTS public.idx_payments_order_id;
CREATE INDEX idx_payments_order_id ON public.payments(order_id);

DROP INDEX IF EXISTS public.idx_audit_log_table_name;
CREATE INDEX idx_audit_log_table_name ON public.audit_log(table_name);

-- ------------------------------------------------------------
-- Roles / Users: drop if exist, then create with fixed password
-- ------------------------------------------------------------
DROP ROLE IF EXISTS app_admin;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readwrite;
CREATE ROLE app_readwrite WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_service;
CREATE ROLE app_service WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- Schema level grants
-- ------------------------------------------------------------
GRANT USAGE ON SCHEMA public TO app_admin, app_readonly, app_readwrite, app_service;

-- ------------------------------------------------------------
-- Table level grants
-- ------------------------------------------------------------
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;

GRANT SELECT ON public.categories, public.products, public.customers, public.addresses, public.orders, public.order_items, public.payments TO app_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON public.categories, public.products, public.customers, public.addresses, public.orders, public.order_items, public.payments TO app_readwrite;

GRANT SELECT, INSERT, UPDATE ON public.orders, public.order_items, public.payments TO app_service;

GRANT SELECT, INSERT ON public.audit_log TO app_admin, app_service;

REVOKE ALL PRIVILEGES ON public.audit_log FROM app_readonly;
REVOKE ALL PRIVILEGES ON public.audit_log FROM app_readwrite;

-- ------------------------------------------------------------
-- Sequence level grants
-- ------------------------------------------------------------
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin, app_readwrite, app_service;

GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;