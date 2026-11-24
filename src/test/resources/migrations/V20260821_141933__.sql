-- ============================================================
-- COMPLEX MULTI-TABLE MIGRATION SCRIPT
-- Creates a fresh database, roles/users, tables, constraints,
-- indexes and permissions. Safe to re-run (idempotent drops).
-- ============================================================

-- ------------------------------------------------------------
-- STEP 1: Create a dedicated database for this migration
-- ------------------------------------------------------------
DROP DATABASE IF EXISTS company_operations_db;
CREATE DATABASE company_operations_db;

-- ------------------------------------------------------------
-- STEP 2: Roles / Users (cluster-wide objects)
-- ------------------------------------------------------------
DROP ROLE IF EXISTS app_admin_user;
CREATE ROLE app_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

DROP ROLE IF EXISTS app_readwrite_user;
CREATE ROLE app_readwrite_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readonly_user;
CREATE ROLE app_readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_auditor_user;
CREATE ROLE app_auditor_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- STEP 3: Drop existing tables (idempotency)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS audit_log CASCADE;

-- ------------------------------------------------------------
-- STEP 4: Core organizational tables
-- ------------------------------------------------------------
CREATE TABLE departments (
    department_id      SERIAL PRIMARY KEY,
    department_name     VARCHAR(120) NOT NULL,
    department_budget   NUMERIC(14,2) NOT NULL DEFAULT 0,
    created_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id         SERIAL PRIMARY KEY,
    first_name           VARCHAR(80) NOT NULL,
    last_name            VARCHAR(80) NOT NULL,
    email                VARCHAR(160) NOT NULL UNIQUE,
    hire_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    salary               NUMERIC(12,2) NOT NULL DEFAULT 0,
    department_id        INTEGER,
    manager_id           INTEGER,
    is_active            BOOLEAN NOT NULL DEFAULT TRUE,
    created_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 5: Catalog / product related tables
-- ------------------------------------------------------------
CREATE TABLE categories (
    category_id         SERIAL PRIMARY KEY,
    category_name         VARCHAR(120) NOT NULL,
    parent_category_id    INTEGER,
    description           TEXT,
    created_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id          SERIAL PRIMARY KEY,
    product_name          VARCHAR(200) NOT NULL,
    sku                    VARCHAR(64) NOT NULL UNIQUE,
    category_id            INTEGER,
    unit_price              NUMERIC(12,2) NOT NULL DEFAULT 0,
    stock_quantity           INTEGER NOT NULL DEFAULT 0,
    is_discontinued          BOOLEAN NOT NULL DEFAULT FALSE,
    created_at               TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at               TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 6: Customer & order tables
-- ------------------------------------------------------------
CREATE TABLE customers (
    customer_id           SERIAL PRIMARY KEY,
    full_name               VARCHAR(160) NOT NULL,
    email                    VARCHAR(160) NOT NULL UNIQUE,
    phone_number             VARCHAR(40),
    shipping_address          TEXT,
    billing_address           TEXT,
    loyalty_points            INTEGER NOT NULL DEFAULT 0,
    created_at                TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id               SERIAL PRIMARY KEY,
    customer_id              INTEGER NOT NULL,
    employee_id               INTEGER,
    order_date                 TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_status                VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    total_amount                 NUMERIC(14,2) NOT NULL DEFAULT 0,
    shipped_date                  TIMESTAMP,
    created_at                     TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id            SERIAL PRIMARY KEY,
    order_id                   INTEGER NOT NULL,
    product_id                  INTEGER NOT NULL,
    quantity                      INTEGER NOT NULL DEFAULT 1,
    unit_price                     NUMERIC(12,2) NOT NULL DEFAULT 0,
    line_total                      NUMERIC(14,2) NOT NULL DEFAULT 0,
    created_at                       TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 7: Audit log table
-- ------------------------------------------------------------
CREATE TABLE audit_log (
    audit_id              SERIAL PRIMARY KEY,
    table_name              VARCHAR(80) NOT NULL,
    operation_type            VARCHAR(20) NOT NULL,
    changed_by                  VARCHAR(120) NOT NULL DEFAULT CURRENT_USER,
    change_description            TEXT,
    changed_at                     TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 8: Foreign Key Constraints (ALTER TABLE, auto-commit safe)
-- ------------------------------------------------------------
ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES employees (employee_id);

ALTER TABLE categories
    ADD CONSTRAINT fk_categories_parent
    FOREIGN KEY (parent_category_id) REFERENCES categories (category_id);

ALTER TABLE products
    ADD CONSTRAINT fk_products_category
    FOREIGN KEY (category_id) REFERENCES categories (category_id);

ALTER TABLE orders
    ADD CONSTRAINT fk_orders_customer
    FOREIGN KEY (customer_id) REFERENCES customers (customer_id);

ALTER TABLE orders
    ADD CONSTRAINT fk_orders_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE order_items
    ADD CONSTRAINT fk_order_items_order
    FOREIGN KEY (order_id) REFERENCES orders (order_id);

ALTER TABLE order_items
    ADD CONSTRAINT fk_order_items_product
    FOREIGN KEY (product_id) REFERENCES products (product_id);

-- ------------------------------------------------------------
-- STEP 9: Helpful Indexes
-- ------------------------------------------------------------
CREATE INDEX idx_employees_department_id ON employees (department_id);
CREATE INDEX idx_products_category_id ON products (category_id);
CREATE INDEX idx_orders_customer_id ON orders (customer_id);
CREATE INDEX idx_orders_employee_id ON orders (employee_id);
CREATE INDEX idx_order_items_order_id ON order_items (order_id);
CREATE INDEX idx_order_items_product_id ON order_items (product_id);
CREATE INDEX idx_audit_log_table_name ON audit_log (table_name);

-- ------------------------------------------------------------
-- STEP 10: Grant Permissions
-- ------------------------------------------------------------
GRANT CONNECT ON DATABASE company_operations_db TO app_admin_user, app_readwrite_user, app_readonly_user, app_auditor_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments, employees, categories, products, customers, orders, order_items TO app_readwrite_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite_user;

GRANT SELECT ON departments, employees, categories, products, customers, orders, order_items TO app_readonly_user;

GRANT SELECT ON audit_log TO app_auditor_user;
GRANT INSERT ON audit_log TO app_readwrite_user;
GRANT INSERT ON audit_log TO app_admin_user;