-- ============================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates schema objects, roles/users and grants permissions
-- Target: PostgreSQL 16
-- ============================================================

-- ------------------------------------------------------------
-- STEP 1: Clean up existing tables (children first)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS customers;

-- ------------------------------------------------------------
-- STEP 2: Create core organizational tables
-- ------------------------------------------------------------
CREATE TABLE departments (
    department_id       SERIAL PRIMARY KEY,
    department_name     VARCHAR(120) NOT NULL UNIQUE,
    department_budget   NUMERIC(14,2) NOT NULL DEFAULT 0,
    department_location VARCHAR(200),
    created_at          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT now()
);

CREATE TABLE employees (
    employee_id         SERIAL PRIMARY KEY,
    first_name          VARCHAR(80)  NOT NULL,
    last_name           VARCHAR(80)  NOT NULL,
    email               VARCHAR(160) NOT NULL UNIQUE,
    hire_date           DATE NOT NULL DEFAULT CURRENT_DATE,
    salary              NUMERIC(12,2) NOT NULL DEFAULT 0,
    department_id       INTEGER REFERENCES departments(department_id),
    is_active           BOOLEAN NOT NULL DEFAULT TRUE,
    created_at          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT now()
);

CREATE TABLE customers (
    customer_id         SERIAL PRIMARY KEY,
    first_name          VARCHAR(80)  NOT NULL,
    last_name            VARCHAR(80)  NOT NULL,
    email               VARCHAR(160) NOT NULL UNIQUE,
    phone               VARCHAR(40),
    shipping_address    TEXT,
    billing_address     TEXT,
    created_at          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT now()
);

-- ------------------------------------------------------------
-- STEP 3: Create catalog related tables
-- ------------------------------------------------------------
CREATE TABLE categories (
    category_id         SERIAL PRIMARY KEY,
    category_name       VARCHAR(120) NOT NULL UNIQUE,
    category_description TEXT,
    created_at          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT now()
);

CREATE TABLE products (
    product_id          SERIAL PRIMARY KEY,
    product_name        VARCHAR(160) NOT NULL,
    category_id         INTEGER REFERENCES categories(category_id),
    unit_price          NUMERIC(12,2) NOT NULL DEFAULT 0,
    stock_quantity      INTEGER NOT NULL DEFAULT 0,
    is_discontinued     BOOLEAN NOT NULL DEFAULT FALSE,
    created_at          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT now()
);

-- ------------------------------------------------------------
-- STEP 4: Create transactional tables
-- ------------------------------------------------------------
CREATE TABLE orders (
    order_id            SERIAL PRIMARY KEY,
    customer_id         INTEGER NOT NULL REFERENCES customers(customer_id),
    employee_id         INTEGER REFERENCES employees(employee_id),
    order_date          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT now(),
    order_status        VARCHAR(30)  NOT NULL DEFAULT 'PENDING',
    total_amount        NUMERIC(14,2) NOT NULL DEFAULT 0
);

CREATE TABLE order_items (
    order_item_id        SERIAL PRIMARY KEY,
    order_id            INTEGER NOT NULL REFERENCES orders(order_id),
    product_id          INTEGER NOT NULL REFERENCES products(product_id),
    quantity            INTEGER NOT NULL DEFAULT 1,
    unit_price          NUMERIC(12,2) NOT NULL DEFAULT 0,
    line_total          NUMERIC(14,2) NOT NULL DEFAULT 0
);

-- ------------------------------------------------------------
-- STEP 5: Create audit table
-- ------------------------------------------------------------
CREATE TABLE audit_log (
    log_id              SERIAL PRIMARY KEY,
    table_name          VARCHAR(100) NOT NULL,
    operation_type      VARCHAR(20)  NOT NULL,
    changed_by          VARCHAR(120) NOT NULL DEFAULT current_user,
    changed_at          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT now(),
    old_data            JSONB,
    new_data            JSONB
);

-- ------------------------------------------------------------
-- STEP 6: Additional structural adjustments via ALTER TABLE
-- (non-view relations only, no check constraints added)
-- ------------------------------------------------------------
ALTER TABLE employees
    ADD COLUMN IF NOT EXISTS manager_id INTEGER REFERENCES employees(employee_id);

ALTER TABLE orders
    ADD COLUMN IF NOT EXISTS notes TEXT;

ALTER TABLE products
    ADD COLUMN IF NOT EXISTS sku VARCHAR(64) UNIQUE;

-- ------------------------------------------------------------
-- STEP 7: Drop existing roles/users before recreating them
-- ------------------------------------------------------------
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_readwrite;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_reporting;

-- ------------------------------------------------------------
-- STEP 8: Create roles/users with required password
-- ------------------------------------------------------------
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER CREATEDB CREATEROLE;
CREATE ROLE app_readwrite WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_reporting WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- STEP 9: Revoke default public privileges for safety
-- ------------------------------------------------------------
REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON customers FROM PUBLIC;
REVOKE ALL ON categories FROM PUBLIC;
REVOKE ALL ON products FROM PUBLIC;
REVOKE ALL ON orders FROM PUBLIC;
REVOKE ALL ON order_items FROM PUBLIC;
REVOKE ALL ON audit_log FROM PUBLIC;

-- ------------------------------------------------------------
-- STEP 10: Grant full privileges to admin role
-- ------------------------------------------------------------
GRANT ALL PRIVILEGES ON departments TO app_admin;
GRANT ALL PRIVILEGES ON employees TO app_admin;
GRANT ALL PRIVILEGES ON customers TO app_admin;
GRANT ALL PRIVILEGES ON categories TO app_admin;
GRANT ALL PRIVILEGES ON products TO app_admin;
GRANT ALL PRIVILEGES ON orders TO app_admin;
GRANT ALL PRIVILEGES ON order_items TO app_admin;
GRANT ALL PRIVILEGES ON audit_log TO app_admin;

-- ------------------------------------------------------------
-- STEP 11: Grant read/write privileges to readwrite role
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_readwrite;
GRANT SELECT ON departments TO app_readwrite;
GRANT SELECT ON employees TO app_readwrite;
GRANT SELECT, INSERT ON audit_log TO app_readwrite;

-- ------------------------------------------------------------
-- STEP 12: Grant read-only privileges to readonly role
-- ------------------------------------------------------------
GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON customers TO app_readonly;
GRANT SELECT ON categories TO app_readonly;
GRANT SELECT ON products TO app_readonly;
GRANT SELECT ON orders TO app_readonly;
GRANT SELECT ON order_items TO app_readonly;
GRANT SELECT ON audit_log TO app_readonly;

-- ------------------------------------------------------------
-- STEP 13: Grant limited reporting privileges to reporting role
-- ------------------------------------------------------------
GRANT SELECT ON orders TO app_reporting;
GRANT SELECT ON order_items TO app_reporting;
GRANT SELECT ON products TO app_reporting;
GRANT SELECT ON categories TO app_reporting;
GRANT SELECT ON customers TO app_reporting;

-- ------------------------------------------------------------
-- STEP 14: Grant usage on sequences for relevant roles
-- ------------------------------------------------------------
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO app_admin, app_readwrite;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO app_admin, app_readwrite;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO app_admin, app_readwrite;
GRANT USAGE, SELECT ON SEQUENCE categories_category_id_seq TO app_admin, app_readwrite;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO app_admin, app_readwrite;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO app_admin, app_readwrite;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO app_admin, app_readwrite;
GRANT USAGE, SELECT ON SEQUENCE audit_log_log_id_seq TO app_admin, app_readwrite;