-- ============================================================
-- COMPLEX MULTI-DATABASE / MULTI-SCHEMA MIGRATION SCRIPT
-- Target: PostgreSQL 16
-- ============================================================

DROP DATABASE IF EXISTS corporate_analytics_db;
CREATE DATABASE corporate_analytics_db;

-- ============================================================
-- SECTION 1: ROLE / USER MANAGEMENT
-- ============================================================
BEGIN;

DROP ROLE IF EXISTS hr_admin_role;
CREATE ROLE hr_admin_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER CREATEDB;

DROP ROLE IF EXISTS sales_manager_role;
CREATE ROLE sales_manager_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER;

DROP ROLE IF EXISTS readonly_analyst_role;
CREATE ROLE readonly_analyst_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER;

DROP ROLE IF EXISTS audit_service_role;
CREATE ROLE audit_service_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER;

COMMIT;

-- ============================================================
-- SECTION 2: SCHEMA CREATION
-- ============================================================
BEGIN;

DROP SCHEMA IF EXISTS corporate;
CREATE SCHEMA corporate;

COMMIT;

-- ============================================================
-- SECTION 3: CORE ORGANIZATIONAL TABLES
-- ============================================================
BEGIN;

DROP TABLE IF EXISTS corporate.order_items;
DROP TABLE IF EXISTS corporate.orders;
DROP TABLE IF EXISTS corporate.employee_projects;
DROP TABLE IF EXISTS corporate.salaries;
DROP TABLE IF EXISTS corporate.audit_log;
DROP TABLE IF EXISTS corporate.employees;
DROP TABLE IF EXISTS corporate.projects;
DROP TABLE IF EXISTS corporate.products;
DROP TABLE IF EXISTS corporate.customers;
DROP TABLE IF EXISTS corporate.departments;

CREATE TABLE corporate.departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_code VARCHAR(20) NOT NULL UNIQUE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE corporate.employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES corporate.departments(department_id),
    job_title VARCHAR(150) NOT NULL DEFAULT 'Unassigned',
    is_manager BOOLEAN NOT NULL DEFAULT FALSE,
    employment_status VARCHAR(30) NOT NULL DEFAULT 'ACTIVE' CHECK (employment_status IN ('ACTIVE', 'ON_LEAVE', 'TERMINATED', 'RETIRED')),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE corporate.salaries (
    salary_id BIGSERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES corporate.employees(employee_id),
    base_amount NUMERIC(12,2) NOT NULL CHECK (base_amount > 0),
    bonus_amount NUMERIC(12,2) NOT NULL DEFAULT 0.00 CHECK (bonus_amount >= 0),
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    effective_from DATE NOT NULL DEFAULT CURRENT_DATE,
    effective_to DATE
);

CREATE TABLE corporate.projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    department_id INTEGER REFERENCES corporate.departments(department_id),
    budget NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (budget >= 0),
    start_date DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date DATE,
    project_status VARCHAR(30) NOT NULL DEFAULT 'PLANNED' CHECK (project_status IN ('PLANNED', 'IN_PROGRESS', 'COMPLETED', 'CANCELLED'))
);

CREATE TABLE corporate.employee_projects (
    employee_id INTEGER NOT NULL REFERENCES corporate.employees(employee_id),
    project_id INTEGER NOT NULL REFERENCES corporate.projects(project_id),
    role_on_project VARCHAR(100) NOT NULL DEFAULT 'Contributor',
    allocation_percentage NUMERIC(5,2) NOT NULL DEFAULT 100.00 CHECK (allocation_percentage BETWEEN 0 AND 100),
    assigned_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE corporate.audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    performed_by INTEGER REFERENCES corporate.employees(employee_id),
    action_type VARCHAR(50) NOT NULL,
    action_details TEXT,
    action_timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

COMMIT;

-- ============================================================
-- SECTION 4: SALES / COMMERCE TABLES
-- ============================================================
BEGIN;

CREATE TABLE corporate.customers (
    customer_id SERIAL PRIMARY KEY,
    full_name VARCHAR(200) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    registered_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    loyalty_points INTEGER NOT NULL DEFAULT 0 CHECK (loyalty_points >= 0)
);

CREATE TABLE corporate.products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(200) NOT NULL,
    sku_code VARCHAR(50) NOT NULL UNIQUE,
    unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0),
    stock_quantity INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE corporate.orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES corporate.customers(customer_id),
    order_status VARCHAR(30) NOT NULL DEFAULT 'PENDING' CHECK (order_status IN ('PENDING', 'CONFIRMED', 'SHIPPED', 'DELIVERED', 'CANCELLED')),
    order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (total_amount >= 0)
);

CREATE TABLE corporate.order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES corporate.orders(order_id),
    product_id INTEGER NOT NULL REFERENCES corporate.products(product_id),
    quantity INTEGER NOT NULL DEFAULT 1 CHECK (quantity > 0),
    unit_price_snapshot NUMERIC(10,2) NOT NULL CHECK (unit_price_snapshot >= 0),
    line_total NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (line_total >= 0)
);

COMMIT;

-- ============================================================
-- SECTION 5: ALTER TABLE STATEMENTS (AUTO COMMIT, NOT VIEWS)
-- ============================================================

ALTER TABLE corporate.employees
    ADD COLUMN middle_name VARCHAR(100);

ALTER TABLE corporate.employees
    ADD COLUMN supervisor_id INTEGER REFERENCES corporate.employees(employee_id);

ALTER TABLE corporate.customers
    ADD COLUMN preferred_contact_method VARCHAR(30) DEFAULT 'EMAIL';

ALTER TABLE corporate.orders
    ADD COLUMN shipping_address TEXT;

ALTER TABLE corporate.orders
    ADD CONSTRAINT fk_orders_customer_extended FOREIGN KEY (customer_id) REFERENCES corporate.customers(customer_id);

-- ============================================================
-- SECTION 6: PERMISSIONS MANAGEMENT
-- ============================================================
BEGIN;

GRANT USAGE ON SCHEMA corporate TO hr_admin_role, sales_manager_role, readonly_analyst_role, audit_service_role;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA corporate TO hr_admin_role;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA corporate TO hr_admin_role;

GRANT SELECT, INSERT, UPDATE ON corporate.customers TO sales_manager_role;
GRANT SELECT, INSERT, UPDATE ON corporate.orders TO sales_manager_role;
GRANT SELECT, INSERT, UPDATE ON corporate.order_items TO sales_manager_role;
GRANT SELECT ON corporate.products TO sales_manager_role;
GRANT USAGE, SELECT ON corporate.orders_order_id_seq TO sales_manager_role;
GRANT USAGE, SELECT ON corporate.order_items_order_item_id_seq TO sales_manager_role;

GRANT SELECT ON ALL TABLES IN SCHEMA corporate TO readonly_analyst_role;

GRANT SELECT, INSERT ON corporate.audit_log TO audit_service_role;
GRANT USAGE, SELECT ON corporate.audit_log_audit_id_seq TO audit_service_role;

REVOKE ALL ON corporate.salaries FROM readonly_analyst_role;
REVOKE ALL ON corporate.salaries FROM sales_manager_role;
REVOKE ALL ON corporate.salaries FROM audit_service_role;

REVOKE ALL ON corporate.employees FROM audit_service_role;

COMMIT;

-- ============================================================
-- SECTION 7: SUPPLEMENTAL AUDIT / REFERENCE TABLE
-- ============================================================
BEGIN;

DROP TABLE IF EXISTS corporate.system_settings;
CREATE TABLE corporate.system_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value TEXT NOT NULL,
    description TEXT,
    updated_by INTEGER REFERENCES corporate.employees(employee_id),
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO corporate.system_settings (setting_key, setting_value, description)
VALUES
    ('MAX_LOGIN_ATTEMPTS', '5', 'Maximum allowed failed login attempts before lockout'),
    ('DEFAULT_CURRENCY', 'USD', 'Default currency used across financial tables'),
    ('SESSION_TIMEOUT_MINUTES', '30', 'Idle session timeout duration in minutes');

COMMIT;

GRANT SELECT ON corporate.system_settings TO readonly_analyst_role, sales_manager_role;
GRANT ALL PRIVILEGES ON corporate.system_settings TO hr_admin_role;