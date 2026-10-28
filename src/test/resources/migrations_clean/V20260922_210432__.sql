-- ============================================================
-- Migration: Complex schema creation with roles, tables, and permissions
-- Target: PostgreSQL 16
-- ============================================================

-- ------------------------------------------------------------
-- STEP 1: Drop existing tables (children first) if they exist
-- ------------------------------------------------------------
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;

-- ------------------------------------------------------------
-- STEP 2: Drop existing roles / users if they exist
-- ------------------------------------------------------------
DROP ROLE IF EXISTS role_migration_admin;
DROP ROLE IF EXISTS role_app_readonly;
DROP ROLE IF EXISTS role_app_readwrite;
DROP ROLE IF EXISTS user_app_service;
DROP ROLE IF EXISTS user_report_viewer;

-- ------------------------------------------------------------
-- STEP 3: Create group roles (no login)
-- ------------------------------------------------------------
CREATE ROLE role_app_readonly NOLOGIN;
CREATE ROLE role_app_readwrite NOLOGIN;

-- ------------------------------------------------------------
-- STEP 4: Create login roles / users
-- ------------------------------------------------------------
CREATE ROLE role_migration_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE user_app_service LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE user_report_viewer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- STEP 5: Create core tables
-- ------------------------------------------------------------

CREATE TABLE categories (
    category_id BIGSERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    category_id BIGINT REFERENCES categories (category_id),
    price NUMERIC(10,2) NOT NULL CHECK (price >= 0),
    stock_quantity INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(20),
    created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT REFERENCES customers (customer_id),
    order_date TIMESTAMP NOT NULL DEFAULT NOW(),
    status VARCHAR(20) NOT NULL DEFAULT 'pending' CHECK (status IN ('pending','confirmed','shipped','delivered','cancelled')),
    total_amount NUMERIC(12,2) NOT NULL DEFAULT 0 CHECK (total_amount >= 0)
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders (order_id),
    product_id BIGINT NOT NULL REFERENCES products (product_id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0)
);

CREATE TABLE departments (
    department_id BIGSERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(100)
);

CREATE TABLE employees (
    employee_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    department_id BIGINT REFERENCES departments (department_id),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12,2) NOT NULL CHECK (salary >= 0)
);

CREATE TABLE projects (
    project_id BIGSERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(14,2) CHECK (budget >= 0)
);

CREATE TABLE employee_projects (
    employee_id BIGINT NOT NULL REFERENCES employees (employee_id),
    project_id BIGINT NOT NULL REFERENCES projects (project_id),
    role_in_project VARCHAR(100),
    assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(20) NOT NULL CHECK (operation IN ('INSERT','UPDATE','DELETE')),
    changed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at TIMESTAMP NOT NULL DEFAULT NOW(),
    old_data TEXT,
    new_data TEXT
);

-- ------------------------------------------------------------
-- STEP 6: Grant schema usage to roles
-- ------------------------------------------------------------
GRANT USAGE ON SCHEMA public TO role_app_readonly;
GRANT USAGE ON SCHEMA public TO role_app_readwrite;

-- ------------------------------------------------------------
-- STEP 7: Grant table-level permissions to readonly role
-- ------------------------------------------------------------
GRANT SELECT ON categories TO role_app_readonly;
GRANT SELECT ON products TO role_app_readonly;
GRANT SELECT ON customers TO role_app_readonly;
GRANT SELECT ON orders TO role_app_readonly;
GRANT SELECT ON order_items TO role_app_readonly;
GRANT SELECT ON departments TO role_app_readonly;
GRANT SELECT ON employees TO role_app_readonly;
GRANT SELECT ON projects TO role_app_readonly;
GRANT SELECT ON employee_projects TO role_app_readonly;
GRANT SELECT ON audit_log TO role_app_readonly;

-- ------------------------------------------------------------
-- STEP 8: Grant table-level permissions to readwrite role
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO role_app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO role_app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO role_app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO role_app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO role_app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO role_app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO role_app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO role_app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO role_app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_log TO role_app_readwrite;

-- ------------------------------------------------------------
-- STEP 9: Grant full privileges to the migration admin role
-- ------------------------------------------------------------
GRANT ALL PRIVILEGES ON categories TO role_migration_admin;
GRANT ALL PRIVILEGES ON products TO role_migration_admin;
GRANT ALL PRIVILEGES ON customers TO role_migration_admin;
GRANT ALL PRIVILEGES ON orders TO role_migration_admin;
GRANT ALL PRIVILEGES ON order_items TO role_migration_admin;
GRANT ALL PRIVILEGES ON departments TO role_migration_admin;
GRANT ALL PRIVILEGES ON employees TO role_migration_admin;
GRANT ALL PRIVILEGES ON projects TO role_migration_admin;
GRANT ALL PRIVILEGES ON employee_projects TO role_migration_admin;
GRANT ALL PRIVILEGES ON audit_log TO role_migration_admin;

-- ------------------------------------------------------------
-- STEP 10: Grant usage on sequences to appropriate roles
-- ------------------------------------------------------------
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO role_app_readwrite;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO role_migration_admin;

-- ------------------------------------------------------------
-- STEP 11: Assign group roles to individual login users
-- ------------------------------------------------------------
GRANT role_app_readwrite TO user_app_service;
GRANT role_app_readonly TO user_report_viewer;