-- ==========================================================
-- Migration: Corporate Platform Full Schema, Roles & Grants
-- ==========================================================

-- ----------------------------------------------------------
-- 1. Create a dedicated database for this platform
-- ----------------------------------------------------------
DROP DATABASE IF EXISTS corporate_platform;
CREATE DATABASE corporate_platform;

-- ----------------------------------------------------------
-- 2. Roles / Users (idempotent creation)
-- ----------------------------------------------------------
DROP ROLE IF EXISTS hr_admin;
CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS sales_manager;
CREATE ROLE sales_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS readonly_auditor;
CREATE ROLE readonly_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_service;
CREATE ROLE app_service WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ----------------------------------------------------------
-- 3. Drop existing tables (children before parents)
-- ----------------------------------------------------------
BEGIN;

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_log;

COMMIT;

-- ----------------------------------------------------------
-- 4. Core organizational tables
-- ----------------------------------------------------------
BEGIN;

CREATE TABLE departments (
    department_id    SERIAL PRIMARY KEY,
    department_name  VARCHAR(100) NOT NULL UNIQUE,
    location         VARCHAR(150),
    annual_budget    NUMERIC(15,2) DEFAULT 0,
    created_at       TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id      SERIAL PRIMARY KEY,
    first_name       VARCHAR(50) NOT NULL,
    last_name        VARCHAR(50) NOT NULL,
    email            VARCHAR(150) NOT NULL UNIQUE,
    hire_date        DATE NOT NULL DEFAULT CURRENT_DATE,
    salary           NUMERIC(12,2) CHECK (salary >= 0),
    department_id    INTEGER,
    manager_id       INTEGER,
    is_active        BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE projects (
    project_id       SERIAL PRIMARY KEY,
    project_name     VARCHAR(200) NOT NULL,
    start_date       DATE NOT NULL,
    end_date         DATE,
    budget           NUMERIC(15,2) CHECK (budget >= 0),
    department_id    INTEGER,
    status           VARCHAR(30) NOT NULL DEFAULT 'planned'
);

CREATE TABLE employee_projects (
    employee_id      INTEGER NOT NULL,
    project_id       INTEGER NOT NULL,
    role_title       VARCHAR(100),
    hours_allocated  INTEGER CHECK (hours_allocated >= 0),
    assigned_on      DATE NOT NULL DEFAULT CURRENT_DATE,
    PRIMARY KEY (employee_id, project_id)
);

COMMIT;

-- ----------------------------------------------------------
-- 5. Sales / commerce related tables
-- ----------------------------------------------------------
BEGIN;

CREATE TABLE categories (
    category_id      SERIAL PRIMARY KEY,
    category_name    VARCHAR(100) NOT NULL UNIQUE,
    description      VARCHAR(500)
);

CREATE TABLE products (
    product_id       SERIAL PRIMARY KEY,
    product_name     VARCHAR(200) NOT NULL,
    category_id      INTEGER,
    unit_price       NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0),
    stock_quantity   INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    discontinued     BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE customers (
    customer_id        SERIAL PRIMARY KEY,
    full_name          VARCHAR(150) NOT NULL,
    email              VARCHAR(150) NOT NULL UNIQUE,
    phone              VARCHAR(30),
    registration_date  TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    loyalty_points     INTEGER NOT NULL DEFAULT 0
);

CREATE TABLE orders (
    order_id       SERIAL PRIMARY KEY,
    customer_id    INTEGER,
    order_date     TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status         VARCHAR(30) NOT NULL DEFAULT 'pending',
    total_amount   NUMERIC(14,2) NOT NULL DEFAULT 0
);

CREATE TABLE order_items (
    order_item_id  SERIAL PRIMARY KEY,
    order_id       INTEGER NOT NULL,
    product_id     INTEGER NOT NULL,
    quantity       INTEGER NOT NULL CHECK (quantity > 0),
    unit_price     NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0)
);

COMMIT;

-- ----------------------------------------------------------
-- 6. Auditing table
-- ----------------------------------------------------------
BEGIN;

CREATE TABLE audit_log (
    log_id       BIGSERIAL PRIMARY KEY,
    table_name   VARCHAR(100) NOT NULL,
    operation    VARCHAR(20) NOT NULL,
    changed_by   VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at   TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data     TEXT,
    new_data     TEXT
);

COMMIT;

-- ----------------------------------------------------------
-- 7. Foreign key constraints (each ALTER TABLE auto-committed)
-- ----------------------------------------------------------
ALTER TABLE employees ADD CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES departments (department_id);
ALTER TABLE employees ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees (employee_id);
ALTER TABLE projects ADD CONSTRAINT fk_projects_department FOREIGN KEY (department_id) REFERENCES departments (department_id);
ALTER TABLE employee_projects ADD CONSTRAINT fk_empproj_employee FOREIGN KEY (employee_id) REFERENCES employees (employee_id);
ALTER TABLE employee_projects ADD CONSTRAINT fk_empproj_project FOREIGN KEY (project_id) REFERENCES projects (project_id);
ALTER TABLE products ADD CONSTRAINT fk_products_category FOREIGN KEY (category_id) REFERENCES categories (category_id);
ALTER TABLE orders ADD CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers (customer_id);
ALTER TABLE order_items ADD CONSTRAINT fk_orderitems_order FOREIGN KEY (order_id) REFERENCES orders (order_id);
ALTER TABLE order_items ADD CONSTRAINT fk_orderitems_product FOREIGN KEY (product_id) REFERENCES products (product_id);

-- ----------------------------------------------------------
-- 8. Permission management
-- ----------------------------------------------------------
BEGIN;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM hr_admin, sales_manager, readonly_auditor, app_service;

GRANT CONNECT ON DATABASE corporate_platform TO hr_admin, sales_manager, readonly_auditor, app_service;

GRANT USAGE ON SCHEMA public TO hr_admin, sales_manager, readonly_auditor, app_service;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments, employees, projects, employee_projects TO hr_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON customers, orders, order_items, products, categories TO sales_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO sales_manager;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO readonly_auditor;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_service;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_service;

GRANT INSERT ON audit_log TO hr_admin, sales_manager;

COMMIT;