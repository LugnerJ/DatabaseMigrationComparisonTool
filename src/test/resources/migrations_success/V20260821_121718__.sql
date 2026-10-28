-- =========================================================
-- COMPLEX MULTI-SCHEMA MIGRATION SCRIPT
-- PostgreSQL 16 Compatible
-- =========================================================

-- ---------------------------------------------------------
-- 0. DATABASE MANAGEMENT (MUST RUN STANDALONE, FIRST, OUTSIDE
--    ANY TRANSACTION OR PIPELINE BATCH TO AVOID:
--    "DROP DATABASE cannot be executed within a pipeline")
-- ---------------------------------------------------------
DROP DATABASE IF EXISTS analytics_reporting_db;

CREATE DATABASE analytics_reporting_db;

-- ---------------------------------------------------------
-- 1. CLEAN UP EXISTING ROLES (IDEMPOTENT)
-- ---------------------------------------------------------
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_readonly;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;
CREATE ROLE app_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ---------------------------------------------------------
-- 2. TRANSFER OWNERSHIP OF THE NEW ANALYTICS DATABASE
--    (Done as a separate, simple statement so it is not
--     combined with the CREATE DATABASE statement itself)
-- ---------------------------------------------------------
GRANT ALL PRIVILEGES ON DATABASE analytics_reporting_db TO app_admin;

-- ---------------------------------------------------------
-- 3. CLEAN UP EXISTING TABLES IN CURRENT DATABASE (IDEMPOTENT)
--    Dropped in dependency-safe order
-- ---------------------------------------------------------
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_log;

-- ---------------------------------------------------------
-- 4. CORE HR SCHEMA TABLES
-- ---------------------------------------------------------
BEGIN;

CREATE TABLE departments (
    department_id       SERIAL PRIMARY KEY,
    department_name      VARCHAR(100) NOT NULL,
    location             VARCHAR(150),
    annual_budget        NUMERIC(16,2) DEFAULT 0.00,
    created_at           TIMESTAMP DEFAULT now()
);

CREATE TABLE employees (
    employee_id          SERIAL PRIMARY KEY,
    first_name           VARCHAR(50) NOT NULL,
    last_name            VARCHAR(50) NOT NULL,
    email                VARCHAR(150) UNIQUE NOT NULL,
    hire_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    salary               NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    department_id        INTEGER REFERENCES departments(department_id),
    manager_id           INTEGER,
    is_active            BOOLEAN DEFAULT TRUE,
    performance_rating   SMALLINT DEFAULT 3
);

CREATE TABLE projects (
    project_id           SERIAL PRIMARY KEY,
    project_name         VARCHAR(150) NOT NULL,
    start_date           DATE,
    end_date             DATE,
    budget               NUMERIC(14,2) DEFAULT 0.00,
    department_id        INTEGER REFERENCES departments(department_id),
    status               VARCHAR(30) DEFAULT 'PLANNED'
);

CREATE TABLE employee_projects (
    employee_id          INTEGER NOT NULL REFERENCES employees(employee_id),
    project_id           INTEGER NOT NULL REFERENCES projects(project_id),
    role_on_project      VARCHAR(100),
    assigned_at          TIMESTAMP DEFAULT now(),
    hours_allocated      INTEGER DEFAULT 0,
    PRIMARY KEY (employee_id, project_id)
);

COMMIT;

-- ---------------------------------------------------------
-- 5. RETAIL / SALES SCHEMA TABLES
-- ---------------------------------------------------------
BEGIN;

CREATE TABLE categories (
    category_id          SERIAL PRIMARY KEY,
    category_name        VARCHAR(100) NOT NULL UNIQUE,
    description          TEXT
);

CREATE TABLE products (
    product_id           SERIAL PRIMARY KEY,
    product_name         VARCHAR(150) NOT NULL,
    category_id          INTEGER REFERENCES categories(category_id),
    unit_price           NUMERIC(10,2) NOT NULL DEFAULT 0.00,
    stock_quantity       INTEGER NOT NULL DEFAULT 0,
    is_discontinued      BOOLEAN DEFAULT FALSE,
    added_at             TIMESTAMP DEFAULT now()
);

CREATE TABLE customers (
    customer_id          SERIAL PRIMARY KEY,
    full_name            VARCHAR(200) NOT NULL,
    email                VARCHAR(150) UNIQUE NOT NULL,
    phone                VARCHAR(30),
    address              TEXT,
    registered_at        TIMESTAMP DEFAULT now(),
    loyalty_points       INTEGER DEFAULT 0
);

CREATE TABLE orders (
    order_id             SERIAL PRIMARY KEY,
    customer_id          INTEGER REFERENCES customers(customer_id),
    order_date           TIMESTAMP DEFAULT now(),
    status               VARCHAR(30) DEFAULT 'PENDING',
    total_amount         NUMERIC(14,2) DEFAULT 0.00,
    shipped_at           TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id        SERIAL PRIMARY KEY,
    order_id             INTEGER NOT NULL REFERENCES orders(order_id),
    product_id           INTEGER NOT NULL REFERENCES products(product_id),
    quantity             INTEGER NOT NULL DEFAULT 1,
    unit_price           NUMERIC(10,2) NOT NULL DEFAULT 0.00,
    line_total           NUMERIC(14,2) DEFAULT 0.00
);

COMMIT;

-- ---------------------------------------------------------
-- 6. AUDIT LOG TABLE
-- ---------------------------------------------------------
BEGIN;

CREATE TABLE audit_log (
    log_id               BIGSERIAL PRIMARY KEY,
    table_name           VARCHAR(100) NOT NULL,
    operation            VARCHAR(20) NOT NULL,
    changed_by           VARCHAR(100) DEFAULT current_user,
    changed_at           TIMESTAMP DEFAULT now(),
    old_data             TEXT,
    new_data             TEXT
);

COMMIT;

-- ---------------------------------------------------------
-- 7. ALTER TABLE STATEMENTS (AUTOCOMMIT, EXECUTED SEPARATELY)
-- ---------------------------------------------------------
ALTER TABLE employees ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id);

ALTER TABLE order_items ADD CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES orders(order_id);

ALTER TABLE products ADD COLUMN last_restocked_at TIMESTAMP;

ALTER TABLE customers ADD COLUMN preferred_language VARCHAR(20) DEFAULT 'en';

ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;

-- ---------------------------------------------------------
-- 8. PERMISSION MANAGEMENT
-- ---------------------------------------------------------
BEGIN;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM app_readonly;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM app_writer;

GRANT CONNECT ON DATABASE postgres TO app_admin, app_writer, app_readonly;

GRANT USAGE ON SCHEMA public TO app_admin, app_writer, app_readonly;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_writer;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_writer;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

COMMIT;

-- ---------------------------------------------------------
-- 9. SAMPLE SEED DATA
-- ---------------------------------------------------------
BEGIN;

INSERT INTO departments (department_name, location, annual_budget)
VALUES
    ('Engineering', 'Berlin', 500000.00),
    ('Sales', 'Munich', 300000.00),
    ('Human Resources', 'Hamburg', 150000.00);

INSERT INTO employees (first_name, last_name, email, salary, department_id)
VALUES
    ('Anna', 'Schmidt', 'anna.schmidt@example.com', 65000.00, 1),
    ('Max', 'Mueller', 'max.mueller@example.com', 58000.00, 2),
    ('Lisa', 'Weber', 'lisa.weber@example.com', 72000.00, 1);

INSERT INTO categories (category_name, description)
VALUES
    ('Electronics', 'Devices and gadgets'),
    ('Furniture', 'Home and office furniture');

INSERT INTO products (product_name, category_id, unit_price, stock_quantity)
VALUES
    ('Laptop', 1, 999.99, 50),
    ('Office Chair', 2, 149.50, 120);

INSERT INTO customers (full_name, email, phone)
VALUES
    ('John Doe', 'john.doe@example.com', '+49123456789'),
    ('Jane Roe', 'jane.roe@example.com', '+49987654321');

COMMIT;