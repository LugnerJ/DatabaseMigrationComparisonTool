-- ============================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates a new database, multiple tables, roles/users and
-- configures permissions for a sample e-commerce style schema
-- ============================================================

-- ------------------------------------------------------------
-- STEP 0: Create a dedicated analytics database (idempotent)
-- ------------------------------------------------------------
DROP DATABASE IF EXISTS shop_analytics_db;
CREATE DATABASE shop_analytics_db;

-- ------------------------------------------------------------
-- STEP 1: Clean up any pre-existing objects (reverse FK order)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS categories;

COMMIT;

-- ------------------------------------------------------------
-- STEP 2: Clean up and recreate application roles/users
-- ------------------------------------------------------------
DROP ROLE IF EXISTS shop_app_admin;
DROP ROLE IF EXISTS shop_app_readwrite;
DROP ROLE IF EXISTS shop_app_readonly;

CREATE ROLE shop_app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;
CREATE ROLE shop_app_readwrite WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE shop_app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

COMMIT;

-- ------------------------------------------------------------
-- STEP 3: Create core lookup tables
-- ------------------------------------------------------------
CREATE TABLE categories (
    category_id     BIGSERIAL PRIMARY KEY,
    category_name   VARCHAR(120) NOT NULL UNIQUE,
    description     TEXT,
    is_active       BOOLEAN NOT NULL DEFAULT TRUE,
    created_at      TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE suppliers (
    supplier_id     BIGSERIAL PRIMARY KEY,
    supplier_name   VARCHAR(150) NOT NULL,
    contact_email   VARCHAR(150) NOT NULL UNIQUE,
    contact_phone   VARCHAR(30),
    street_address  VARCHAR(255),
    city            VARCHAR(100),
    country         VARCHAR(100),
    created_at      TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

COMMIT;

-- ------------------------------------------------------------
-- STEP 4: Create dependent business tables
-- ------------------------------------------------------------
CREATE TABLE products (
    product_id      BIGSERIAL PRIMARY KEY,
    product_name    VARCHAR(200) NOT NULL,
    description     TEXT,
    unit_price      NUMERIC(12,2) NOT NULL CHECK (unit_price >= 0),
    stock_quantity  INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    category_id     BIGINT REFERENCES categories (category_id) ON DELETE RESTRICT,
    supplier_id     BIGINT REFERENCES suppliers (supplier_id) ON DELETE RESTRICT,
    created_at      TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id     BIGSERIAL PRIMARY KEY,
    first_name      VARCHAR(80) NOT NULL,
    last_name       VARCHAR(80) NOT NULL,
    email_address   VARCHAR(150) NOT NULL UNIQUE,
    phone_number    VARCHAR(30),
    street_address  VARCHAR(255),
    city            VARCHAR(100),
    country         VARCHAR(100),
    loyalty_points  INTEGER NOT NULL DEFAULT 0 CHECK (loyalty_points >= 0),
    created_at      TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id     BIGSERIAL PRIMARY KEY,
    first_name      VARCHAR(80) NOT NULL,
    last_name       VARCHAR(80) NOT NULL,
    email_address   VARCHAR(150) NOT NULL UNIQUE,
    hire_date       DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title       VARCHAR(100),
    salary          NUMERIC(12,2) NOT NULL CHECK (salary >= 0),
    manager_id      BIGINT REFERENCES employees (employee_id) ON DELETE RESTRICT,
    created_at      TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

COMMIT;

-- ------------------------------------------------------------
-- STEP 5: Create transactional tables
-- ------------------------------------------------------------
CREATE TABLE orders (
    order_id        BIGSERIAL PRIMARY KEY,
    customer_id     BIGINT NOT NULL REFERENCES customers (customer_id) ON DELETE RESTRICT,
    employee_id     BIGINT REFERENCES employees (employee_id) ON DELETE RESTRICT,
    order_date      TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_status    VARCHAR(30) NOT NULL DEFAULT 'PENDING' CHECK (order_status IN ('PENDING','PAID','SHIPPED','DELIVERED','CANCELLED')),
    total_amount    NUMERIC(14,2) NOT NULL DEFAULT 0 CHECK (total_amount >= 0),
    shipping_address VARCHAR(255),
    created_at      TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id   BIGSERIAL PRIMARY KEY,
    order_id        BIGINT NOT NULL REFERENCES orders (order_id) ON DELETE CASCADE,
    product_id      BIGINT NOT NULL REFERENCES products (product_id) ON DELETE RESTRICT,
    quantity        INTEGER NOT NULL CHECK (quantity > 0),
    unit_price      NUMERIC(12,2) NOT NULL CHECK (unit_price >= 0),
    line_total      NUMERIC(14,2) NOT NULL DEFAULT 0 CHECK (line_total >= 0)
);

CREATE TABLE audit_log (
    log_id          BIGSERIAL PRIMARY KEY,
    table_name      VARCHAR(100) NOT NULL,
    operation_type  VARCHAR(20) NOT NULL CHECK (operation_type IN ('INSERT','UPDATE','DELETE')),
    changed_by      VARCHAR(150) NOT NULL,
    old_data        TEXT,
    new_data        TEXT,
    changed_at      TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

COMMIT;

-- ------------------------------------------------------------
-- STEP 6: Create supporting indexes (idempotent)
-- ------------------------------------------------------------
DROP INDEX IF EXISTS idx_products_category_id;
CREATE INDEX idx_products_category_id ON products (category_id);

DROP INDEX IF EXISTS idx_products_supplier_id;
CREATE INDEX idx_products_supplier_id ON products (supplier_id);

DROP INDEX IF EXISTS idx_orders_customer_id;
CREATE INDEX idx_orders_customer_id ON orders (customer_id);

DROP INDEX IF EXISTS idx_order_items_order_id;
CREATE INDEX idx_order_items_order_id ON order_items (order_id);

DROP INDEX IF EXISTS idx_order_items_product_id;
CREATE INDEX idx_order_items_product_id ON order_items (product_id);

DROP INDEX IF EXISTS idx_audit_log_table_name;
CREATE INDEX idx_audit_log_table_name ON audit_log (table_name);

COMMIT;

-- ------------------------------------------------------------
-- STEP 7: Extend tables using ALTER TABLE (auto commit, no views)
-- ------------------------------------------------------------
ALTER TABLE customers ADD COLUMN IF NOT EXISTS marketing_opt_in BOOLEAN NOT NULL DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS department VARCHAR(100);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS notes TEXT;

COMMIT;

-- ------------------------------------------------------------
-- STEP 8: Configure role level privileges
-- ------------------------------------------------------------
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM shop_app_readonly;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM shop_app_readwrite;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM shop_app_admin;

GRANT CONNECT ON DATABASE postgres TO shop_app_admin, shop_app_readwrite, shop_app_readonly;

GRANT USAGE ON SCHEMA public TO shop_app_admin, shop_app_readwrite, shop_app_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO shop_app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO shop_app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON categories, suppliers, products, customers, employees, orders, order_items TO shop_app_readwrite;
GRANT SELECT, UPDATE ON audit_log TO shop_app_readwrite;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO shop_app_readwrite;

GRANT SELECT ON categories, suppliers, products, customers, employees, orders, order_items, audit_log TO shop_app_readonly;

COMMIT;

-- ------------------------------------------------------------
-- STEP 9: Seed a small amount of reference data
-- ------------------------------------------------------------
INSERT INTO categories (category_name, description) VALUES
    ('Electronics', 'Devices, gadgets and electronic accessories'),
    ('Groceries', 'Everyday food and household consumables'),
    ('Furniture', 'Home and office furniture items');

INSERT INTO suppliers (supplier_name, contact_email, contact_phone, street_address, city, country) VALUES
    ('Global Tech Supplies', 'contact@globaltech.example.com', '+1-555-0100', '123 Tech Park', 'Metropolis', 'USA'),
    ('Fresh Farms Co', 'sales@freshfarms.example.com', '+1-555-0200', '45 Harvest Road', 'Greenville', 'USA');

INSERT INTO employees (first_name, last_name, email_address, job_title, salary, department) VALUES
    ('Alice', 'Johnson', 'alice.johnson@shop.example.com', 'Store Manager', 65000.00, 'Management'),
    ('Bob', 'Smith', 'bob.smith@shop.example.com', 'Sales Associate', 38000.00, 'Sales');

COMMIT;