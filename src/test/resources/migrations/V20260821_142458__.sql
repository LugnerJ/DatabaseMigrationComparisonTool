-- ============================================================
-- COMPLEX MULTI-DATABASE / MULTI-SCHEMA MIGRATION
-- ============================================================

DROP DATABASE IF EXISTS company_analytics_db;
CREATE DATABASE company_analytics_db;

COMMIT;

-- ============================================================
-- ROLE / USER MANAGEMENT
-- ============================================================

DROP ROLE IF EXISTS hr_admin_user;
CREATE ROLE hr_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

DROP ROLE IF EXISTS hr_readonly_user;
CREATE ROLE hr_readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_writer_user;
CREATE ROLE hr_writer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS reporting_service_user;
CREATE ROLE reporting_service_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS sales_manager_user;
CREATE ROLE sales_manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

COMMIT;

-- ============================================================
-- SCHEMA CREATION
-- ============================================================

CREATE SCHEMA IF NOT EXISTS corporate_hr;
CREATE SCHEMA IF NOT EXISTS sales_schema;

COMMIT;

-- ============================================================
-- DROP EXISTING TABLES (REVERSE DEPENDENCY ORDER)
-- ============================================================

DROP TABLE IF EXISTS corporate_hr.audit_log;
DROP TABLE IF EXISTS corporate_hr.employee_projects;
DROP TABLE IF EXISTS corporate_hr.projects;
DROP TABLE IF EXISTS corporate_hr.employees;
DROP TABLE IF EXISTS corporate_hr.departments;

DROP TABLE IF EXISTS sales_schema.order_items;
DROP TABLE IF EXISTS sales_schema.orders;
DROP TABLE IF EXISTS sales_schema.products;
DROP TABLE IF EXISTS sales_schema.categories;
DROP TABLE IF EXISTS sales_schema.customers;

COMMIT;

-- ============================================================
-- TABLE CREATION: corporate_hr SCHEMA
-- ============================================================

CREATE TABLE corporate_hr.departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    location VARCHAR(200),
    budget NUMERIC(14,2) DEFAULT 0.00,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE corporate_hr.employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    department_id INTEGER,
    manager_id INTEGER
);

CREATE TABLE corporate_hr.projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(14,2) DEFAULT 0.00,
    department_id INTEGER
);

CREATE TABLE corporate_hr.employee_projects (
    employee_id INTEGER NOT NULL,
    project_id INTEGER NOT NULL,
    role_name VARCHAR(120),
    hours_allocated NUMERIC(8,2) DEFAULT 0,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE corporate_hr.audit_log (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(50) NOT NULL,
    changed_by VARCHAR(150),
    changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

COMMIT;

-- ============================================================
-- TABLE CREATION: sales_schema SCHEMA
-- ============================================================

CREATE TABLE sales_schema.customers (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(200) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone VARCHAR(50),
    address VARCHAR(300),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE sales_schema.categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL,
    description VARCHAR(500)
);

CREATE TABLE sales_schema.products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(200) NOT NULL,
    category_id INTEGER,
    price NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    stock_quantity INTEGER NOT NULL DEFAULT 0
);

CREATE TABLE sales_schema.orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER,
    order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(14,2) DEFAULT 0.00,
    status VARCHAR(50) DEFAULT 'PENDING'
);

CREATE TABLE sales_schema.order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price NUMERIC(12,2) NOT NULL DEFAULT 0.00
);

COMMIT;

-- ============================================================
-- FOREIGN KEY CONSTRAINTS (AUTOCOMMIT ALTER TABLE STATEMENTS)
-- ============================================================

ALTER TABLE corporate_hr.employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES corporate_hr.departments (department_id);

ALTER TABLE corporate_hr.employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES corporate_hr.employees (employee_id);

ALTER TABLE corporate_hr.projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES corporate_hr.departments (department_id);

ALTER TABLE corporate_hr.employee_projects
    ADD CONSTRAINT fk_empproj_employee
    FOREIGN KEY (employee_id) REFERENCES corporate_hr.employees (employee_id);

ALTER TABLE corporate_hr.employee_projects
    ADD CONSTRAINT fk_empproj_project
    FOREIGN KEY (project_id) REFERENCES corporate_hr.projects (project_id);

ALTER TABLE sales_schema.products
    ADD CONSTRAINT fk_products_category
    FOREIGN KEY (category_id) REFERENCES sales_schema.categories (category_id);

ALTER TABLE sales_schema.orders
    ADD CONSTRAINT fk_orders_customer
    FOREIGN KEY (customer_id) REFERENCES sales_schema.customers (customer_id);

ALTER TABLE sales_schema.order_items
    ADD CONSTRAINT fk_orderitems_order
    FOREIGN KEY (order_id) REFERENCES sales_schema.orders (order_id);

ALTER TABLE sales_schema.order_items
    ADD CONSTRAINT fk_orderitems_product
    FOREIGN KEY (product_id) REFERENCES sales_schema.products (product_id);

COMMIT;

-- ============================================================
-- PERMISSION MANAGEMENT
-- ============================================================

GRANT CONNECT ON DATABASE company_analytics_db TO hr_admin_user, hr_readonly_user, hr_writer_user, reporting_service_user, sales_manager_user;

GRANT USAGE ON SCHEMA corporate_hr TO hr_admin_user, hr_readonly_user, hr_writer_user;
GRANT USAGE ON SCHEMA sales_schema TO reporting_service_user, sales_manager_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA corporate_hr TO hr_admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA corporate_hr TO hr_readonly_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA corporate_hr TO hr_writer_user;

GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA corporate_hr TO hr_admin_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA corporate_hr TO hr_writer_user;

GRANT SELECT ON ALL TABLES IN SCHEMA sales_schema TO reporting_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA sales_schema TO sales_manager_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA sales_schema TO sales_manager_user;

REVOKE DELETE ON corporate_hr.employees FROM hr_writer_user;
REVOKE INSERT, UPDATE, DELETE ON corporate_hr.audit_log FROM hr_writer_user;
REVOKE ALL PRIVILEGES ON sales_schema.customers FROM reporting_service_user;
GRANT SELECT (customer_id, customer_name, created_at) ON sales_schema.customers TO reporting_service_user;

COMMIT;