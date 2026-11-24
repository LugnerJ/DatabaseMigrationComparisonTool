-- ============================================================
-- MIGRATION: Company Management System
-- Creates roles, users, tables, constraints and permissions
-- ============================================================

-- ------------------------------------------------------------
-- 1. CLEAN UP EXISTING ROLES / USERS (idempotent)
-- ------------------------------------------------------------
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_readwrite;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS hr_manager;
DROP ROLE IF EXISTS sales_agent;
DROP ROLE IF EXISTS auditor_user;

-- ------------------------------------------------------------
-- 2. CREATE ROLES WITH DIFFERENT PRIVILEGE LEVELS
-- ------------------------------------------------------------
CREATE ROLE app_readonly NOLOGIN;
CREATE ROLE app_readwrite NOLOGIN;
CREATE ROLE app_admin NOLOGIN;

-- ------------------------------------------------------------
-- 3. CREATE LOGIN USERS AND ASSIGN THEM TO ROLES
-- ------------------------------------------------------------
CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;
CREATE USER sales_agent WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;

GRANT app_readwrite TO hr_manager;
GRANT app_readwrite TO sales_agent;
GRANT app_readonly TO auditor_user;
GRANT app_admin TO hr_manager;

-- ------------------------------------------------------------
-- 4. DROP EXISTING TABLES (reverse dependency order)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- ------------------------------------------------------------
-- 5. CREATE CORE TABLES
-- ------------------------------------------------------------
CREATE TABLE departments (
    department_id       SERIAL PRIMARY KEY,
    department_name      VARCHAR(150) NOT NULL,
    department_budget    NUMERIC(14,2) DEFAULT 0,
    department_location  VARCHAR(200),
    created_at            TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id          SERIAL PRIMARY KEY,
    first_name            VARCHAR(100) NOT NULL,
    last_name             VARCHAR(100) NOT NULL,
    email                  VARCHAR(255) NOT NULL UNIQUE,
    department_id         INTEGER,
    manager_id             INTEGER,
    salary                 NUMERIC(12,2) NOT NULL DEFAULT 0,
    hire_date              DATE NOT NULL DEFAULT CURRENT_DATE,
    created_at             TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id          SERIAL PRIMARY KEY,
    company_name          VARCHAR(200) NOT NULL,
    contact_name           VARCHAR(150),
    email                  VARCHAR(255) UNIQUE,
    phone                  VARCHAR(50),
    address                TEXT,
    created_at             TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id           SERIAL PRIMARY KEY,
    category_name          VARCHAR(150) NOT NULL,
    description            TEXT
);

CREATE TABLE products (
    product_id            SERIAL PRIMARY KEY,
    product_name           VARCHAR(200) NOT NULL,
    category_id            INTEGER,
    unit_price             NUMERIC(12,2) NOT NULL DEFAULT 0,
    stock_quantity         INTEGER NOT NULL DEFAULT 0,
    created_at             TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id               SERIAL PRIMARY KEY,
    customer_id             INTEGER,
    employee_id             INTEGER,
    order_date              DATE NOT NULL DEFAULT CURRENT_DATE,
    status                  VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    total_amount            NUMERIC(14,2) NOT NULL DEFAULT 0
);

CREATE TABLE order_items (
    order_item_id           SERIAL PRIMARY KEY,
    order_id                 INTEGER,
    product_id               INTEGER,
    quantity                 INTEGER NOT NULL DEFAULT 1,
    unit_price               NUMERIC(12,2) NOT NULL DEFAULT 0
);

CREATE TABLE projects (
    project_id               SERIAL PRIMARY KEY,
    project_name              VARCHAR(200) NOT NULL,
    department_id             INTEGER,
    start_date                 DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date                   DATE,
    project_budget              NUMERIC(14,2) DEFAULT 0
);

CREATE TABLE project_assignments (
    assignment_id              SERIAL PRIMARY KEY,
    project_id                  INTEGER,
    employee_id                 INTEGER,
    assignment_role              VARCHAR(100),
    assigned_date                 DATE NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE audit_log (
    audit_id                     SERIAL PRIMARY KEY,
    table_name                    VARCHAR(150) NOT NULL,
    action_performed              VARCHAR(50) NOT NULL,
    changed_by                    VARCHAR(150),
    changed_at                    TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details                       TEXT
);

-- ------------------------------------------------------------
-- 6. ADD FOREIGN KEY CONSTRAINTS (AUTOCOMMIT ALTER TABLE)
-- ------------------------------------------------------------
ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES employees (employee_id);

ALTER TABLE products
    ADD CONSTRAINT fk_products_category
    FOREIGN KEY (category_id) REFERENCES categories (category_id);

ALTER TABLE orders
    ADD CONSTRAINT fk_orders_customer
    FOREIGN KEY (customer_id) REFERENCES customers (customer_id);

ALTER TABLE orders
    ADD CONSTRAINT fk_orders_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE order_items
    ADD CONSTRAINT fk_order_items_order
    FOREIGN KEY (order_id) REFERENCES orders (order_id);

ALTER TABLE order_items
    ADD CONSTRAINT fk_order_items_product
    FOREIGN KEY (product_id) REFERENCES products (product_id);

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE project_assignments
    ADD CONSTRAINT fk_assignments_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

ALTER TABLE project_assignments
    ADD CONSTRAINT fk_assignments_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

-- ------------------------------------------------------------
-- 7. GRANT PERMISSIONS TO ROLES
-- ------------------------------------------------------------
GRANT SELECT ON departments, employees, customers, categories, products, orders, order_items, projects, project_assignments, audit_log TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON departments, employees, customers, categories, products, orders, order_items, projects, project_assignments TO app_readwrite;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments, employees, customers, categories, products, orders, order_items, projects, project_assignments, audit_log TO app_admin;

GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO app_readwrite;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO app_readwrite;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO app_readwrite;
GRANT USAGE, SELECT ON SEQUENCE categories_category_id_seq TO app_readwrite;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO app_readwrite;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO app_readwrite;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO app_readwrite;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO app_readwrite;
GRANT USAGE, SELECT ON SEQUENCE project_assignments_assignment_id_seq TO app_readwrite;

GRANT USAGE, SELECT ON SEQUENCE audit_log_audit_id_seq TO app_admin;

REVOKE ALL ON audit_log FROM app_readwrite;

GRANT SELECT ON audit_log TO auditor_user;