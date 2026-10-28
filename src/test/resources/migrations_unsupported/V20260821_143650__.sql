-- ============================================================
-- COMPLEX POSTGRESQL 16 MIGRATION SCRIPT
-- Creates a new database, schema, roles, tables and permissions
-- ============================================================

-- ------------------------------------------------------------
-- STEP 0: Create a dedicated database for this migration
-- (Run only if it does not already exist)
-- ------------------------------------------------------------
DROP DATABASE IF EXISTS company_operations_db;
CREATE DATABASE company_operations_db;

-- ------------------------------------------------------------
-- STEP 1: Drop and recreate roles/users used by the application
-- ------------------------------------------------------------
DROP ROLE IF EXISTS app_admin_role;
CREATE ROLE app_admin_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER CREATEDB CREATEROLE;

DROP ROLE IF EXISTS app_writer_role;
CREATE ROLE app_writer_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

DROP ROLE IF EXISTS app_readonly_role;
CREATE ROLE app_readonly_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

DROP ROLE IF EXISTS app_reporting_user;
CREATE ROLE app_reporting_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CONNECTION LIMIT 10;

-- ------------------------------------------------------------
-- STEP 2: Drop existing tables in dependency-safe order
-- (children first, then parents) to allow re-running this script
-- ------------------------------------------------------------
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

-- ------------------------------------------------------------
-- STEP 3: Create base/lookup tables
-- ------------------------------------------------------------
CREATE TABLE departments (
    department_id       SERIAL PRIMARY KEY,
    department_name      VARCHAR(120) NOT NULL,
    department_budget    NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (department_budget >= 0),
    department_location  VARCHAR(200),
    created_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id          SERIAL PRIMARY KEY,
    category_name         VARCHAR(150) NOT NULL UNIQUE,
    category_description  TEXT,
    is_active             BOOLEAN NOT NULL DEFAULT TRUE,
    created_at             TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id          SERIAL PRIMARY KEY,
    first_name            VARCHAR(80) NOT NULL,
    last_name             VARCHAR(80) NOT NULL,
    email                  VARCHAR(255) NOT NULL UNIQUE,
    phone_number           VARCHAR(30),
    registration_date      DATE NOT NULL DEFAULT CURRENT_DATE,
    loyalty_points         INTEGER NOT NULL DEFAULT 0 CHECK (loyalty_points >= 0),
    is_vip_customer        BOOLEAN NOT NULL DEFAULT FALSE,
    created_at             TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 4: Create dependent tables referencing base tables
-- ------------------------------------------------------------
CREATE TABLE employees (
    employee_id           SERIAL PRIMARY KEY,
    department_id          INTEGER NOT NULL REFERENCES departments (department_id),
    first_name              VARCHAR(80) NOT NULL,
    last_name               VARCHAR(80) NOT NULL,
    email                    VARCHAR(255) NOT NULL UNIQUE,
    hire_date                DATE NOT NULL DEFAULT CURRENT_DATE,
    salary                   NUMERIC(12,2) NOT NULL CHECK (salary >= 0),
    manager_id               INTEGER REFERENCES employees (employee_id),
    is_active                BOOLEAN NOT NULL DEFAULT TRUE,
    created_at               TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id            SERIAL PRIMARY KEY,
    category_id             INTEGER NOT NULL REFERENCES categories (category_id),
    product_name            VARCHAR(200) NOT NULL,
    product_sku              VARCHAR(64) NOT NULL UNIQUE,
    unit_price               NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0),
    stock_quantity            INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    is_discontinued           BOOLEAN NOT NULL DEFAULT FALSE,
    created_at                TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id               SERIAL PRIMARY KEY,
    customer_id              INTEGER NOT NULL REFERENCES customers (customer_id),
    employee_id              INTEGER REFERENCES employees (employee_id),
    order_date                TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_status               VARCHAR(30) NOT NULL DEFAULT 'PENDING' CHECK (order_status IN ('PENDING','PROCESSING','SHIPPED','DELIVERED','CANCELLED')),
    total_amount                NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (total_amount >= 0),
    shipping_address              TEXT,
    created_at                    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id            SERIAL PRIMARY KEY,
    order_id                    INTEGER NOT NULL REFERENCES orders (order_id),
    product_id                  INTEGER NOT NULL REFERENCES products (product_id),
    quantity                     INTEGER NOT NULL CHECK (quantity > 0),
    unit_price_at_purchase        NUMERIC(10,2) NOT NULL CHECK (unit_price_at_purchase >= 0),
    line_total                     NUMERIC(14,2) NOT NULL CHECK (line_total >= 0)
);

CREATE TABLE payments (
    payment_id                SERIAL PRIMARY KEY,
    order_id                     INTEGER NOT NULL REFERENCES orders (order_id),
    payment_method                 VARCHAR(40) NOT NULL CHECK (payment_method IN ('CREDIT_CARD','DEBIT_CARD','PAYPAL','BANK_TRANSFER','CASH')),
    payment_amount                  NUMERIC(14,2) NOT NULL CHECK (payment_amount >= 0),
    payment_status                    VARCHAR(30) NOT NULL DEFAULT 'PENDING' CHECK (payment_status IN ('PENDING','COMPLETED','FAILED','REFUNDED')),
    paid_at                            TIMESTAMP,
    created_at                          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 5: Additional foreign key constraint added via ALTER TABLE
-- (executed as an autocommit style DDL statement, not against a view)
-- ------------------------------------------------------------
ALTER TABLE order_items
    ADD CONSTRAINT fk_order_items_order_product_unique UNIQUE (order_id, product_id);

ALTER TABLE payments
    ADD CONSTRAINT fk_payments_unique_per_order UNIQUE (order_id, payment_method);

-- ------------------------------------------------------------
-- STEP 6: Grant schema-level and table-level privileges
-- ------------------------------------------------------------
GRANT CONNECT ON DATABASE company_operations_db TO app_admin_role, app_writer_role, app_readonly_role, app_reporting_user;

GRANT USAGE ON SCHEMA public TO app_admin_role, app_writer_role, app_readonly_role, app_reporting_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin_role;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin_role;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments, categories, customers, employees, products, orders, order_items, payments TO app_writer_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer_role;

GRANT SELECT ON departments, categories, customers, employees, products, orders, order_items, payments TO app_readonly_role;

GRANT SELECT ON orders, order_items, payments, customers, products TO app_reporting_user;

REVOKE INSERT, UPDATE, DELETE ON departments, categories, customers, employees, products, orders, order_items, payments FROM app_readonly_role;
REVOKE ALL PRIVILEGES ON payments FROM app_reporting_user;
GRANT SELECT (payment_id, order_id, payment_status, payment_amount) ON payments TO app_reporting_user;

-- ------------------------------------------------------------
-- STEP 7: Row-level default ownership adjustments
-- ------------------------------------------------------------
ALTER TABLE departments OWNER TO app_admin_role;
ALTER TABLE categories OWNER TO app_admin_role;
ALTER TABLE customers OWNER TO app_admin_role;
ALTER TABLE employees OWNER TO app_admin_role;
ALTER TABLE products OWNER TO app_admin_role;
ALTER TABLE orders OWNER TO app_admin_role;
ALTER TABLE order_items OWNER TO app_admin_role;
ALTER TABLE payments OWNER TO app_admin_role;