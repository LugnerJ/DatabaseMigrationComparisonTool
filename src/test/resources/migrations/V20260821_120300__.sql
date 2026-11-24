-- ============================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates a new database, multiple roles, multiple tables,
-- foreign key relationships and grants/revokes permissions.
-- Compatible with PostgreSQL 16
-- ============================================================

-- ------------------------------------------------------------
-- STEP 1: Create a fresh analytical database
-- ------------------------------------------------------------
DROP DATABASE IF EXISTS company_analytics;
CREATE DATABASE company_analytics;

-- ------------------------------------------------------------
-- STEP 2: Create application roles/users
-- ------------------------------------------------------------
DROP ROLE IF EXISTS app_admin;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

DROP ROLE IF EXISTS app_user;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- STEP 3: Create core organizational tables (transaction block 1)
-- ------------------------------------------------------------
BEGIN;

DROP TABLE IF EXISTS departments CASCADE;
CREATE TABLE departments (
    department_id       SERIAL PRIMARY KEY,
    department_name     VARCHAR(150) NOT NULL UNIQUE,
    department_budget   NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (department_budget >= 0),
    is_active           BOOLEAN NOT NULL DEFAULT TRUE,
    created_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS employees CASCADE;
CREATE TABLE employees (
    employee_id         SERIAL PRIMARY KEY,
    first_name          VARCHAR(100) NOT NULL,
    last_name           VARCHAR(100) NOT NULL,
    email                VARCHAR(255) NOT NULL UNIQUE,
    hire_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    salary               NUMERIC(12,2) NOT NULL CHECK (salary >= 0),
    department_id        INTEGER,
    manager_id           INTEGER,
    employment_status    VARCHAR(20) NOT NULL DEFAULT 'ACTIVE' CHECK (employment_status IN ('ACTIVE','ON_LEAVE','TERMINATED')),
    created_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

COMMIT;

-- ------------------------------------------------------------
-- STEP 4: Create sales domain tables (transaction block 2)
-- ------------------------------------------------------------
BEGIN;

DROP TABLE IF EXISTS products CASCADE;
CREATE TABLE products (
    product_id           SERIAL PRIMARY KEY,
    product_name          VARCHAR(200) NOT NULL,
    product_sku            VARCHAR(64) NOT NULL UNIQUE,
    unit_price              NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0),
    stock_quantity          INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    category                 VARCHAR(100),
    discontinued             BOOLEAN NOT NULL DEFAULT FALSE,
    created_at               TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS customers CASCADE;
CREATE TABLE customers (
    customer_id             SERIAL PRIMARY KEY,
    full_name                VARCHAR(200) NOT NULL,
    email                      VARCHAR(255) NOT NULL UNIQUE,
    phone_number               VARCHAR(30),
    address_line1               VARCHAR(255),
    address_line2               VARCHAR(255),
    city                          VARCHAR(100),
    country                       VARCHAR(100),
    customer_since                  DATE NOT NULL DEFAULT CURRENT_DATE,
    loyalty_points                   INTEGER NOT NULL DEFAULT 0 CHECK (loyalty_points >= 0)
);

DROP TABLE IF EXISTS orders CASCADE;
CREATE TABLE orders (
    order_id                 SERIAL PRIMARY KEY,
    customer_id                INTEGER NOT NULL,
    employee_id                 INTEGER,
    order_date                    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_status                   VARCHAR(20) NOT NULL DEFAULT 'PENDING' CHECK (order_status IN ('PENDING','SHIPPED','DELIVERED','CANCELLED')),
    total_amount                    NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (total_amount >= 0),
    shipping_address                  TEXT
);

DROP TABLE IF EXISTS order_items CASCADE;
CREATE TABLE order_items (
    order_item_id              SERIAL PRIMARY KEY,
    order_id                     INTEGER NOT NULL,
    product_id                     INTEGER NOT NULL,
    quantity                         INTEGER NOT NULL CHECK (quantity > 0),
    unit_price_at_order                NUMERIC(10,2) NOT NULL CHECK (unit_price_at_order >= 0),
    line_total                          NUMERIC(14,2) NOT NULL DEFAULT 0.00
);

DROP TABLE IF EXISTS audit_log CASCADE;
CREATE TABLE audit_log (
    audit_id                     SERIAL PRIMARY KEY,
    table_name                     VARCHAR(100) NOT NULL,
    operation_type                   VARCHAR(20) NOT NULL CHECK (operation_type IN ('INSERT','UPDATE','DELETE')),
    changed_by                        VARCHAR(150),
    changed_at                          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data                              TEXT,
    new_data                               TEXT
);

COMMIT;

-- ------------------------------------------------------------
-- STEP 5: Establish foreign key relationships (AUTOCOMMIT DDL)
-- ------------------------------------------------------------
ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES employees (employee_id);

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
-- STEP 6: Grant and revoke privileges (transaction block 3)
-- ------------------------------------------------------------
BEGIN;

GRANT USAGE ON SCHEMA public TO app_admin, app_user, app_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_user;

GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON products TO app_readonly;
GRANT SELECT ON customers TO app_readonly;
GRANT SELECT ON orders TO app_readonly;
GRANT SELECT ON order_items TO app_readonly;
GRANT SELECT ON audit_log TO app_readonly;

REVOKE ALL PRIVILEGES ON audit_log FROM app_user;
REVOKE INSERT, UPDATE, DELETE ON audit_log FROM app_readonly;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;

COMMIT;