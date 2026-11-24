-- ============================================================
-- MIGRATION: Corporate HR & Sales Management Schema
-- Creates roles, tables, constraints, indexes and permissions
-- ============================================================

-- ------------------------------------------------------------
-- STEP 1: Clean up existing tables (children first, then parents)
-- ------------------------------------------------------------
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

-- ------------------------------------------------------------
-- STEP 2: Clean up existing roles before recreating them
-- ------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin;
DROP ROLE IF EXISTS hr_manager;
DROP ROLE IF EXISTS hr_employee;
DROP ROLE IF EXISTS app_readonly;

-- ------------------------------------------------------------
-- STEP 3: Create application roles with strong password
-- ------------------------------------------------------------
CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER CREATEDB;
CREATE ROLE hr_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER;
CREATE ROLE hr_employee WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER;

-- ------------------------------------------------------------
-- STEP 4: Create core organizational tables
-- ------------------------------------------------------------
CREATE TABLE departments (
    department_id      SERIAL PRIMARY KEY,
    department_name     VARCHAR(100) NOT NULL UNIQUE,
    location            VARCHAR(150),
    created_at          TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE employees (
    employee_id         SERIAL PRIMARY KEY,
    first_name          VARCHAR(80) NOT NULL,
    last_name           VARCHAR(80) NOT NULL,
    email               VARCHAR(150) NOT NULL UNIQUE,
    hire_date           DATE NOT NULL DEFAULT CURRENT_DATE,
    salary              NUMERIC(10,2),
    department_id       INTEGER REFERENCES departments(department_id),
    manager_id          INTEGER,
    created_at          TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE projects (
    project_id          SERIAL PRIMARY KEY,
    project_name         VARCHAR(150) NOT NULL,
    start_date          DATE,
    end_date            DATE,
    budget              NUMERIC(12,2),
    department_id       INTEGER REFERENCES departments(department_id)
);

CREATE TABLE employee_projects (
    employee_id         INTEGER NOT NULL REFERENCES employees(employee_id),
    project_id          INTEGER NOT NULL REFERENCES projects(project_id),
    project_role        VARCHAR(100),
    assigned_date        DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (employee_id, project_id)
);

-- ------------------------------------------------------------
-- STEP 5: Create sales / catalog tables
-- ------------------------------------------------------------
CREATE TABLE categories (
    category_id         SERIAL PRIMARY KEY,
    category_name        VARCHAR(100) NOT NULL UNIQUE,
    description         TEXT
);

CREATE TABLE products (
    product_id          SERIAL PRIMARY KEY,
    product_name         VARCHAR(150) NOT NULL,
    category_id         INTEGER REFERENCES categories(category_id),
    unit_price          NUMERIC(10,2) NOT NULL,
    stock_quantity        INTEGER NOT NULL DEFAULT 0
);

CREATE TABLE customers (
    customer_id         SERIAL PRIMARY KEY,
    company_name         VARCHAR(150) NOT NULL,
    contact_name         VARCHAR(100),
    email               VARCHAR(150) UNIQUE,
    phone               VARCHAR(50),
    address             TEXT,
    created_at          TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE orders (
    order_id            SERIAL PRIMARY KEY,
    customer_id         INTEGER REFERENCES customers(customer_id),
    employee_id         INTEGER REFERENCES employees(employee_id),
    order_date          DATE NOT NULL DEFAULT CURRENT_DATE,
    ship_date           DATE,
    status              VARCHAR(30) NOT NULL DEFAULT 'pending'
);

CREATE TABLE order_items (
    order_item_id        SERIAL PRIMARY KEY,
    order_id            INTEGER NOT NULL REFERENCES orders(order_id),
    product_id          INTEGER NOT NULL REFERENCES products(product_id),
    quantity            INTEGER NOT NULL,
    unit_price          NUMERIC(10,2) NOT NULL
);

-- ------------------------------------------------------------
-- STEP 6: Create audit log table
-- ------------------------------------------------------------
CREATE TABLE audit_log (
    log_id              SERIAL PRIMARY KEY,
    table_name           VARCHAR(100) NOT NULL,
    operation            VARCHAR(20) NOT NULL,
    changed_by           VARCHAR(100),
    changed_at           TIMESTAMP NOT NULL DEFAULT NOW(),
    old_data            TEXT,
    new_data            TEXT
);

-- ------------------------------------------------------------
-- STEP 7: Add additional constraints via ALTER TABLE (autocommit)
-- ------------------------------------------------------------
ALTER TABLE employees ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id);

ALTER TABLE order_items ADD CONSTRAINT uq_order_product UNIQUE (order_id, product_id);

ALTER TABLE products ADD CONSTRAINT uq_product_name UNIQUE (product_name);

-- ------------------------------------------------------------
-- STEP 8: Create supporting indexes for performance
-- ------------------------------------------------------------
CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_manager ON employees(manager_id);
CREATE INDEX idx_projects_department ON projects(department_id);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_employee ON orders(employee_id);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_audit_log_table_name ON audit_log(table_name);

-- ------------------------------------------------------------
-- STEP 9: Grant schema level usage to all application roles
-- ------------------------------------------------------------
GRANT USAGE ON SCHEMA public TO hr_admin, hr_manager, hr_employee, app_readonly;

-- ------------------------------------------------------------
-- STEP 10: Grant full privileges to hr_admin on all tables
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_log TO hr_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_admin;

-- ------------------------------------------------------------
-- STEP 11: Grant limited privileges to hr_manager
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employee_projects TO hr_manager;
GRANT SELECT ON customers TO hr_manager;
GRANT SELECT ON orders TO hr_manager;
GRANT SELECT ON order_items TO hr_manager;

-- ------------------------------------------------------------
-- STEP 12: Grant read-only and self-service privileges to hr_employee
-- ------------------------------------------------------------
GRANT SELECT ON departments TO hr_employee;
GRANT SELECT ON employees TO hr_employee;
GRANT SELECT ON projects TO hr_employee;
GRANT SELECT ON employee_projects TO hr_employee;

-- ------------------------------------------------------------
-- STEP 13: Grant read-only privileges across sales tables
-- ------------------------------------------------------------
GRANT SELECT ON categories TO app_readonly;
GRANT SELECT ON products TO app_readonly;
GRANT SELECT ON customers TO app_readonly;
GRANT SELECT ON orders TO app_readonly;
GRANT SELECT ON order_items TO app_readonly;
GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON employees TO app_readonly;

-- ------------------------------------------------------------
-- STEP 14: Explicitly revoke sensitive access from read-only role
-- ------------------------------------------------------------
REVOKE ALL PRIVILEGES ON audit_log FROM app_readonly;
REVOKE ALL PRIVILEGES ON audit_log FROM hr_employee;
REVOKE ALL PRIVILEGES ON audit_log FROM hr_manager;

-- ------------------------------------------------------------
-- STEP 15: Ensure audit_log is only accessible by hr_admin
-- ------------------------------------------------------------
REVOKE ALL PRIVILEGES ON audit_log FROM PUBLIC;
GRANT SELECT, INSERT ON audit_log TO hr_admin;