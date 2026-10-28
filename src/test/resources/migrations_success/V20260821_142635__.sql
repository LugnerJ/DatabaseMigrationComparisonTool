-- =========================================================
-- MIGRATION: Enterprise Schema, Roles, and Permissions Setup
-- =========================================================

-- ---------------------------------------------------------
-- 1. CREATE A DEDICATED ANALYTICS DATABASE
-- ---------------------------------------------------------
DROP DATABASE IF EXISTS analytics_db;
CREATE DATABASE analytics_db;

COMMIT;

-- ---------------------------------------------------------
-- 2. CREATE APPLICATION ROLES / USERS
-- ---------------------------------------------------------
DROP ROLE IF EXISTS app_admin;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readwrite;
CREATE ROLE app_readwrite WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_auditor;
CREATE ROLE app_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

COMMIT;

-- ---------------------------------------------------------
-- 3. DROP EXISTING TABLES (REVERSE DEPENDENCY ORDER)
-- ---------------------------------------------------------
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

COMMIT;

-- ---------------------------------------------------------
-- 4. CREATE CORE ORGANIZATIONAL TABLES
-- ---------------------------------------------------------
CREATE TABLE departments (
    department_id BIGSERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    location VARCHAR(200),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id BIGINT,
    salary NUMERIC(12,2) DEFAULT 0.00,
    hire_date DATE DEFAULT CURRENT_DATE
);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments(department_id);

CREATE TABLE projects (
    project_id BIGSERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(14,2),
    start_date DATE,
    end_date DATE,
    department_id BIGINT
);

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES departments(department_id);

CREATE TABLE employee_projects (
    employee_id BIGINT NOT NULL,
    project_id BIGINT NOT NULL,
    role_name VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (employee_id, project_id)
);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_ep_employee
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_ep_project
    FOREIGN KEY (project_id) REFERENCES projects(project_id);

COMMIT;

-- ---------------------------------------------------------
-- 5. CREATE CATALOG / COMMERCE TABLES
-- ---------------------------------------------------------
CREATE TABLE categories (
    category_id BIGSERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL,
    description TEXT
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    product_name VARCHAR(200) NOT NULL,
    category_id BIGINT,
    price NUMERIC(10,2) NOT NULL DEFAULT 0.00,
    stock_quantity INTEGER NOT NULL DEFAULT 0
);

ALTER TABLE products
    ADD CONSTRAINT fk_products_category
    FOREIGN KEY (category_id) REFERENCES categories(category_id);

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    customer_name VARCHAR(200) NOT NULL,
    email VARCHAR(255) UNIQUE,
    phone VARCHAR(50),
    address TEXT
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT,
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'PENDING',
    total_amount NUMERIC(14,2) DEFAULT 0.00
);

ALTER TABLE orders
    ADD CONSTRAINT fk_orders_customer
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price NUMERIC(10,2) NOT NULL DEFAULT 0.00
);

ALTER TABLE order_items
    ADD CONSTRAINT fk_oi_order
    FOREIGN KEY (order_id) REFERENCES orders(order_id);

ALTER TABLE order_items
    ADD CONSTRAINT fk_oi_product
    FOREIGN KEY (product_id) REFERENCES products(product_id);

COMMIT;

-- ---------------------------------------------------------
-- 6. CREATE AUDIT LOG TABLE
-- ---------------------------------------------------------
CREATE TABLE audit_log (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(20) NOT NULL,
    changed_by VARCHAR(150),
    changed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

COMMIT;

-- ---------------------------------------------------------
-- 7. GRANT SCHEMA USAGE TO ALL ROLES
-- ---------------------------------------------------------
GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_readwrite;
GRANT USAGE ON SCHEMA public TO app_auditor;

-- ---------------------------------------------------------
-- 8. GRANT TABLE PRIVILEGES PER ROLE
-- ---------------------------------------------------------
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_readwrite;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite;

GRANT SELECT ON audit_log TO app_auditor;
GRANT INSERT ON audit_log TO app_auditor;

COMMIT;

-- ---------------------------------------------------------
-- 9. REVOKE UNNECESSARY DEFAULT ACCESS FROM PUBLIC ROLE
-- ---------------------------------------------------------
REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON projects FROM PUBLIC;
REVOKE ALL ON employee_projects FROM PUBLIC;
REVOKE ALL ON categories FROM PUBLIC;
REVOKE ALL ON products FROM PUBLIC;
REVOKE ALL ON customers FROM PUBLIC;
REVOKE ALL ON orders FROM PUBLIC;
REVOKE ALL ON order_items FROM PUBLIC;
REVOKE ALL ON audit_log FROM PUBLIC;

COMMIT;