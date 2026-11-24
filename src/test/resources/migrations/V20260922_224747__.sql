-- ============================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates schema, tables, roles/users and grants permissions
-- Idempotent: drops existing entities before creating new ones
-- ============================================================

-- ------------------------------------------------------------
-- STEP 1: Clean up existing tables (reverse dependency order)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS corporate.order_items;
DROP TABLE IF EXISTS corporate.inventory_logs;
DROP TABLE IF EXISTS corporate.orders;
DROP TABLE IF EXISTS corporate.products;
DROP TABLE IF EXISTS corporate.suppliers;
DROP TABLE IF EXISTS corporate.categories;
DROP TABLE IF EXISTS corporate.employees;
DROP TABLE IF EXISTS corporate.customers;
DROP TABLE IF EXISTS corporate.departments;
DROP TABLE IF EXISTS corporate.audit_trail;

-- ------------------------------------------------------------
-- STEP 2: Clean up schema and recreate it
-- ------------------------------------------------------------
DROP SCHEMA IF EXISTS corporate;
CREATE SCHEMA corporate;

-- ------------------------------------------------------------
-- STEP 3: Clean up existing roles/users and recreate them
-- ------------------------------------------------------------
DROP ROLE IF EXISTS corporate_admin;
DROP ROLE IF EXISTS corporate_write;
DROP ROLE IF EXISTS corporate_readonly;
DROP ROLE IF EXISTS corporate_reporting;

CREATE ROLE corporate_admin
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    CREATEDB;

CREATE ROLE corporate_write
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE corporate_readonly
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE corporate_reporting
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- STEP 4: Create core tables
-- ------------------------------------------------------------

CREATE TABLE corporate.departments (
    department_id      SERIAL PRIMARY KEY,
    department_name    VARCHAR(100) NOT NULL UNIQUE,
    location           VARCHAR(150),
    budget             NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (budget >= 0),
    created_at         TIMESTAMP NOT NULL DEFAULT now()
);

CREATE TABLE corporate.employees (
    employee_id        SERIAL PRIMARY KEY,
    first_name         VARCHAR(60) NOT NULL,
    last_name          VARCHAR(60) NOT NULL,
    email               VARCHAR(120) NOT NULL UNIQUE,
    hire_date          DATE NOT NULL DEFAULT current_date,
    salary             NUMERIC(12,2) NOT NULL CHECK (salary > 0),
    department_id      INTEGER REFERENCES corporate.departments(department_id) ON DELETE CASCADE,
    manager_id         INTEGER REFERENCES corporate.employees(employee_id),
    is_active          BOOLEAN NOT NULL DEFAULT true
);

CREATE TABLE corporate.customers (
    customer_id        SERIAL PRIMARY KEY,
    full_name          VARCHAR(150) NOT NULL,
    email               VARCHAR(120) NOT NULL UNIQUE,
    phone               VARCHAR(30),
    address            TEXT,
    created_at         TIMESTAMP NOT NULL DEFAULT now()
);

CREATE TABLE corporate.categories (
    category_id        SERIAL PRIMARY KEY,
    category_name      VARCHAR(100) NOT NULL UNIQUE,
    description        TEXT
);

CREATE TABLE corporate.suppliers (
    supplier_id        SERIAL PRIMARY KEY,
    supplier_name      VARCHAR(150) NOT NULL,
    contact_email      VARCHAR(120),
    contact_phone      VARCHAR(30),
    country            VARCHAR(80)
);

CREATE TABLE corporate.products (
    product_id         SERIAL PRIMARY KEY,
    product_name       VARCHAR(150) NOT NULL,
    category_id        INTEGER REFERENCES corporate.categories(category_id),
    supplier_id        INTEGER REFERENCES corporate.suppliers(supplier_id),
    unit_price         NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0),
    stock_quantity     INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    discontinued       BOOLEAN NOT NULL DEFAULT false
);

CREATE TABLE corporate.orders (
    order_id           SERIAL PRIMARY KEY,
    customer_id        INTEGER NOT NULL REFERENCES corporate.customers(customer_id),
    employee_id        INTEGER REFERENCES corporate.employees(employee_id),
    order_date         TIMESTAMP NOT NULL DEFAULT now(),
    status             VARCHAR(30) NOT NULL DEFAULT 'PENDING'
                        CHECK (status IN ('PENDING','PROCESSING','SHIPPED','DELIVERED','CANCELLED')),
    total_amount       NUMERIC(14,2) NOT NULL DEFAULT 0.00
);

CREATE TABLE corporate.order_items (
    order_item_id      SERIAL PRIMARY KEY,
    order_id           INTEGER NOT NULL REFERENCES corporate.orders(order_id) ON DELETE CASCADE,
    product_id         INTEGER NOT NULL REFERENCES corporate.products(product_id),
    quantity           INTEGER NOT NULL CHECK (quantity > 0),
    unit_price         NUMERIC(10,2) NOT NULL,
    line_total         NUMERIC(14,2) NOT NULL
);

CREATE TABLE corporate.inventory_logs (
    log_id             SERIAL PRIMARY KEY,
    product_id         INTEGER NOT NULL REFERENCES corporate.products(product_id),
    change_quantity    INTEGER NOT NULL,
    reason             VARCHAR(200),
    logged_at          TIMESTAMP NOT NULL DEFAULT now()
);

CREATE TABLE corporate.audit_trail (
    audit_id           SERIAL PRIMARY KEY,
    table_name         VARCHAR(100) NOT NULL,
    operation          VARCHAR(20) NOT NULL,
    changed_by         VARCHAR(100),
    changed_at         TIMESTAMP NOT NULL DEFAULT now(),
    old_data           TEXT,
    new_data           TEXT
);

-- ------------------------------------------------------------
-- STEP 5: Grant schema usage to all application roles
-- ------------------------------------------------------------
GRANT USAGE ON SCHEMA corporate TO corporate_admin;
GRANT USAGE ON SCHEMA corporate TO corporate_write;
GRANT USAGE ON SCHEMA corporate TO corporate_readonly;
GRANT USAGE ON SCHEMA corporate TO corporate_reporting;

-- ------------------------------------------------------------
-- STEP 6: Grant full privileges to admin role
-- ------------------------------------------------------------
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA corporate TO corporate_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA corporate TO corporate_admin;

-- ------------------------------------------------------------
-- STEP 7: Grant read/write privileges to write role
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA corporate TO corporate_write;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corporate TO corporate_write;

-- ------------------------------------------------------------
-- STEP 8: Grant read-only privileges to readonly role
-- ------------------------------------------------------------
GRANT SELECT ON ALL TABLES IN SCHEMA corporate TO corporate_readonly;

-- ------------------------------------------------------------
-- STEP 9: Grant limited reporting privileges
-- ------------------------------------------------------------
GRANT SELECT ON corporate.departments TO corporate_reporting;
GRANT SELECT ON corporate.employees TO corporate_reporting;
GRANT SELECT ON corporate.customers TO corporate_reporting;
GRANT SELECT ON corporate.categories TO corporate_reporting;
GRANT SELECT ON corporate.suppliers TO corporate_reporting;
GRANT SELECT ON corporate.products TO corporate_reporting;
GRANT SELECT ON corporate.orders TO corporate_reporting;
GRANT SELECT ON corporate.order_items TO corporate_reporting;
GRANT SELECT ON corporate.inventory_logs TO corporate_reporting;

-- ------------------------------------------------------------
-- STEP 10: Explicitly restrict sensitive audit data
-- ------------------------------------------------------------
REVOKE ALL ON corporate.audit_trail FROM corporate_reporting;
REVOKE ALL ON corporate.audit_trail FROM corporate_readonly;
REVOKE ALL ON corporate.audit_trail FROM corporate_write;
GRANT SELECT, INSERT ON corporate.audit_trail TO corporate_admin;