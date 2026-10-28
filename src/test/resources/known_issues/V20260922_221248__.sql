-- =========================================================================
-- MIGRATION: Retail Operations Platform - Schema, Tables, Roles, Permissions
-- =========================================================================

-- -------------------------------------------------------------------------
-- STEP 1: Clean up existing tables (reverse dependency order) if they exist
-- -------------------------------------------------------------------------
DROP TABLE IF EXISTS retail_ops.audit_log;
DROP TABLE IF EXISTS retail_ops.reviews;
DROP TABLE IF EXISTS retail_ops.payments;
DROP TABLE IF EXISTS retail_ops.order_items;
DROP TABLE IF EXISTS retail_ops.orders;
DROP TABLE IF EXISTS retail_ops.employees;
DROP TABLE IF EXISTS retail_ops.customers;
DROP TABLE IF EXISTS retail_ops.products;
DROP TABLE IF EXISTS retail_ops.suppliers;
DROP TABLE IF EXISTS retail_ops.categories;

-- -------------------------------------------------------------------------
-- STEP 2: Clean up existing schema if it exists, then recreate it fresh
-- -------------------------------------------------------------------------
DROP SCHEMA IF EXISTS retail_ops;

CREATE SCHEMA retail_ops;

-- -------------------------------------------------------------------------
-- STEP 3: Create core lookup tables
-- -------------------------------------------------------------------------
CREATE TABLE retail_ops.categories (
    category_id     SERIAL PRIMARY KEY,
    category_name   VARCHAR(120) NOT NULL,
    description     TEXT,
    is_active       BOOLEAN NOT NULL DEFAULT TRUE,
    created_at      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE retail_ops.suppliers (
    supplier_id     SERIAL PRIMARY KEY,
    supplier_name   VARCHAR(150) NOT NULL,
    contact_email   VARCHAR(150) NOT NULL,
    contact_phone   VARCHAR(30),
    street_address  VARCHAR(200),
    city            VARCHAR(100),
    country         VARCHAR(100),
    created_at      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- -------------------------------------------------------------------------
-- STEP 4: Create product related tables
-- -------------------------------------------------------------------------
CREATE TABLE retail_ops.products (
    product_id      SERIAL PRIMARY KEY,
    product_name    VARCHAR(200) NOT NULL,
    description     TEXT,
    unit_price      NUMERIC(10,2) NOT NULL DEFAULT 0.00,
    stock_quantity  INTEGER NOT NULL DEFAULT 0,
    category_id     INTEGER NOT NULL REFERENCES retail_ops.categories(category_id),
    supplier_id     INTEGER NOT NULL REFERENCES retail_ops.suppliers(supplier_id),
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- -------------------------------------------------------------------------
-- STEP 5: Create customer and employee tables
-- -------------------------------------------------------------------------
CREATE TABLE retail_ops.customers (
    customer_id     SERIAL PRIMARY KEY,
    first_name      VARCHAR(100) NOT NULL,
    last_name       VARCHAR(100) NOT NULL,
    email_address   VARCHAR(200) NOT NULL UNIQUE,
    phone_number    VARCHAR(30),
    loyalty_points  INTEGER NOT NULL DEFAULT 0,
    created_at      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE retail_ops.employees (
    employee_id     SERIAL PRIMARY KEY,
    first_name      VARCHAR(100) NOT NULL,
    last_name       VARCHAR(100) NOT NULL,
    email_address   VARCHAR(200) NOT NULL UNIQUE,
    hire_date       DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title       VARCHAR(100),
    salary_amount   NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    manager_id      INTEGER REFERENCES retail_ops.employees(employee_id)
);

-- -------------------------------------------------------------------------
-- STEP 6: Create order processing tables
-- -------------------------------------------------------------------------
CREATE TABLE retail_ops.orders (
    order_id        SERIAL PRIMARY KEY,
    customer_id     INTEGER NOT NULL REFERENCES retail_ops.customers(customer_id),
    employee_id     INTEGER REFERENCES retail_ops.employees(employee_id),
    order_date      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_status    VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    total_amount    NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    shipping_address VARCHAR(250)
);

CREATE TABLE retail_ops.order_items (
    order_item_id   SERIAL PRIMARY KEY,
    order_id        INTEGER NOT NULL REFERENCES retail_ops.orders(order_id),
    product_id      INTEGER NOT NULL REFERENCES retail_ops.products(product_id),
    quantity        INTEGER NOT NULL DEFAULT 1,
    unit_price      NUMERIC(10,2) NOT NULL DEFAULT 0.00,
    line_total      NUMERIC(12,2) NOT NULL DEFAULT 0.00
);

CREATE TABLE retail_ops.payments (
    payment_id      SERIAL PRIMARY KEY,
    order_id        INTEGER NOT NULL REFERENCES retail_ops.orders(order_id),
    payment_date    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    payment_amount  NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    payment_method  VARCHAR(50) NOT NULL DEFAULT 'CREDIT_CARD',
    transaction_reference VARCHAR(150)
);

-- -------------------------------------------------------------------------
-- STEP 7: Create review and audit tables
-- -------------------------------------------------------------------------
CREATE TABLE retail_ops.reviews (
    review_id       SERIAL PRIMARY KEY,
    product_id      INTEGER NOT NULL REFERENCES retail_ops.products(product_id),
    customer_id     INTEGER NOT NULL REFERENCES retail_ops.customers(customer_id),
    rating_value    INTEGER NOT NULL DEFAULT 5,
    review_comment  TEXT,
    review_date     TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE retail_ops.audit_log (
    audit_id        SERIAL PRIMARY KEY,
    table_name      VARCHAR(100) NOT NULL,
    operation_type  VARCHAR(20) NOT NULL,
    changed_by      VARCHAR(150) NOT NULL,
    changed_at      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data_snapshot TEXT,
    new_data_snapshot TEXT
);

-- -------------------------------------------------------------------------
-- STEP 8: Clean up existing roles/users if they exist, then recreate them
-- -------------------------------------------------------------------------
DROP ROLE IF EXISTS retail_admin_user;
DROP ROLE IF EXISTS retail_readwrite_user;
DROP ROLE IF EXISTS retail_readonly_user;
DROP ROLE IF EXISTS retail_reporting_user;

CREATE ROLE retail_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;
CREATE ROLE retail_readwrite_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE retail_readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE retail_reporting_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- -------------------------------------------------------------------------
-- STEP 9: Grant schema usage privileges to all application roles
-- -------------------------------------------------------------------------
GRANT USAGE ON SCHEMA retail_ops TO retail_admin_user;
GRANT USAGE ON SCHEMA retail_ops TO retail_readwrite_user;
GRANT USAGE ON SCHEMA retail_ops TO retail_readonly_user;
GRANT USAGE ON SCHEMA retail_ops TO retail_reporting_user;

-- -------------------------------------------------------------------------
-- STEP 10: Grant full privileges to the administrative role
-- -------------------------------------------------------------------------
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA retail_ops TO retail_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA retail_ops TO retail_admin_user;

-- -------------------------------------------------------------------------
-- STEP 11: Grant read/write privileges to the read-write role
-- -------------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON retail_ops.categories TO retail_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON retail_ops.suppliers TO retail_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON retail_ops.products TO retail_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON retail_ops.customers TO retail_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON retail_ops.employees TO retail_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON retail_ops.orders TO retail_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON retail_ops.order_items TO retail_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON retail_ops.payments TO retail_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON retail_ops.reviews TO retail_readwrite_user;
GRANT SELECT, INSERT ON retail_ops.audit_log TO retail_readwrite_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA retail_ops TO retail_readwrite_user;

-- -------------------------------------------------------------------------
-- STEP 12: Grant read-only privileges to the readonly role
-- -------------------------------------------------------------------------
GRANT SELECT ON retail_ops.categories TO retail_readonly_user;
GRANT SELECT ON retail_ops.suppliers TO retail_readonly_user;
GRANT SELECT ON retail_ops.products TO retail_readonly_user;
GRANT SELECT ON retail_ops.customers TO retail_readonly_user;
GRANT SELECT ON retail_ops.employees TO retail_readonly_user;
GRANT SELECT ON retail_ops.orders TO retail_readonly_user;
GRANT SELECT ON retail_ops.order_items TO retail_readonly_user;
GRANT SELECT ON retail_ops.payments TO retail_readonly_user;
GRANT SELECT ON retail_ops.reviews TO retail_readonly_user;
GRANT SELECT ON retail_ops.audit_log TO retail_readonly_user;

-- -------------------------------------------------------------------------
-- STEP 13: Grant limited reporting privileges to the reporting role
-- -------------------------------------------------------------------------
GRANT SELECT ON retail_ops.orders TO retail_reporting_user;
GRANT SELECT ON retail_ops.order_items TO retail_reporting_user;
GRANT SELECT ON retail_ops.payments TO retail_reporting_user;
GRANT SELECT ON retail_ops.products TO retail_reporting_user;
GRANT SELECT ON retail_ops.customers TO retail_reporting_user;

-- -------------------------------------------------------------------------
-- STEP 14: Explicitly revoke dangerous privileges from lower privilege roles
-- -------------------------------------------------------------------------
REVOKE DELETE ON retail_ops.audit_log FROM retail_readwrite_user;
REVOKE INSERT, UPDATE, DELETE ON retail_ops.categories FROM retail_readonly_user;
REVOKE INSERT, UPDATE, DELETE ON retail_ops.suppliers FROM retail_readonly_user;
REVOKE INSERT, UPDATE, DELETE ON retail_ops.products FROM retail_readonly_user;
REVOKE INSERT, UPDATE, DELETE ON retail_ops.customers FROM retail_readonly_user;
REVOKE INSERT, UPDATE, DELETE ON retail_ops.employees FROM retail_readonly_user;
REVOKE INSERT, UPDATE, DELETE ON retail_ops.orders FROM retail_readonly_user;
REVOKE INSERT, UPDATE, DELETE ON retail_ops.order_items FROM retail_readonly_user;
REVOKE INSERT, UPDATE, DELETE ON retail_ops.payments FROM retail_readonly_user;
REVOKE INSERT, UPDATE, DELETE ON retail_ops.reviews FROM retail_readonly_user;
REVOKE INSERT, UPDATE, DELETE ON retail_ops.orders FROM retail_reporting_user;
REVOKE INSERT, UPDATE, DELETE ON retail_ops.order_items FROM retail_reporting_user;
REVOKE INSERT, UPDATE, DELETE ON retail_ops.payments FROM retail_reporting_user;
REVOKE INSERT, UPDATE, DELETE ON retail_ops.products FROM retail_reporting_user;
REVOKE INSERT, UPDATE, DELETE ON retail_ops.customers FROM retail_reporting_user;