-- =====================================================================
-- COMPLEX MIGRATION SCRIPT: HR / SALES MANAGEMENT SYSTEM
-- =====================================================================

-- ---------------------------------------------------------------------
-- 1. CREATE A NEW DATABASE FOR THIS MODULE
-- ---------------------------------------------------------------------
DROP DATABASE IF EXISTS corporate_management_db;
CREATE DATABASE corporate_management_db;

-- ---------------------------------------------------------------------
-- 2. ROLES / USERS SETUP
-- ---------------------------------------------------------------------
DROP ROLE IF EXISTS app_admin;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

DROP ROLE IF EXISTS app_readwrite;
CREATE ROLE app_readwrite WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_auditor;
CREATE ROLE app_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ---------------------------------------------------------------------
-- 3. DROP EXISTING TABLES (CHILDREN FIRST TO RESPECT DEPENDENCIES)
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_log;

-- ---------------------------------------------------------------------
-- 4. CREATE PARENT TABLES
-- ---------------------------------------------------------------------
CREATE TABLE departments (
    department_id      SERIAL PRIMARY KEY,
    department_name     VARCHAR(150) NOT NULL UNIQUE,
    department_budget   NUMERIC(14,2) DEFAULT 0,
    created_at           TIMESTAMP NOT NULL DEFAULT now()
);

CREATE TABLE employees (
    employee_id     SERIAL PRIMARY KEY,
    first_name       VARCHAR(100) NOT NULL,
    last_name        VARCHAR(100) NOT NULL,
    email             VARCHAR(255) NOT NULL UNIQUE,
    hire_date         DATE NOT NULL DEFAULT CURRENT_DATE,
    salary            NUMERIC(10,2) NOT NULL CHECK (salary > 0),
    department_id     INTEGER,
    is_active         BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE categories (
    category_id     SERIAL PRIMARY KEY,
    category_name    VARCHAR(120) NOT NULL UNIQUE,
    description       TEXT
);

CREATE TABLE products (
    product_id       SERIAL PRIMARY KEY,
    product_name      VARCHAR(200) NOT NULL,
    category_id       INTEGER,
    price             NUMERIC(10,2) NOT NULL CHECK (price >= 0),
    stock_quantity    INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    created_at        TIMESTAMP NOT NULL DEFAULT now()
);

CREATE TABLE customers (
    customer_id       SERIAL PRIMARY KEY,
    customer_name      VARCHAR(200) NOT NULL,
    email               VARCHAR(255) NOT NULL UNIQUE,
    phone               VARCHAR(30),
    address             TEXT,
    registered_at       TIMESTAMP NOT NULL DEFAULT now()
);

CREATE TABLE projects (
    project_id       SERIAL PRIMARY KEY,
    project_name      VARCHAR(200) NOT NULL,
    start_date         DATE NOT NULL,
    end_date           DATE,
    budget             NUMERIC(14,2) NOT NULL DEFAULT 0 CHECK (budget >= 0)
);

CREATE TABLE orders (
    order_id         SERIAL PRIMARY KEY,
    customer_id       INTEGER,
    order_date         TIMESTAMP NOT NULL DEFAULT now(),
    status              VARCHAR(30) NOT NULL DEFAULT 'pending'
);

-- ---------------------------------------------------------------------
-- 5. CREATE CHILD / JUNCTION TABLES
-- ---------------------------------------------------------------------
CREATE TABLE order_items (
    order_item_id     SERIAL PRIMARY KEY,
    order_id           INTEGER,
    product_id         INTEGER,
    quantity            INTEGER NOT NULL CHECK (quantity > 0),
    unit_price          NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0)
);

CREATE TABLE employee_projects (
    employee_id       INTEGER NOT NULL,
    project_id         INTEGER NOT NULL,
    role_on_project     VARCHAR(100) NOT NULL DEFAULT 'contributor',
    assigned_date        DATE NOT NULL DEFAULT CURRENT_DATE,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE audit_log (
    log_id            SERIAL PRIMARY KEY,
    table_name         VARCHAR(100) NOT NULL,
    operation           VARCHAR(20) NOT NULL,
    changed_by           VARCHAR(100) NOT NULL DEFAULT current_user,
    changed_at            TIMESTAMP NOT NULL DEFAULT now(),
    old_data              TEXT,
    new_data              TEXT
);

-- ---------------------------------------------------------------------
-- 6. FOREIGN KEY CONSTRAINTS (EACH AS INDEPENDENT AUTOCOMMIT STATEMENT)
-- ---------------------------------------------------------------------
ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE products
    ADD CONSTRAINT fk_products_category
    FOREIGN KEY (category_id) REFERENCES categories (category_id);

ALTER TABLE orders
    ADD CONSTRAINT fk_orders_customer
    FOREIGN KEY (customer_id) REFERENCES customers (customer_id);

ALTER TABLE order_items
    ADD CONSTRAINT fk_order_items_order
    FOREIGN KEY (order_id) REFERENCES orders (order_id);

ALTER TABLE order_items
    ADD CONSTRAINT fk_order_items_product
    FOREIGN KEY (product_id) REFERENCES products (product_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_emp_proj_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_emp_proj_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

-- ---------------------------------------------------------------------
-- 7. USEFUL INDEXES
-- ---------------------------------------------------------------------
DROP INDEX IF EXISTS idx_employees_department;
CREATE INDEX idx_employees_department ON employees (department_id);

DROP INDEX IF EXISTS idx_products_category;
CREATE INDEX idx_products_category ON products (category_id);

DROP INDEX IF EXISTS idx_orders_customer;
CREATE INDEX idx_orders_customer ON orders (customer_id);

DROP INDEX IF EXISTS idx_order_items_order;
CREATE INDEX idx_order_items_order ON order_items (order_id);

DROP INDEX IF EXISTS idx_audit_log_table_name;
CREATE INDEX idx_audit_log_table_name ON audit_log (table_name);

-- ---------------------------------------------------------------------
-- 8. SEED SOME BASE DATA
-- ---------------------------------------------------------------------
INSERT INTO departments (department_name, department_budget) VALUES
    ('Engineering', 500000.00),
    ('Human Resources', 120000.00),
    ('Sales', 300000.00),
    ('Marketing', 200000.00);

INSERT INTO categories (category_name, description) VALUES
    ('Electronics', 'Devices and gadgets'),
    ('Furniture', 'Office and home furniture'),
    ('Software', 'Digital licenses and subscriptions');

-- ---------------------------------------------------------------------
-- 9. PERMISSIONS AND GRANTS
-- ---------------------------------------------------------------------
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM app_readonly;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM app_readwrite;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM app_auditor;

GRANT CONNECT ON DATABASE corporate_management_db TO app_admin, app_readwrite, app_readonly, app_auditor;

GRANT USAGE ON SCHEMA public TO app_admin, app_readwrite, app_readonly, app_auditor;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments, employees, categories, products, customers, projects, orders, order_items, employee_projects TO app_readwrite;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite;

GRANT SELECT ON departments, employees, categories, products, customers, projects, orders, order_items, employee_projects TO app_readonly;

GRANT SELECT ON audit_log TO app_auditor;
GRANT INSERT ON audit_log TO app_readwrite, app_admin;

-- ---------------------------------------------------------------------
-- 10. FINAL VERIFICATION QUERIES (SELECT ONLY, HARMLESS)
-- ---------------------------------------------------------------------
SELECT department_id, department_name FROM departments ORDER BY department_id;
SELECT category_id, category_name FROM categories ORDER BY category_id;