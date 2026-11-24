-- ============================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates roles, users, multiple related tables and permissions
-- Designed to be re-runnable (idempotent) on PostgreSQL 16
-- ============================================================

-- ------------------------------------------------------------
-- STEP 1: Clean up existing tables (children first, then parents)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- ------------------------------------------------------------
-- STEP 2: Clean up existing roles / users
-- ------------------------------------------------------------
DROP ROLE IF EXISTS app_readonly_user;
DROP ROLE IF EXISTS app_readwrite_user;
DROP ROLE IF EXISTS reporting_service_user;
DROP ROLE IF EXISTS migration_admin_user;
DROP ROLE IF EXISTS readonly_role;
DROP ROLE IF EXISTS readwrite_role;
DROP ROLE IF EXISTS reporting_role;

-- ------------------------------------------------------------
-- STEP 3: Create group roles (no login) used for permission grouping
-- ------------------------------------------------------------
CREATE ROLE readonly_role NOLOGIN;
CREATE ROLE readwrite_role NOLOGIN;
CREATE ROLE reporting_role NOLOGIN;

-- ------------------------------------------------------------
-- STEP 4: Create login users with secure password
-- ------------------------------------------------------------
CREATE ROLE migration_admin_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER;
CREATE ROLE app_readonly_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readwrite_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE reporting_service_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- STEP 5: Assign group roles to individual login users
-- ------------------------------------------------------------
GRANT readonly_role TO app_readonly_user;
GRANT readwrite_role TO app_readwrite_user;
GRANT reporting_role TO reporting_service_user;

-- ------------------------------------------------------------
-- STEP 6: Create core organizational tables
-- ------------------------------------------------------------
CREATE TABLE departments (
    department_id       SERIAL PRIMARY KEY,
    department_name      VARCHAR(150) NOT NULL,
    location             VARCHAR(200),
    created_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id          SERIAL PRIMARY KEY,
    first_name           VARCHAR(100) NOT NULL,
    last_name            VARCHAR(100) NOT NULL,
    email                VARCHAR(200) NOT NULL UNIQUE,
    hire_date            DATE NOT NULL,
    salary               NUMERIC(12,2) NOT NULL,
    department_id        INTEGER REFERENCES departments (department_id),
    manager_id           INTEGER REFERENCES employees (employee_id)
);

-- ------------------------------------------------------------
-- STEP 7: Create catalog tables
-- ------------------------------------------------------------
CREATE TABLE categories (
    category_id          SERIAL PRIMARY KEY,
    category_name         VARCHAR(150) NOT NULL,
    description          TEXT
);

CREATE TABLE products (
    product_id           SERIAL PRIMARY KEY,
    product_name          VARCHAR(200) NOT NULL,
    category_id          INTEGER REFERENCES categories (category_id),
    price                NUMERIC(10,2) NOT NULL,
    stock_quantity       INTEGER NOT NULL DEFAULT 0
);

-- ------------------------------------------------------------
-- STEP 8: Create customer and order tables
-- ------------------------------------------------------------
CREATE TABLE customers (
    customer_id          SERIAL PRIMARY KEY,
    customer_name         VARCHAR(200) NOT NULL,
    email                VARCHAR(200) NOT NULL UNIQUE,
    phone                VARCHAR(50),
    address              TEXT,
    created_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id             SERIAL PRIMARY KEY,
    customer_id          INTEGER NOT NULL REFERENCES customers (customer_id),
    order_date           DATE NOT NULL DEFAULT CURRENT_DATE,
    status               VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    total_amount         NUMERIC(14,2) NOT NULL DEFAULT 0
);

CREATE TABLE order_items (
    order_item_id        SERIAL PRIMARY KEY,
    order_id             INTEGER NOT NULL REFERENCES orders (order_id),
    product_id           INTEGER NOT NULL REFERENCES products (product_id),
    quantity             INTEGER NOT NULL DEFAULT 1,
    unit_price           NUMERIC(10,2) NOT NULL
);

-- ------------------------------------------------------------
-- STEP 9: Create project management tables
-- ------------------------------------------------------------
CREATE TABLE projects (
    project_id           SERIAL PRIMARY KEY,
    project_name          VARCHAR(200) NOT NULL,
    department_id        INTEGER REFERENCES departments (department_id),
    start_date           DATE NOT NULL,
    end_date             DATE,
    budget               NUMERIC(14,2)
);

CREATE TABLE employee_projects (
    employee_id          INTEGER NOT NULL REFERENCES employees (employee_id),
    project_id           INTEGER NOT NULL REFERENCES projects (project_id),
    role                 VARCHAR(100),
    assigned_date        DATE NOT NULL DEFAULT CURRENT_DATE,
    PRIMARY KEY (employee_id, project_id)
);

-- ------------------------------------------------------------
-- STEP 10: Create auditing table
-- ------------------------------------------------------------
CREATE TABLE audit_log (
    log_id               SERIAL PRIMARY KEY,
    table_name           VARCHAR(100) NOT NULL,
    operation            VARCHAR(20) NOT NULL,
    changed_by           VARCHAR(100),
    changed_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data             TEXT,
    new_data             TEXT
);

-- ------------------------------------------------------------
-- STEP 11: Grant schema level usage to all roles
-- ------------------------------------------------------------
GRANT USAGE ON SCHEMA public TO readonly_role;
GRANT USAGE ON SCHEMA public TO readwrite_role;
GRANT USAGE ON SCHEMA public TO reporting_role;

-- ------------------------------------------------------------
-- STEP 12: Grant read-only permissions on all tables
-- ------------------------------------------------------------
GRANT SELECT ON departments TO readonly_role;
GRANT SELECT ON employees TO readonly_role;
GRANT SELECT ON categories TO readonly_role;
GRANT SELECT ON products TO readonly_role;
GRANT SELECT ON customers TO readonly_role;
GRANT SELECT ON orders TO readonly_role;
GRANT SELECT ON order_items TO readonly_role;
GRANT SELECT ON projects TO readonly_role;
GRANT SELECT ON employee_projects TO readonly_role;
GRANT SELECT ON audit_log TO readonly_role;

-- ------------------------------------------------------------
-- STEP 13: Grant read-write permissions on all tables
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_log TO readwrite_role;

-- ------------------------------------------------------------
-- STEP 14: Grant restricted reporting permissions (only aggregated data tables)
-- ------------------------------------------------------------
GRANT SELECT ON orders TO reporting_role;
GRANT SELECT ON order_items TO reporting_role;
GRANT SELECT ON products TO reporting_role;
GRANT SELECT ON customers TO reporting_role;

-- ------------------------------------------------------------
-- STEP 15: Grant usage on all sequences to appropriate roles
-- ------------------------------------------------------------
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO readwrite_role;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO readonly_role;

-- ------------------------------------------------------------
-- STEP 16: Revoke public default privileges for safety
-- ------------------------------------------------------------
REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON categories FROM PUBLIC;
REVOKE ALL ON products FROM PUBLIC;
REVOKE ALL ON customers FROM PUBLIC;
REVOKE ALL ON orders FROM PUBLIC;
REVOKE ALL ON order_items FROM PUBLIC;
REVOKE ALL ON projects FROM PUBLIC;
REVOKE ALL ON employee_projects FROM PUBLIC;
REVOKE ALL ON audit_log FROM PUBLIC;

-- ------------------------------------------------------------
-- STEP 17: Grant full ownership style privileges to the migration admin
-- ------------------------------------------------------------
GRANT ALL PRIVILEGES ON departments TO migration_admin_user;
GRANT ALL PRIVILEGES ON employees TO migration_admin_user;
GRANT ALL PRIVILEGES ON categories TO migration_admin_user;
GRANT ALL PRIVILEGES ON products TO migration_admin_user;
GRANT ALL PRIVILEGES ON customers TO migration_admin_user;
GRANT ALL PRIVILEGES ON orders TO migration_admin_user;
GRANT ALL PRIVILEGES ON order_items TO migration_admin_user;
GRANT ALL PRIVILEGES ON projects TO migration_admin_user;
GRANT ALL PRIVILEGES ON employee_projects TO migration_admin_user;
GRANT ALL PRIVILEGES ON audit_log TO migration_admin_user;