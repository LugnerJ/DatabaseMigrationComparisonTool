-- ============================================================
-- MIGRATION: Corporate Management System - Full Schema Setup
-- ============================================================

-- ----------------------------------------
-- SECTION 1: ROLE / USER MANAGEMENT
-- ----------------------------------------
DROP ROLE IF EXISTS hr_admin_role;
DROP ROLE IF EXISTS sales_readonly_role;
DROP ROLE IF EXISTS finance_readwrite_role;
DROP ROLE IF EXISTS app_super_admin;
DROP ROLE IF EXISTS auditor_role;

CREATE ROLE hr_admin_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE CONNECTION LIMIT 20;
CREATE ROLE sales_readonly_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE CONNECTION LIMIT 50;
CREATE ROLE finance_readwrite_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE CONNECTION LIMIT 30;
CREATE ROLE app_super_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER CREATEDB CREATEROLE CONNECTION LIMIT 5;
CREATE ROLE auditor_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE CONNECTION LIMIT 10;

-- ----------------------------------------
-- SECTION 2: SCHEMA SETUP
-- ----------------------------------------
DROP SCHEMA IF EXISTS corporate_management CASCADE;
CREATE SCHEMA corporate_management;

-- ----------------------------------------
-- SECTION 3: TABLE DEFINITIONS
-- ----------------------------------------

DROP TABLE IF EXISTS corporate_management.departments CASCADE;
CREATE TABLE corporate_management.departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_budget NUMERIC(15,2) DEFAULT 0.00,
    department_location VARCHAR(200),
    department_description TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS corporate_management.employees CASCADE;
CREATE TABLE corporate_management.employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    department_id INTEGER,
    manager_id INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES corporate_management.departments(department_id) ON DELETE CASCADE,
    CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES corporate_management.employees(employee_id) ON DELETE CASCADE
);

DROP TABLE IF EXISTS corporate_management.categories CASCADE;
CREATE TABLE corporate_management.categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL UNIQUE,
    category_description TEXT,
    parent_category_id INTEGER,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_categories_parent FOREIGN KEY (parent_category_id) REFERENCES corporate_management.categories(category_id) ON DELETE CASCADE
);

DROP TABLE IF EXISTS corporate_management.products CASCADE;
CREATE TABLE corporate_management.products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    product_sku VARCHAR(64) NOT NULL UNIQUE,
    product_description TEXT,
    unit_price NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    category_id INTEGER,
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_products_category FOREIGN KEY (category_id) REFERENCES corporate_management.categories(category_id) ON DELETE CASCADE
);

DROP TABLE IF EXISTS corporate_management.customers CASCADE;
CREATE TABLE corporate_management.customers (
    customer_id SERIAL PRIMARY KEY,
    full_name VARCHAR(200) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    shipping_address VARCHAR(500),
    billing_address VARCHAR(500),
    loyalty_points INTEGER DEFAULT 0,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS corporate_management.orders CASCADE;
CREATE TABLE corporate_management.orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    employee_id INTEGER,
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    order_total NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES corporate_management.customers(customer_id) ON DELETE CASCADE,
    CONSTRAINT fk_orders_employee FOREIGN KEY (employee_id) REFERENCES corporate_management.employees(employee_id) ON DELETE CASCADE
);

DROP TABLE IF EXISTS corporate_management.order_items CASCADE;
CREATE TABLE corporate_management.order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price_at_order NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    discount_percentage NUMERIC(5,2) DEFAULT 0.00,
    CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES corporate_management.orders(order_id) ON DELETE CASCADE,
    CONSTRAINT fk_order_items_product FOREIGN KEY (product_id) REFERENCES corporate_management.products(product_id) ON DELETE CASCADE
);

DROP TABLE IF EXISTS corporate_management.audit_log CASCADE;
CREATE TABLE corporate_management.audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    changed_by_user VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values TEXT,
    new_values TEXT
);

-- ----------------------------------------
-- SECTION 4: ADDITIONAL COLUMN ADJUSTMENTS
-- ----------------------------------------
ALTER TABLE corporate_management.employees ADD COLUMN job_title VARCHAR(150) DEFAULT 'Unassigned';
ALTER TABLE corporate_management.products ADD COLUMN warehouse_location VARCHAR(100);
ALTER TABLE corporate_management.customers ADD COLUMN preferred_contact_method VARCHAR(50) DEFAULT 'EMAIL';
ALTER TABLE corporate_management.orders ADD COLUMN notes TEXT;

-- ----------------------------------------
-- SECTION 5: PERMISSION MANAGEMENT
-- ----------------------------------------
GRANT USAGE ON SCHEMA corporate_management TO hr_admin_role, sales_readonly_role, finance_readwrite_role, auditor_role;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA corporate_management TO hr_admin_role;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA corporate_management TO hr_admin_role;

GRANT SELECT ON ALL TABLES IN SCHEMA corporate_management TO sales_readonly_role;
GRANT SELECT ON ALL TABLES IN SCHEMA corporate_management TO auditor_role;

GRANT SELECT, INSERT, UPDATE ON corporate_management.orders TO finance_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON corporate_management.order_items TO finance_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON corporate_management.customers TO finance_readwrite_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corporate_management TO finance_readwrite_role;

REVOKE ALL ON corporate_management.employees FROM sales_readonly_role;
REVOKE ALL ON corporate_management.audit_log FROM sales_readonly_role;
REVOKE ALL ON corporate_management.audit_log FROM finance_readwrite_role;

GRANT SELECT ON corporate_management.departments TO sales_readonly_role;
GRANT SELECT ON corporate_management.categories TO sales_readonly_role;
GRANT SELECT ON corporate_management.products TO sales_readonly_role;

GRANT INSERT, SELECT ON corporate_management.audit_log TO hr_admin_role, finance_readwrite_role, auditor_role;

ALTER DEFAULT PRIVILEGES FOR ROLE app_super_admin IN SCHEMA corporate_management GRANT SELECT ON TABLES TO auditor_role;

-- ----------------------------------------
-- SECTION 6: FINAL OWNERSHIP ASSIGNMENTS
-- ----------------------------------------
ALTER TABLE corporate_management.departments OWNER TO app_super_admin;
ALTER TABLE corporate_management.employees OWNER TO app_super_admin;
ALTER TABLE corporate_management.categories OWNER TO app_super_admin;
ALTER TABLE corporate_management.products OWNER TO app_super_admin;
ALTER TABLE corporate_management.customers OWNER TO app_super_admin;
ALTER TABLE corporate_management.orders OWNER TO app_super_admin;
ALTER TABLE corporate_management.order_items OWNER TO app_super_admin;
ALTER TABLE corporate_management.audit_log OWNER TO app_super_admin;