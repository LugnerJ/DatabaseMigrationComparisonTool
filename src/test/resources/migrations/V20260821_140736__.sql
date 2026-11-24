-- ================================================
-- Migration: Corporate Analytics Platform Schema
-- ================================================

-- ----------------------------------------------------
-- 1. ROLE / USER MANAGEMENT
-- ----------------------------------------------------

DROP ROLE IF EXISTS app_admin;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

DROP ROLE IF EXISTS app_writer;
CREATE ROLE app_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

COMMIT;

-- ----------------------------------------------------
-- 2. DATABASE CREATION
-- ----------------------------------------------------

DROP DATABASE IF EXISTS corporate_analytics;
CREATE DATABASE corporate_analytics OWNER app_admin;

COMMIT;

-- ----------------------------------------------------
-- 3. DROP EXISTING TABLES (CHILD -> PARENT ORDER)
-- ----------------------------------------------------

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS job_history;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS departments;

COMMIT;

-- ----------------------------------------------------
-- 4. TABLE CREATION (PARENT -> CHILD ORDER)
-- ----------------------------------------------------

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    location VARCHAR(200),
    annual_budget NUMERIC(14,2) DEFAULT 0.00,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(200) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(30),
    shipping_address TEXT,
    loyalty_points INTEGER DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(200) NOT NULL,
    category VARCHAR(100),
    unit_price NUMERIC(12,2) NOT NULL CHECK (unit_price >= 0),
    stock_quantity INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12,2) NOT NULL CHECK (salary >= 0),
    department_id INTEGER,
    manager_id INTEGER,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    project_budget NUMERIC(14,2) DEFAULT 0.00,
    department_id INTEGER,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING'
);

CREATE TABLE job_history (
    job_history_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    job_title VARCHAR(150) NOT NULL
);

CREATE TABLE employee_projects (
    employee_id INTEGER NOT NULL,
    project_id INTEGER NOT NULL,
    project_role VARCHAR(100),
    hours_allocated NUMERIC(6,2) DEFAULT 0,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12,2) NOT NULL
);

COMMIT;

-- ----------------------------------------------------
-- 5. FOREIGN KEY CONSTRAINTS (AUTOCOMMIT ALTER TABLE)
-- ----------------------------------------------------

ALTER TABLE employees DROP CONSTRAINT IF EXISTS fk_employees_department;
ALTER TABLE employees ADD CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employees DROP CONSTRAINT IF EXISTS fk_employees_manager;
ALTER TABLE employees ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees (employee_id);

ALTER TABLE projects DROP CONSTRAINT IF EXISTS fk_projects_department;
ALTER TABLE projects ADD CONSTRAINT fk_projects_department FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE orders DROP CONSTRAINT IF EXISTS fk_orders_customer;
ALTER TABLE orders ADD CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers (customer_id);

ALTER TABLE job_history DROP CONSTRAINT IF EXISTS fk_jobhistory_employee;
ALTER TABLE job_history ADD CONSTRAINT fk_jobhistory_employee FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE employee_projects DROP CONSTRAINT IF EXISTS fk_empproj_employee;
ALTER TABLE employee_projects ADD CONSTRAINT fk_empproj_employee FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE employee_projects DROP CONSTRAINT IF EXISTS fk_empproj_project;
ALTER TABLE employee_projects ADD CONSTRAINT fk_empproj_project FOREIGN KEY (project_id) REFERENCES projects (project_id);

ALTER TABLE order_items DROP CONSTRAINT IF EXISTS fk_orderitems_order;
ALTER TABLE order_items ADD CONSTRAINT fk_orderitems_order FOREIGN KEY (order_id) REFERENCES orders (order_id);

ALTER TABLE order_items DROP CONSTRAINT IF EXISTS fk_orderitems_product;
ALTER TABLE order_items ADD CONSTRAINT fk_orderitems_product FOREIGN KEY (product_id) REFERENCES products (product_id);

-- ----------------------------------------------------
-- 6. PERMISSIONS AND GRANTS
-- ----------------------------------------------------

GRANT CONNECT ON DATABASE corporate_analytics TO app_admin, app_writer, app_readonly;

GRANT USAGE ON SCHEMA public TO app_admin, app_writer, app_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments, customers, products, employees, projects, orders, job_history, employee_projects, order_items TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;

GRANT SELECT ON departments, customers, products, employees, projects, orders, job_history, employee_projects, order_items TO app_readonly;

REVOKE ALL PRIVILEGES ON employees FROM app_readonly;
GRANT SELECT (employee_id, first_name, last_name, department_id, hire_date) ON employees TO app_readonly;

COMMIT;