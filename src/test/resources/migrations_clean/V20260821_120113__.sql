-- =========================================================================
-- COMPLEX MULTI-STEP MIGRATION SCRIPT
-- Target: PostgreSQL 16
-- Creates a dedicated analytics database, roles/users, schema, tables,
-- indexes, foreign keys and grants fine-grained permissions.
-- =========================================================================

-- -------------------------------------------------------------------------
-- STEP 0: Create a dedicated database for corporate analytics workloads.
-- CREATE DATABASE / DROP DATABASE cannot run inside a transaction block,
-- so these statements are executed as standalone auto-commit statements.
-- -------------------------------------------------------------------------
DROP DATABASE IF EXISTS corporate_analytics;
CREATE DATABASE corporate_analytics;

-- -------------------------------------------------------------------------
-- STEP 1: Roles / Users management (dropped first if they already exist)
-- -------------------------------------------------------------------------
BEGIN;

DROP ROLE IF EXISTS app_admin;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

DROP ROLE IF EXISTS app_writer;
CREATE ROLE app_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS data_analyst;
CREATE ROLE data_analyst WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

COMMIT;

-- -------------------------------------------------------------------------
-- STEP 2: Schema creation
-- -------------------------------------------------------------------------
BEGIN;

CREATE SCHEMA IF NOT EXISTS corporate;

COMMIT;

-- -------------------------------------------------------------------------
-- STEP 3: Drop existing tables (children first, respecting dependencies,
-- without CASCADE as required)
-- -------------------------------------------------------------------------
BEGIN;

DROP TABLE IF EXISTS corporate.audit_log;
DROP TABLE IF EXISTS corporate.payments;
DROP TABLE IF EXISTS corporate.order_items;
DROP TABLE IF EXISTS corporate.orders;
DROP TABLE IF EXISTS corporate.inventory;
DROP TABLE IF EXISTS corporate.customers;
DROP TABLE IF EXISTS corporate.products;
DROP TABLE IF EXISTS corporate.suppliers;
DROP TABLE IF EXISTS corporate.employees;
DROP TABLE IF EXISTS corporate.departments;

COMMIT;

-- -------------------------------------------------------------------------
-- STEP 4: Create tables (parents first, then children with foreign keys)
-- -------------------------------------------------------------------------
BEGIN;

CREATE TABLE corporate.departments (
    department_id       SERIAL PRIMARY KEY,
    department_name     VARCHAR(150) NOT NULL UNIQUE,
    budget               NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    location             VARCHAR(200),
    created_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE corporate.employees (
    employee_id          SERIAL PRIMARY KEY,
    first_name           VARCHAR(100) NOT NULL,
    last_name            VARCHAR(100) NOT NULL,
    email                VARCHAR(255) NOT NULL UNIQUE,
    hire_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    salary               NUMERIC(12,2) NOT NULL CHECK (salary >= 0),
    department_id        INTEGER REFERENCES corporate.departments (department_id),
    is_active            BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE corporate.suppliers (
    supplier_id          SERIAL PRIMARY KEY,
    supplier_name        VARCHAR(200) NOT NULL,
    contact_email        VARCHAR(255),
    phone_number         VARCHAR(50),
    country              VARCHAR(100),
    rating               SMALLINT CHECK (rating BETWEEN 1 AND 5)
);

CREATE TABLE corporate.products (
    product_id           SERIAL PRIMARY KEY,
    sku                  VARCHAR(64) NOT NULL UNIQUE,
    product_name         VARCHAR(255) NOT NULL,
    description          TEXT,
    unit_price           NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0),
    supplier_id          INTEGER REFERENCES corporate.suppliers (supplier_id),
    created_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE corporate.inventory (
    inventory_id         SERIAL PRIMARY KEY,
    product_id           INTEGER NOT NULL REFERENCES corporate.products (product_id),
    quantity_on_hand     INTEGER NOT NULL DEFAULT 0 CHECK (quantity_on_hand >= 0),
    warehouse_location   VARCHAR(150),
    last_updated         TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE corporate.customers (
    customer_id          SERIAL PRIMARY KEY,
    first_name           VARCHAR(100) NOT NULL,
    last_name            VARCHAR(100) NOT NULL,
    email                VARCHAR(255) NOT NULL UNIQUE,
    phone_number         VARCHAR(50),
    address              TEXT,
    created_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE corporate.orders (
    order_id             SERIAL PRIMARY KEY,
    customer_id          INTEGER NOT NULL REFERENCES corporate.customers (customer_id),
    employee_id          INTEGER REFERENCES corporate.employees (employee_id),
    order_date           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    status               VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    total_amount         NUMERIC(14,2) NOT NULL DEFAULT 0.00
);

CREATE TABLE corporate.order_items (
    order_item_id        SERIAL PRIMARY KEY,
    order_id             INTEGER NOT NULL REFERENCES corporate.orders (order_id),
    product_id           INTEGER NOT NULL REFERENCES corporate.products (product_id),
    quantity             INTEGER NOT NULL CHECK (quantity > 0),
    unit_price           NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0)
);

CREATE TABLE corporate.payments (
    payment_id           SERIAL PRIMARY KEY,
    order_id             INTEGER NOT NULL REFERENCES corporate.orders (order_id),
    payment_date         TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    amount               NUMERIC(14,2) NOT NULL CHECK (amount >= 0),
    payment_method       VARCHAR(50) NOT NULL DEFAULT 'CREDIT_CARD'
);

CREATE TABLE corporate.audit_log (
    audit_id             SERIAL PRIMARY KEY,
    table_name           VARCHAR(100) NOT NULL,
    action               VARCHAR(20) NOT NULL,
    changed_by           VARCHAR(150),
    changed_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    old_data             JSONB,
    new_data             JSONB
);

COMMIT;

-- -------------------------------------------------------------------------
-- STEP 5: Helpful indexes for query performance
-- -------------------------------------------------------------------------
BEGIN;

CREATE INDEX idx_employees_department_id ON corporate.employees (department_id);
CREATE INDEX idx_products_supplier_id ON corporate.products (supplier_id);
CREATE INDEX idx_inventory_product_id ON corporate.inventory (product_id);
CREATE INDEX idx_orders_customer_id ON corporate.orders (customer_id);
CREATE INDEX idx_orders_employee_id ON corporate.orders (employee_id);
CREATE INDEX idx_order_items_order_id ON corporate.order_items (order_id);
CREATE INDEX idx_order_items_product_id ON corporate.order_items (product_id);
CREATE INDEX idx_payments_order_id ON corporate.payments (order_id);
CREATE INDEX idx_audit_log_table_name ON corporate.audit_log (table_name);

COMMIT;

-- -------------------------------------------------------------------------
-- STEP 6: Ownership adjustments (ALTER TABLE run as standalone auto-commit
-- statements, not wrapped in explicit transactions, per requirement)
-- -------------------------------------------------------------------------
ALTER TABLE corporate.departments OWNER TO app_admin;
ALTER TABLE corporate.employees OWNER TO app_admin;
ALTER TABLE corporate.suppliers OWNER TO app_admin;
ALTER TABLE corporate.products OWNER TO app_admin;
ALTER TABLE corporate.inventory OWNER TO app_admin;
ALTER TABLE corporate.customers OWNER TO app_admin;
ALTER TABLE corporate.orders OWNER TO app_admin;
ALTER TABLE corporate.order_items OWNER TO app_admin;
ALTER TABLE corporate.payments OWNER TO app_admin;
ALTER TABLE corporate.audit_log OWNER TO app_admin;

-- -------------------------------------------------------------------------
-- STEP 7: Permission grants for each role
-- -------------------------------------------------------------------------
BEGIN;

GRANT USAGE ON SCHEMA corporate TO app_admin, app_writer, app_readonly, data_analyst;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA corporate TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA corporate TO app_admin;

GRANT SELECT, INSERT, UPDATE ON corporate.customers TO app_writer;
GRANT SELECT, INSERT, UPDATE ON corporate.orders TO app_writer;
GRANT SELECT, INSERT, UPDATE ON corporate.order_items TO app_writer;
GRANT SELECT, INSERT, UPDATE ON corporate.payments TO app_writer;
GRANT SELECT, INSERT, UPDATE ON corporate.inventory TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corporate TO app_writer;

GRANT SELECT ON corporate.customers TO app_readonly;
GRANT SELECT ON corporate.orders TO app_readonly;
GRANT SELECT ON corporate.order_items TO app_readonly;
GRANT SELECT ON corporate.payments TO app_readonly;
GRANT SELECT ON corporate.products TO app_readonly;
GRANT SELECT ON corporate.inventory TO app_readonly;
GRANT SELECT ON corporate.employees TO app_readonly;
GRANT SELECT ON corporate.departments TO app_readonly;
GRANT SELECT ON corporate.suppliers TO app_readonly;

GRANT SELECT ON corporate.orders TO data_analyst;
GRANT SELECT ON corporate.order_items TO data_analyst;
GRANT SELECT ON corporate.payments TO data_analyst;
GRANT SELECT ON corporate.products TO data_analyst;
GRANT SELECT ON corporate.customers TO data_analyst;
GRANT SELECT ON corporate.inventory TO data_analyst;

REVOKE ALL PRIVILEGES ON corporate.audit_log FROM app_writer;
REVOKE ALL PRIVILEGES ON corporate.audit_log FROM app_readonly;
REVOKE ALL PRIVILEGES ON corporate.audit_log FROM data_analyst;

GRANT SELECT ON corporate.audit_log TO app_admin;

COMMIT;