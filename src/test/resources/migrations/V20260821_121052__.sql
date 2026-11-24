-- ============================================================
-- MIGRATION: Corporate Analytics Platform - Full Bootstrap
-- ============================================================

-- ------------------------------------------------------------
-- STEP 1: Cleanup and creation of application roles/users
-- ------------------------------------------------------------
DROP ROLE IF EXISTS app_admin;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB CREATEROLE;

DROP ROLE IF EXISTS app_user;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_reporting;
CREATE ROLE app_reporting WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- STEP 2: Create logical schemas for the platform
-- (Database creation/switching removed because DROP DATABASE /
--  CREATE DATABASE cannot be executed within a pipelined batch
--  of statements; schemas and tables are created in the
--  currently connected database instead.)
-- ------------------------------------------------------------
DROP SCHEMA IF EXISTS hr CASCADE;
CREATE SCHEMA hr;

DROP SCHEMA IF EXISTS sales CASCADE;
CREATE SCHEMA sales;

DROP SCHEMA IF EXISTS audit CASCADE;
CREATE SCHEMA audit;

-- ------------------------------------------------------------
-- STEP 3: Core HR tables
-- ------------------------------------------------------------
DROP TABLE IF EXISTS hr.departments CASCADE;
CREATE TABLE hr.departments (
    department_id       SERIAL PRIMARY KEY,
    department_name      VARCHAR(150) NOT NULL,
    department_budget    NUMERIC(14,2) DEFAULT 0,
    department_location  VARCHAR(200),
    created_at           TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at           TIMESTAMP NOT NULL DEFAULT NOW()
);

DROP TABLE IF EXISTS hr.employees CASCADE;
CREATE TABLE hr.employees (
    employee_id         SERIAL PRIMARY KEY,
    first_name           VARCHAR(100) NOT NULL,
    last_name            VARCHAR(100) NOT NULL,
    email                 VARCHAR(255) NOT NULL UNIQUE,
    hire_date             DATE NOT NULL DEFAULT CURRENT_DATE,
    salary                NUMERIC(12,2) NOT NULL DEFAULT 0,
    department_id        INTEGER,
    manager_id            INTEGER,
    is_active             BOOLEAN NOT NULL DEFAULT TRUE,
    created_at            TIMESTAMP NOT NULL DEFAULT NOW()
);

DROP TABLE IF EXISTS hr.projects CASCADE;
CREATE TABLE hr.projects (
    project_id           SERIAL PRIMARY KEY,
    project_name          VARCHAR(200) NOT NULL,
    start_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date              DATE,
    project_budget        NUMERIC(14,2) DEFAULT 0,
    department_id         INTEGER
);

DROP TABLE IF EXISTS hr.employee_projects CASCADE;
CREATE TABLE hr.employee_projects (
    employee_id           INTEGER NOT NULL,
    project_id            INTEGER NOT NULL,
    assigned_role          VARCHAR(100),
    allocation_percentage  NUMERIC(5,2) DEFAULT 100.00,
    PRIMARY KEY (employee_id, project_id)
);

-- ------------------------------------------------------------
-- STEP 4: Core Sales tables
-- ------------------------------------------------------------
DROP TABLE IF EXISTS sales.customers CASCADE;
CREATE TABLE sales.customers (
    customer_id           SERIAL PRIMARY KEY,
    company_name           VARCHAR(200) NOT NULL,
    contact_name            VARCHAR(150),
    contact_email            VARCHAR(255) NOT NULL,
    phone_number             VARCHAR(50),
    registered_at            TIMESTAMP NOT NULL DEFAULT NOW()
);

DROP TABLE IF EXISTS sales.products CASCADE;
CREATE TABLE sales.products (
    product_id             SERIAL PRIMARY KEY,
    product_name             VARCHAR(200) NOT NULL,
    unit_price                NUMERIC(10,2) NOT NULL DEFAULT 0,
    stock_quantity             INTEGER NOT NULL DEFAULT 0,
    category                  VARCHAR(100)
);

DROP TABLE IF EXISTS sales.orders CASCADE;
CREATE TABLE sales.orders (
    order_id                SERIAL PRIMARY KEY,
    customer_id               INTEGER NOT NULL,
    order_date                 TIMESTAMP NOT NULL DEFAULT NOW(),
    order_status                VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    total_amount                NUMERIC(14,2) NOT NULL DEFAULT 0
);

DROP TABLE IF EXISTS sales.order_items CASCADE;
CREATE TABLE sales.order_items (
    order_item_id            SERIAL PRIMARY KEY,
    order_id                   INTEGER NOT NULL,
    product_id                  INTEGER NOT NULL,
    quantity                     INTEGER NOT NULL DEFAULT 1,
    unit_price                    NUMERIC(10,2) NOT NULL DEFAULT 0
);

-- ------------------------------------------------------------
-- STEP 5: Audit table
-- ------------------------------------------------------------
DROP TABLE IF EXISTS audit.change_log CASCADE;
CREATE TABLE audit.change_log (
    change_id                 SERIAL PRIMARY KEY,
    table_name                  VARCHAR(150) NOT NULL,
    operation_type                VARCHAR(20) NOT NULL,
    changed_by                     VARCHAR(150) NOT NULL DEFAULT CURRENT_USER,
    changed_at                       TIMESTAMP NOT NULL DEFAULT NOW(),
    old_data_text                     TEXT,
    new_data_text                      TEXT
);

-- ------------------------------------------------------------
-- STEP 6: Foreign key relationships (added via ALTER TABLE)
-- ------------------------------------------------------------
ALTER TABLE hr.employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES hr.departments (department_id);

ALTER TABLE hr.employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES hr.employees (employee_id);

ALTER TABLE hr.projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES hr.departments (department_id);

ALTER TABLE hr.employee_projects
    ADD CONSTRAINT fk_empproj_employee
    FOREIGN KEY (employee_id) REFERENCES hr.employees (employee_id);

ALTER TABLE hr.employee_projects
    ADD CONSTRAINT fk_empproj_project
    FOREIGN KEY (project_id) REFERENCES hr.projects (project_id);

ALTER TABLE sales.orders
    ADD CONSTRAINT fk_orders_customer
    FOREIGN KEY (customer_id) REFERENCES sales.customers (customer_id);

ALTER TABLE sales.order_items
    ADD CONSTRAINT fk_orderitems_order
    FOREIGN KEY (order_id) REFERENCES sales.orders (order_id);

ALTER TABLE sales.order_items
    ADD CONSTRAINT fk_orderitems_product
    FOREIGN KEY (product_id) REFERENCES sales.products (product_id);

-- ------------------------------------------------------------
-- STEP 7: Permission management
-- ------------------------------------------------------------
GRANT USAGE ON SCHEMA hr TO app_admin, app_user, app_readonly, app_reporting;
GRANT USAGE ON SCHEMA sales TO app_admin, app_user, app_readonly, app_reporting;
GRANT USAGE ON SCHEMA audit TO app_admin, app_user, app_readonly, app_reporting;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA hr TO app_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA sales TO app_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA audit TO app_admin;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA hr TO app_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA sales TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA audit TO app_user;

GRANT SELECT ON ALL TABLES IN SCHEMA hr TO app_readonly;
GRANT SELECT ON ALL TABLES IN SCHEMA sales TO app_readonly;
GRANT SELECT ON ALL TABLES IN SCHEMA audit TO app_readonly;

GRANT SELECT ON sales.orders, sales.order_items, sales.customers, sales.products TO app_reporting;

REVOKE ALL PRIVILEGES ON audit.change_log FROM app_reporting;
REVOKE INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA hr FROM app_readonly;
REVOKE INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA sales FROM app_readonly;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr TO app_user, app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA sales TO app_user, app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA audit TO app_admin;

ALTER TABLE hr.employees OWNER TO app_admin;
ALTER TABLE hr.departments OWNER TO app_admin;
ALTER TABLE hr.projects OWNER TO app_admin;
ALTER TABLE hr.employee_projects OWNER TO app_admin;
ALTER TABLE sales.customers OWNER TO app_admin;
ALTER TABLE sales.products OWNER TO app_admin;
ALTER TABLE sales.orders OWNER TO app_admin;
ALTER TABLE sales.order_items OWNER TO app_admin;
ALTER TABLE audit.change_log OWNER TO app_admin;

-- ------------------------------------------------------------
-- STEP 8: Seed some baseline reference data
-- ------------------------------------------------------------
INSERT INTO hr.departments (department_name, department_budget, department_location)
VALUES
    ('Engineering', 500000.00, 'Building A'),
    ('Human Resources', 120000.00, 'Building B'),
    ('Sales', 250000.00, 'Building C'),
    ('Finance', 180000.00, 'Building D');

INSERT INTO sales.products (product_name, unit_price, stock_quantity, category)
VALUES
    ('Enterprise License', 2500.00, 100, 'Software'),
    ('Support Package', 750.00, 200, 'Service'),
    ('Cloud Storage 1TB', 99.99, 500, 'Infrastructure');