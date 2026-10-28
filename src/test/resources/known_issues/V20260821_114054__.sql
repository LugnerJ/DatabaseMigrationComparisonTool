-- =========================================================
-- Migration: Corporate Analytics Platform Initial Schema
-- Target: PostgreSQL 16
-- =========================================================

-- ---------------------------------------------------------
-- Section 1: Application Roles / Users
-- ---------------------------------------------------------
DROP USER IF EXISTS app_readonly;
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;

DROP USER IF EXISTS app_writer;
CREATE USER app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;

DROP USER IF EXISTS app_admin;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN CREATEDB CREATEROLE;

-- ---------------------------------------------------------
-- Section 2: Schemas for logical separation of domains
-- (Database creation removed: CREATE/DROP DATABASE cannot
--  be executed inside a multi-statement pipeline/transaction,
--  so this migration operates within the current database.)
-- ---------------------------------------------------------
CREATE SCHEMA IF NOT EXISTS corporate_hr;
CREATE SCHEMA IF NOT EXISTS corporate_sales;

-- ---------------------------------------------------------
-- Section 3: Drop existing HR domain tables (children first)
-- ---------------------------------------------------------
DROP TABLE IF EXISTS corporate_hr.employee_projects;
DROP TABLE IF EXISTS corporate_hr.audit_logs;
DROP TABLE IF EXISTS corporate_hr.projects;
DROP TABLE IF EXISTS corporate_hr.employees;
DROP TABLE IF EXISTS corporate_hr.departments;

-- ---------------------------------------------------------
-- Section 4: Create HR domain tables
-- ---------------------------------------------------------
CREATE TABLE corporate_hr.departments (
    department_id          SERIAL PRIMARY KEY,
    department_name        VARCHAR(150) NOT NULL UNIQUE,
    department_description TEXT,
    department_budget      NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (department_budget >= 0),
    created_at              TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at              TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE corporate_hr.employees (
    employee_id     SERIAL PRIMARY KEY,
    first_name      VARCHAR(100) NOT NULL,
    last_name       VARCHAR(100) NOT NULL,
    email           VARCHAR(255) NOT NULL UNIQUE,
    hire_date       DATE NOT NULL DEFAULT CURRENT_DATE,
    salary          NUMERIC(12,2) NOT NULL CHECK (salary > 0),
    department_id   INTEGER REFERENCES corporate_hr.departments(department_id),
    manager_id      INTEGER REFERENCES corporate_hr.employees(employee_id),
    is_active       BOOLEAN NOT NULL DEFAULT TRUE,
    created_at      TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE corporate_hr.projects (
    project_id          SERIAL PRIMARY KEY,
    project_name         VARCHAR(200) NOT NULL,
    project_start_date   DATE NOT NULL,
    project_end_date     DATE,
    project_status       VARCHAR(50) NOT NULL DEFAULT 'PLANNED',
    department_id        INTEGER REFERENCES corporate_hr.departments(department_id),
    project_budget       NUMERIC(14,2) NOT NULL DEFAULT 0.00
);

CREATE TABLE corporate_hr.employee_projects (
    employee_project_id SERIAL PRIMARY KEY,
    employee_id          INTEGER NOT NULL REFERENCES corporate_hr.employees(employee_id),
    project_id           INTEGER NOT NULL REFERENCES corporate_hr.projects(project_id),
    role_on_project      VARCHAR(100),
    hours_allocated       NUMERIC(6,2) NOT NULL DEFAULT 0,
    assigned_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (employee_id, project_id)
);

CREATE TABLE corporate_hr.audit_logs (
    audit_id        BIGSERIAL PRIMARY KEY,
    table_name       VARCHAR(100) NOT NULL,
    operation_type   VARCHAR(20) NOT NULL,
    changed_by        VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at         TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data           TEXT,
    new_data           TEXT
);

-- ---------------------------------------------------------
-- Section 5: Drop existing Sales domain tables (children first)
-- ---------------------------------------------------------
DROP TABLE IF EXISTS corporate_sales.order_items;
DROP TABLE IF EXISTS corporate_sales.orders;
DROP TABLE IF EXISTS corporate_sales.products;
DROP TABLE IF EXISTS corporate_sales.customers;

-- ---------------------------------------------------------
-- Section 6: Create Sales domain tables
-- ---------------------------------------------------------
CREATE TABLE corporate_sales.customers (
    customer_id         SERIAL PRIMARY KEY,
    full_name            VARCHAR(200) NOT NULL,
    email_address        VARCHAR(255) NOT NULL UNIQUE,
    phone_number         VARCHAR(30),
    registration_date    DATE NOT NULL DEFAULT CURRENT_DATE,
    loyalty_points       INTEGER NOT NULL DEFAULT 0 CHECK (loyalty_points >= 0),
    is_vip               BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE corporate_sales.products (
    product_id           SERIAL PRIMARY KEY,
    product_name          VARCHAR(200) NOT NULL,
    product_description   TEXT,
    unit_price             NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0),
    stock_quantity          INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    category                VARCHAR(100),
    created_at              TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE corporate_sales.orders (
    order_id            SERIAL PRIMARY KEY,
    customer_id          INTEGER NOT NULL REFERENCES corporate_sales.customers(customer_id),
    order_date            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_status          VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    total_amount           NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    shipping_address       TEXT,
    billing_address        TEXT
);

CREATE TABLE corporate_sales.order_items (
    order_item_id          SERIAL PRIMARY KEY,
    order_id                 INTEGER NOT NULL REFERENCES corporate_sales.orders(order_id),
    product_id                INTEGER NOT NULL REFERENCES corporate_sales.products(product_id),
    quantity                    INTEGER NOT NULL CHECK (quantity > 0),
    unit_price_at_purchase       NUMERIC(10,2) NOT NULL,
    line_total                    NUMERIC(14,2) NOT NULL DEFAULT 0.00
);

-- ---------------------------------------------------------
-- Section 7: Indexes for frequent lookup patterns
-- ---------------------------------------------------------
DROP INDEX IF EXISTS corporate_hr.idx_employees_department_id;
CREATE INDEX idx_employees_department_id ON corporate_hr.employees(department_id);

DROP INDEX IF EXISTS corporate_hr.idx_employees_manager_id;
CREATE INDEX idx_employees_manager_id ON corporate_hr.employees(manager_id);

DROP INDEX IF EXISTS corporate_sales.idx_orders_customer_id;
CREATE INDEX idx_orders_customer_id ON corporate_sales.orders(customer_id);

DROP INDEX IF EXISTS corporate_sales.idx_order_items_order_id;
CREATE INDEX idx_order_items_order_id ON corporate_sales.order_items(order_id);

DROP INDEX IF EXISTS corporate_sales.idx_order_items_product_id;
CREATE INDEX idx_order_items_product_id ON corporate_sales.order_items(product_id);

-- ---------------------------------------------------------
-- Section 8: Ownership adjustments (autocommit ALTER TABLE)
-- ---------------------------------------------------------
ALTER TABLE corporate_hr.departments OWNER TO app_admin;
ALTER TABLE corporate_hr.employees OWNER TO app_admin;
ALTER TABLE corporate_hr.projects OWNER TO app_admin;
ALTER TABLE corporate_hr.employee_projects OWNER TO app_admin;
ALTER TABLE corporate_hr.audit_logs OWNER TO app_admin;
ALTER TABLE corporate_sales.customers OWNER TO app_admin;
ALTER TABLE corporate_sales.products OWNER TO app_admin;
ALTER TABLE corporate_sales.orders OWNER TO app_admin;
ALTER TABLE corporate_sales.order_items OWNER TO app_admin;

-- ---------------------------------------------------------
-- Section 9: Schema level privileges
-- ---------------------------------------------------------
GRANT USAGE ON SCHEMA corporate_hr TO app_readonly;
GRANT USAGE ON SCHEMA corporate_hr TO app_writer;
GRANT USAGE ON SCHEMA corporate_hr TO app_admin;

GRANT USAGE ON SCHEMA corporate_sales TO app_readonly;
GRANT USAGE ON SCHEMA corporate_sales TO app_writer;
GRANT USAGE ON SCHEMA corporate_sales TO app_admin;

-- ---------------------------------------------------------
-- Section 10: Table level privileges - Readonly role
-- ---------------------------------------------------------
GRANT SELECT ON ALL TABLES IN SCHEMA corporate_hr TO app_readonly;
GRANT SELECT ON ALL TABLES IN SCHEMA corporate_sales TO app_readonly;

-- ---------------------------------------------------------
-- Section 11: Table level privileges - Writer role
-- ---------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA corporate_hr TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA corporate_sales TO app_writer;

REVOKE ALL PRIVILEGES ON corporate_hr.audit_logs FROM app_writer;
GRANT SELECT, INSERT ON corporate_hr.audit_logs TO app_writer;

-- ---------------------------------------------------------
-- Section 12: Table level privileges - Admin role
-- ---------------------------------------------------------
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA corporate_hr TO app_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA corporate_sales TO app_admin;

-- ---------------------------------------------------------
-- Section 13: Sequence privileges for writer and admin roles
-- ---------------------------------------------------------
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corporate_hr TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corporate_hr TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corporate_sales TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corporate_sales TO app_admin;

-- ---------------------------------------------------------
-- Section 14: Revoke overly broad public privileges
-- ---------------------------------------------------------
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA corporate_hr FROM PUBLIC;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA corporate_sales FROM PUBLIC;