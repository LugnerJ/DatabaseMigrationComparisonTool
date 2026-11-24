-- =========================================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates schemas, tables, roles/users and configures permissions
-- Idempotent: drops existing entities before creating them again
-- =========================================================================

-- -------------------------------------------------------------------------
-- 1. CLEAN UP EXISTING TABLES (reverse dependency order, no CASCADE)
-- -------------------------------------------------------------------------
DROP TABLE IF EXISTS sales.order_items;
DROP TABLE IF EXISTS sales.orders;
DROP TABLE IF EXISTS sales.customers;
DROP TABLE IF EXISTS sales.products;
DROP TABLE IF EXISTS sales.categories;
DROP TABLE IF EXISTS hr.employee_projects;
DROP TABLE IF EXISTS hr.projects;
DROP TABLE IF EXISTS hr.employees;
DROP TABLE IF EXISTS hr.departments;
DROP TABLE IF EXISTS audit.audit_log;

-- -------------------------------------------------------------------------
-- 2. CLEAN UP EXISTING SCHEMAS
-- -------------------------------------------------------------------------
DROP SCHEMA IF EXISTS hr;
DROP SCHEMA IF EXISTS sales;
DROP SCHEMA IF EXISTS audit;

-- -------------------------------------------------------------------------
-- 3. CLEAN UP EXISTING ROLES / USERS
-- -------------------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin_user;
DROP ROLE IF EXISTS sales_admin_user;
DROP ROLE IF EXISTS auditor_user;
DROP ROLE IF EXISTS app_readonly_user;
DROP ROLE IF EXISTS app_readwrite_user;
DROP ROLE IF EXISTS hr_admin_role;
DROP ROLE IF EXISTS sales_admin_role;
DROP ROLE IF EXISTS auditor_role;
DROP ROLE IF EXISTS app_readonly_role;
DROP ROLE IF EXISTS app_readwrite_role;

-- -------------------------------------------------------------------------
-- 4. CREATE SCHEMAS
-- -------------------------------------------------------------------------
CREATE SCHEMA hr;
CREATE SCHEMA sales;
CREATE SCHEMA audit;

-- -------------------------------------------------------------------------
-- 5. CREATE GROUP ROLES (NOLOGIN) FOR PERMISSION MANAGEMENT
-- -------------------------------------------------------------------------
CREATE ROLE hr_admin_role NOLOGIN;
CREATE ROLE sales_admin_role NOLOGIN;
CREATE ROLE auditor_role NOLOGIN;
CREATE ROLE app_readonly_role NOLOGIN;
CREATE ROLE app_readwrite_role NOLOGIN;

-- -------------------------------------------------------------------------
-- 6. CREATE LOGIN USERS AND ASSIGN THEM TO GROUP ROLES
-- -------------------------------------------------------------------------
CREATE ROLE hr_admin_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1' IN ROLE hr_admin_role;
CREATE ROLE sales_admin_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1' IN ROLE sales_admin_role;
CREATE ROLE auditor_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1' IN ROLE auditor_role;
CREATE ROLE app_readonly_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1' IN ROLE app_readonly_role;
CREATE ROLE app_readwrite_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1' IN ROLE app_readwrite_role;

-- -------------------------------------------------------------------------
-- 7. CREATE HR SCHEMA TABLES
-- -------------------------------------------------------------------------
CREATE TABLE hr.departments (
    department_id BIGINT NOT NULL,
    department_name VARCHAR(150) NOT NULL,
    department_code VARCHAR(20) NOT NULL,
    location_city VARCHAR(100),
    location_country VARCHAR(100),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE,
    CONSTRAINT pk_departments PRIMARY KEY (department_id),
    CONSTRAINT uq_departments_code UNIQUE (department_code)
);

CREATE TABLE hr.employees (
    employee_id BIGINT NOT NULL,
    department_id BIGINT,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL,
    salary NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    manager_id BIGINT,
    job_title VARCHAR(120),
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_employees PRIMARY KEY (employee_id),
    CONSTRAINT uq_employees_email UNIQUE (email)
);

CREATE TABLE hr.projects (
    project_id BIGINT NOT NULL,
    project_name VARCHAR(200) NOT NULL,
    department_id BIGINT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(14,2) DEFAULT 0.00,
    status VARCHAR(50) NOT NULL DEFAULT 'PLANNED',
    CONSTRAINT pk_projects PRIMARY KEY (project_id)
);

CREATE TABLE hr.employee_projects (
    employee_id BIGINT NOT NULL,
    project_id BIGINT NOT NULL,
    role_in_project VARCHAR(100),
    allocation_percentage NUMERIC(5,2) DEFAULT 100.00,
    assigned_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_employee_projects PRIMARY KEY (employee_id, project_id)
);

-- -------------------------------------------------------------------------
-- 8. CREATE SALES SCHEMA TABLES
-- -------------------------------------------------------------------------
CREATE TABLE sales.categories (
    category_id BIGINT NOT NULL,
    category_name VARCHAR(150) NOT NULL,
    parent_category_id BIGINT,
    description TEXT,
    CONSTRAINT pk_categories PRIMARY KEY (category_id)
);

CREATE TABLE sales.products (
    product_id BIGINT NOT NULL,
    category_id BIGINT,
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(64) NOT NULL,
    unit_price NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_products PRIMARY KEY (product_id),
    CONSTRAINT uq_products_sku UNIQUE (sku)
);

CREATE TABLE sales.customers (
    customer_id BIGINT NOT NULL,
    full_name VARCHAR(200) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone_number VARCHAR(30),
    billing_address TEXT,
    shipping_address TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_customers PRIMARY KEY (customer_id),
    CONSTRAINT uq_customers_email UNIQUE (email)
);

CREATE TABLE sales.orders (
    order_id BIGINT NOT NULL,
    customer_id BIGINT NOT NULL,
    order_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    shipped_at TIMESTAMP WITHOUT TIME ZONE,
    CONSTRAINT pk_orders PRIMARY KEY (order_id)
);

CREATE TABLE sales.order_items (
    order_item_id BIGINT NOT NULL,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    CONSTRAINT pk_order_items PRIMARY KEY (order_item_id)
);

-- -------------------------------------------------------------------------
-- 9. CREATE AUDIT SCHEMA TABLE
-- -------------------------------------------------------------------------
CREATE TABLE audit.audit_log (
    audit_id BIGINT NOT NULL,
    table_name VARCHAR(150) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    performed_by VARCHAR(150),
    performed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT,
    CONSTRAINT pk_audit_log PRIMARY KEY (audit_id)
);

-- -------------------------------------------------------------------------
-- 10. ADD FOREIGN KEY CONSTRAINTS (AUTOCOMMIT ALTER TABLE, NOT ON VIEWS)
-- -------------------------------------------------------------------------
ALTER TABLE hr.employees
    ADD CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES hr.departments (department_id);

ALTER TABLE hr.employees
    ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES hr.employees (employee_id);

ALTER TABLE hr.projects
    ADD CONSTRAINT fk_projects_department FOREIGN KEY (department_id) REFERENCES hr.departments (department_id);

ALTER TABLE hr.employee_projects
    ADD CONSTRAINT fk_emp_projects_employee FOREIGN KEY (employee_id) REFERENCES hr.employees (employee_id);

ALTER TABLE hr.employee_projects
    ADD CONSTRAINT fk_emp_projects_project FOREIGN KEY (project_id) REFERENCES hr.projects (project_id);

ALTER TABLE sales.categories
    ADD CONSTRAINT fk_categories_parent FOREIGN KEY (parent_category_id) REFERENCES sales.categories (category_id);

ALTER TABLE sales.products
    ADD CONSTRAINT fk_products_category FOREIGN KEY (category_id) REFERENCES sales.categories (category_id);

ALTER TABLE sales.orders
    ADD CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES sales.customers (customer_id);

ALTER TABLE sales.order_items
    ADD CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES sales.orders (order_id);

ALTER TABLE sales.order_items
    ADD CONSTRAINT fk_order_items_product FOREIGN KEY (product_id) REFERENCES sales.products (product_id);

-- -------------------------------------------------------------------------
-- 11. GRANT SCHEMA USAGE TO GROUP ROLES
-- -------------------------------------------------------------------------
GRANT USAGE ON SCHEMA hr TO hr_admin_role;
GRANT USAGE ON SCHEMA hr TO app_readonly_role;
GRANT USAGE ON SCHEMA hr TO app_readwrite_role;

GRANT USAGE ON SCHEMA sales TO sales_admin_role;
GRANT USAGE ON SCHEMA sales TO app_readonly_role;
GRANT USAGE ON SCHEMA sales TO app_readwrite_role;

GRANT USAGE ON SCHEMA audit TO auditor_role;

-- -------------------------------------------------------------------------
-- 12. GRANT TABLE-LEVEL PERMISSIONS FOR HR SCHEMA
-- -------------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON hr.departments TO hr_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON hr.employees TO hr_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON hr.projects TO hr_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON hr.employee_projects TO hr_admin_role;

GRANT SELECT ON hr.departments TO app_readonly_role;
GRANT SELECT ON hr.employees TO app_readonly_role;
GRANT SELECT ON hr.projects TO app_readonly_role;
GRANT SELECT ON hr.employee_projects TO app_readonly_role;

GRANT SELECT, INSERT, UPDATE ON hr.departments TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON hr.employees TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON hr.projects TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON hr.employee_projects TO app_readwrite_role;

-- -------------------------------------------------------------------------
-- 13. GRANT TABLE-LEVEL PERMISSIONS FOR SALES SCHEMA
-- -------------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON sales.categories TO sales_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON sales.products TO sales_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON sales.customers TO sales_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON sales.orders TO sales_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON sales.order_items TO sales_admin_role;

GRANT SELECT ON sales.categories TO app_readonly_role;
GRANT SELECT ON sales.products TO app_readonly_role;
GRANT SELECT ON sales.customers TO app_readonly_role;
GRANT SELECT ON sales.orders TO app_readonly_role;
GRANT SELECT ON sales.order_items TO app_readonly_role;

GRANT SELECT, INSERT, UPDATE ON sales.categories TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON sales.products TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON sales.customers TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON sales.orders TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON sales.order_items TO app_readwrite_role;

-- -------------------------------------------------------------------------
-- 14. GRANT AUDIT TABLE PERMISSIONS
-- -------------------------------------------------------------------------
GRANT SELECT ON audit.audit_log TO auditor_role;
GRANT SELECT, INSERT ON audit.audit_log TO hr_admin_role;
GRANT SELECT, INSERT ON audit.audit_log TO sales_admin_role;

-- -------------------------------------------------------------------------
-- 15. REVOKE PUBLIC PERMISSIONS FOR SECURITY HARDENING
-- -------------------------------------------------------------------------
REVOKE ALL ON hr.departments FROM PUBLIC;
REVOKE ALL ON hr.employees FROM PUBLIC;
REVOKE ALL ON hr.projects FROM PUBLIC;
REVOKE ALL ON hr.employee_projects FROM PUBLIC;
REVOKE ALL ON sales.categories FROM PUBLIC;
REVOKE ALL ON sales.products FROM PUBLIC;
REVOKE ALL ON sales.customers FROM PUBLIC;
REVOKE ALL ON sales.orders FROM PUBLIC;
REVOKE ALL ON sales.order_items FROM PUBLIC;
REVOKE ALL ON audit.audit_log FROM PUBLIC;