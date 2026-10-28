-- ============================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates a new database, schema, multiple tables, roles/users
-- and configures permissions accordingly.
-- ============================================================

-- ------------------------------------------------------------
-- 1. Create a dedicated analytics database (occasional new DB)
-- ------------------------------------------------------------
DROP DATABASE IF EXISTS analytics_db;
CREATE DATABASE analytics_db;

-- ------------------------------------------------------------
-- 2. Create a dedicated schema for corporate data
-- ------------------------------------------------------------
DROP SCHEMA IF EXISTS corporate;
CREATE SCHEMA corporate;

-- ------------------------------------------------------------
-- 3. Drop existing tables (reverse dependency order) if they exist
-- ------------------------------------------------------------
DROP TABLE IF EXISTS corporate.order_items;
DROP TABLE IF EXISTS corporate.orders;
DROP TABLE IF EXISTS corporate.audit_log;
DROP TABLE IF EXISTS corporate.employee_projects;
DROP TABLE IF EXISTS corporate.products;
DROP TABLE IF EXISTS corporate.categories;
DROP TABLE IF EXISTS corporate.customers;
DROP TABLE IF EXISTS corporate.projects;
DROP TABLE IF EXISTS corporate.employees;
DROP TABLE IF EXISTS corporate.departments;

-- ------------------------------------------------------------
-- 4. Create core tables
-- ------------------------------------------------------------
CREATE TABLE corporate.departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP DEFAULT now()
);

CREATE TABLE corporate.employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    department_id INTEGER,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12,2) NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT true,
    created_at TIMESTAMP DEFAULT now()
);

CREATE TABLE corporate.projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    budget NUMERIC(14,2) NOT NULL DEFAULT 0,
    start_date DATE,
    end_date DATE,
    department_id INTEGER
);

CREATE TABLE corporate.employee_projects (
    employee_id INTEGER NOT NULL,
    project_id INTEGER NOT NULL,
    role VARCHAR(50) NOT NULL DEFAULT 'member',
    assigned_at TIMESTAMP DEFAULT now(),
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE corporate.categories (
    id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE corporate.products (
    id SERIAL PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    category_id INTEGER,
    price NUMERIC(10,2) NOT NULL DEFAULT 0,
    stock_quantity INTEGER NOT NULL DEFAULT 0
);

CREATE TABLE corporate.customers (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(20),
    address TEXT,
    registered_at TIMESTAMP DEFAULT now()
);

CREATE TABLE corporate.orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    order_date TIMESTAMP DEFAULT now(),
    status VARCHAR(20) NOT NULL DEFAULT 'pending',
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0
);

CREATE TABLE corporate.order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price NUMERIC(10,2) NOT NULL DEFAULT 0
);

CREATE TABLE corporate.audit_log (
    id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(20) NOT NULL,
    changed_by VARCHAR(100),
    changed_at TIMESTAMP DEFAULT now(),
    old_data TEXT,
    new_data TEXT
);

COMMIT;

-- ------------------------------------------------------------
-- 5. Add foreign key relationships (executed as autocommit
--    statements, not check constraints on pre-existing columns)
-- ------------------------------------------------------------
ALTER TABLE corporate.employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES corporate.departments(id);

ALTER TABLE corporate.projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES corporate.departments(id);

ALTER TABLE corporate.employee_projects
    ADD CONSTRAINT fk_empproj_employee
    FOREIGN KEY (employee_id) REFERENCES corporate.employees(id);

ALTER TABLE corporate.employee_projects
    ADD CONSTRAINT fk_empproj_project
    FOREIGN KEY (project_id) REFERENCES corporate.projects(id);

ALTER TABLE corporate.products
    ADD CONSTRAINT fk_products_category
    FOREIGN KEY (category_id) REFERENCES corporate.categories(id);

ALTER TABLE corporate.orders
    ADD CONSTRAINT fk_orders_customer
    FOREIGN KEY (customer_id) REFERENCES corporate.customers(id);

ALTER TABLE corporate.order_items
    ADD CONSTRAINT fk_orderitems_order
    FOREIGN KEY (order_id) REFERENCES corporate.orders(id);

ALTER TABLE corporate.order_items
    ADD CONSTRAINT fk_orderitems_product
    FOREIGN KEY (product_id) REFERENCES corporate.products(id);

COMMIT;

-- ------------------------------------------------------------
-- 6. Drop and recreate roles/users
-- ------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin;
DROP ROLE IF EXISTS sales_app;
DROP ROLE IF EXISTS readonly_user;
DROP ROLE IF EXISTS hr_role;
DROP ROLE IF EXISTS sales_role;

CREATE ROLE hr_role;
CREATE ROLE sales_role;

CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER sales_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT hr_role TO hr_admin;
GRANT sales_role TO sales_app;

COMMIT;

-- ------------------------------------------------------------
-- 7. Configure permissions
-- ------------------------------------------------------------
GRANT USAGE ON SCHEMA corporate TO hr_admin, sales_app, readonly_user;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON corporate.employees, corporate.departments, corporate.projects, corporate.employee_projects
    TO hr_admin;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON corporate.customers, corporate.orders, corporate.order_items, corporate.products, corporate.categories
    TO sales_app;

GRANT SELECT ON ALL TABLES IN SCHEMA corporate TO readonly_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corporate TO hr_admin, sales_app;

REVOKE ALL PRIVILEGES ON corporate.audit_log FROM sales_app;
GRANT SELECT, INSERT ON corporate.audit_log TO hr_admin;

COMMIT;