-- ============================================================
-- COMPLEX MIGRATION SCRIPT: Corporate Management Schema
-- Creates tables, users, roles and grants/revokes permissions
-- ============================================================

-- ------------------------------------------------------------
-- STEP 1: Drop existing tables (children first, safe re-run)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS roles;
DROP TABLE IF EXISTS departments;

-- ------------------------------------------------------------
-- STEP 2: Drop existing roles/users (safe re-run)
-- Tables have already been dropped above, so no owned objects
-- remain; we simply drop the users if they already exist.
-- ------------------------------------------------------------
DROP USER IF EXISTS app_admin_user;
DROP USER IF EXISTS app_write_user;
DROP USER IF EXISTS app_read_user;

-- ------------------------------------------------------------
-- STEP 3: Create base reference tables
-- ------------------------------------------------------------
CREATE TABLE departments (
    department_id       SERIAL PRIMARY KEY,
    department_name      VARCHAR(150) NOT NULL,
    department_code       VARCHAR(20) NOT NULL UNIQUE,
    location_description  TEXT,
    created_at             TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE roles (
    role_id            SERIAL PRIMARY KEY,
    role_name           VARCHAR(100) NOT NULL UNIQUE,
    role_description     TEXT,
    created_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 4: Create employees table with foreign keys
-- ------------------------------------------------------------
CREATE TABLE employees (
    employee_id         SERIAL PRIMARY KEY,
    first_name           VARCHAR(100) NOT NULL,
    last_name             VARCHAR(100) NOT NULL,
    email_address          VARCHAR(255) NOT NULL UNIQUE,
    department_id          INTEGER REFERENCES departments(department_id) ON DELETE CASCADE,
    role_id                 INTEGER REFERENCES roles(role_id) ON DELETE CASCADE,
    hire_date               DATE NOT NULL DEFAULT CURRENT_DATE,
    annual_salary            NUMERIC(12,2) NOT NULL DEFAULT 0,
    is_active                 BOOLEAN NOT NULL DEFAULT TRUE,
    created_at                 TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 5: Create customers table
-- ------------------------------------------------------------
CREATE TABLE customers (
    customer_id         SERIAL PRIMARY KEY,
    company_name          VARCHAR(200) NOT NULL,
    contact_person          VARCHAR(150),
    email_address             VARCHAR(255) NOT NULL UNIQUE,
    phone_number               VARCHAR(30),
    billing_address              TEXT,
    created_at                    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 6: Create products table
-- ------------------------------------------------------------
CREATE TABLE products (
    product_id          SERIAL PRIMARY KEY,
    product_name           VARCHAR(200) NOT NULL,
    sku_code                  VARCHAR(50) NOT NULL UNIQUE,
    unit_price                  NUMERIC(10,2) NOT NULL DEFAULT 0,
    stock_quantity                 INTEGER NOT NULL DEFAULT 0,
    created_at                       TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 7: Create orders table referencing customers/employees
-- ------------------------------------------------------------
CREATE TABLE orders (
    order_id             SERIAL PRIMARY KEY,
    customer_id             INTEGER REFERENCES customers(customer_id) ON DELETE CASCADE,
    employee_id               INTEGER REFERENCES employees(employee_id) ON DELETE CASCADE,
    order_date                  TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_status                   VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    total_amount                      NUMERIC(14,2) NOT NULL DEFAULT 0
);

-- ------------------------------------------------------------
-- STEP 8: Create order_items table referencing orders/products
-- ------------------------------------------------------------
CREATE TABLE order_items (
    order_item_id         SERIAL PRIMARY KEY,
    order_id                 INTEGER REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id                 INTEGER REFERENCES products(product_id) ON DELETE CASCADE,
    quantity_ordered              INTEGER NOT NULL DEFAULT 1,
    unit_price_at_order              NUMERIC(10,2) NOT NULL DEFAULT 0
);

-- ------------------------------------------------------------
-- STEP 9: Create projects table referencing departments
-- ------------------------------------------------------------
CREATE TABLE projects (
    project_id            SERIAL PRIMARY KEY,
    project_name              VARCHAR(200) NOT NULL,
    department_id                INTEGER REFERENCES departments(department_id) ON DELETE CASCADE,
    project_start_date              DATE NOT NULL DEFAULT CURRENT_DATE,
    project_end_date                   DATE,
    project_budget                        NUMERIC(14,2) NOT NULL DEFAULT 0
);

-- ------------------------------------------------------------
-- STEP 10: Create tasks table referencing projects/employees
-- ------------------------------------------------------------
CREATE TABLE tasks (
    task_id                SERIAL PRIMARY KEY,
    project_id                 INTEGER REFERENCES projects(project_id) ON DELETE CASCADE,
    assigned_to_employee_id       INTEGER REFERENCES employees(employee_id) ON DELETE CASCADE,
    task_name                        VARCHAR(200) NOT NULL,
    task_status                         VARCHAR(30) NOT NULL DEFAULT 'OPEN',
    due_date                               DATE
);

-- ------------------------------------------------------------
-- STEP 11: Create audit_log table for tracking changes
-- ------------------------------------------------------------
CREATE TABLE audit_log (
    audit_id                SERIAL PRIMARY KEY,
    affected_table_name          VARCHAR(100) NOT NULL,
    performed_operation              VARCHAR(20) NOT NULL,
    changed_by_user                     VARCHAR(100) NOT NULL,
    changed_at_timestamp                   TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    previous_data_snapshot                    TEXT,
    new_data_snapshot                            TEXT
);

-- ------------------------------------------------------------
-- STEP 12: Add extra constraints via ALTER TABLE (autocommit)
-- ------------------------------------------------------------
ALTER TABLE employees ADD CONSTRAINT chk_salary_positive CHECK (annual_salary >= 0);
ALTER TABLE order_items ADD CONSTRAINT chk_quantity_positive CHECK (quantity_ordered > 0);
ALTER TABLE products ADD CONSTRAINT chk_stock_nonnegative CHECK (stock_quantity >= 0);

-- ------------------------------------------------------------
-- STEP 13: Create application users with secure password
-- ------------------------------------------------------------
CREATE USER app_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_write_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- STEP 14: Revoke default public privileges for safety
-- ------------------------------------------------------------
REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON roles FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON customers FROM PUBLIC;
REVOKE ALL ON products FROM PUBLIC;
REVOKE ALL ON orders FROM PUBLIC;
REVOKE ALL ON order_items FROM PUBLIC;
REVOKE ALL ON projects FROM PUBLIC;
REVOKE ALL ON tasks FROM PUBLIC;
REVOKE ALL ON audit_log FROM PUBLIC;

-- ------------------------------------------------------------
-- STEP 15: Grant full privileges to admin user
-- ------------------------------------------------------------
GRANT ALL PRIVILEGES ON departments TO app_admin_user;
GRANT ALL PRIVILEGES ON roles TO app_admin_user;
GRANT ALL PRIVILEGES ON employees TO app_admin_user;
GRANT ALL PRIVILEGES ON customers TO app_admin_user;
GRANT ALL PRIVILEGES ON products TO app_admin_user;
GRANT ALL PRIVILEGES ON orders TO app_admin_user;
GRANT ALL PRIVILEGES ON order_items TO app_admin_user;
GRANT ALL PRIVILEGES ON projects TO app_admin_user;
GRANT ALL PRIVILEGES ON tasks TO app_admin_user;
GRANT ALL PRIVILEGES ON audit_log TO app_admin_user;

-- ------------------------------------------------------------
-- STEP 16: Grant read/write privileges to write user
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON roles TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_write_user;
GRANT SELECT, INSERT ON audit_log TO app_write_user;

-- ------------------------------------------------------------
-- STEP 17: Grant read-only privileges to read user
-- ------------------------------------------------------------
GRANT SELECT ON departments TO app_read_user;
GRANT SELECT ON roles TO app_read_user;
GRANT SELECT ON employees TO app_read_user;
GRANT SELECT ON customers TO app_read_user;
GRANT SELECT ON products TO app_read_user;
GRANT SELECT ON orders TO app_read_user;
GRANT SELECT ON order_items TO app_read_user;
GRANT SELECT ON projects TO app_read_user;
GRANT SELECT ON tasks TO app_read_user;
GRANT SELECT ON audit_log TO app_read_user;

-- ------------------------------------------------------------
-- STEP 18: Grant sequence usage for insert-capable users
-- ------------------------------------------------------------
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_write_user;