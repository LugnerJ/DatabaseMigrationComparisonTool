-- ============================================================
-- COMPLEX MIGRATION: Corporate Management System
-- Creates schema objects, roles, and grants permissions
-- ============================================================

-- ------------------------------------------------------------
-- SECTION 1: DROP EXISTING OBJECTS (IF EXISTS) IN SAFE ORDER
-- ------------------------------------------------------------

DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS employee_projects CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

DROP ROLE IF EXISTS hr_admin_role;
DROP ROLE IF EXISTS sales_readonly_role;
DROP ROLE IF EXISTS app_service_account;
DROP ROLE IF EXISTS reporting_user;

-- ------------------------------------------------------------
-- SECTION 2: CREATE ROLES AND USERS WITH FIXED PASSWORD
-- ------------------------------------------------------------

CREATE ROLE hr_admin_role
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    CREATEDB
    NOSUPERUSER;

CREATE ROLE sales_readonly_role
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB;

CREATE ROLE app_service_account
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    CONNECTION LIMIT 20;

CREATE ROLE reporting_user
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB;

-- ------------------------------------------------------------
-- SECTION 3: CREATE CORE TABLES
-- ------------------------------------------------------------

CREATE TABLE departments (
    department_id       SERIAL PRIMARY KEY,
    department_name      VARCHAR(150) NOT NULL,
    department_code      VARCHAR(20) NOT NULL UNIQUE,
    location_city         VARCHAR(100),
    location_country      VARCHAR(100),
    annual_budget         NUMERIC(15,2) DEFAULT 0,
    is_active              BOOLEAN DEFAULT TRUE,
    created_at             TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at             TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id           SERIAL PRIMARY KEY,
    first_name             VARCHAR(100) NOT NULL,
    last_name              VARCHAR(100) NOT NULL,
    email_address          VARCHAR(255) NOT NULL UNIQUE,
    phone_number            VARCHAR(30),
    hire_date               DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title                VARCHAR(150),
    salary_amount            NUMERIC(12,2) NOT NULL DEFAULT 0,
    department_id            INTEGER,
    manager_id                INTEGER,
    is_active                  BOOLEAN DEFAULT TRUE,
    created_at                 TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at                 TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employee_department
        FOREIGN KEY (department_id)
        REFERENCES departments (department_id)
        ON DELETE RESTRICT,
    CONSTRAINT fk_employee_manager
        FOREIGN KEY (manager_id)
        REFERENCES employees (employee_id)
        ON DELETE RESTRICT
);

CREATE TABLE projects (
    project_id             SERIAL PRIMARY KEY,
    project_name             VARCHAR(200) NOT NULL,
    project_description       TEXT,
    start_date                 DATE NOT NULL,
    end_date                   DATE,
    budget_allocated             NUMERIC(15,2) DEFAULT 0,
    department_id                INTEGER,
    project_status                VARCHAR(50) DEFAULT 'PLANNING',
    created_at                     TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_project_department
        FOREIGN KEY (department_id)
        REFERENCES departments (department_id)
        ON DELETE RESTRICT
);

CREATE TABLE employee_projects (
    employee_project_id     SERIAL PRIMARY KEY,
    employee_id                INTEGER NOT NULL,
    project_id                  INTEGER NOT NULL,
    role_in_project               VARCHAR(100),
    hours_allocated                 NUMERIC(6,2) DEFAULT 0,
    assigned_at                       TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_ep_employee
        FOREIGN KEY (employee_id)
        REFERENCES employees (employee_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_ep_project
        FOREIGN KEY (project_id)
        REFERENCES projects (project_id)
        ON DELETE CASCADE,
    CONSTRAINT uq_employee_project UNIQUE (employee_id, project_id)
);

CREATE TABLE categories (
    category_id            SERIAL PRIMARY KEY,
    category_name             VARCHAR(150) NOT NULL UNIQUE,
    parent_category_id           INTEGER,
    description                    TEXT,
    created_at                      TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_category_parent
        FOREIGN KEY (parent_category_id)
        REFERENCES categories (category_id)
        ON DELETE RESTRICT
);

CREATE TABLE products (
    product_id              SERIAL PRIMARY KEY,
    product_name               VARCHAR(200) NOT NULL,
    sku_code                     VARCHAR(50) NOT NULL UNIQUE,
    category_id                    INTEGER,
    unit_price                       NUMERIC(10,2) NOT NULL DEFAULT 0,
    stock_quantity                     INTEGER NOT NULL DEFAULT 0,
    is_discontinued                      BOOLEAN DEFAULT FALSE,
    created_at                             TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at                               TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_product_category
        FOREIGN KEY (category_id)
        REFERENCES categories (category_id)
        ON DELETE RESTRICT
);

CREATE TABLE customers (
    customer_id               SERIAL PRIMARY KEY,
    full_name                    VARCHAR(200) NOT NULL,
    email_address                  VARCHAR(255) NOT NULL UNIQUE,
    phone_number                     VARCHAR(30),
    billing_address                    TEXT,
    shipping_address                     TEXT,
    customer_since                         DATE DEFAULT CURRENT_DATE,
    loyalty_points                           INTEGER DEFAULT 0,
    created_at                                 TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id                    SERIAL PRIMARY KEY,
    customer_id                    INTEGER NOT NULL,
    order_date                        DATE NOT NULL DEFAULT CURRENT_DATE,
    order_status                        VARCHAR(50) DEFAULT 'PENDING',
    total_amount                          NUMERIC(15,2) DEFAULT 0,
    shipping_cost                           NUMERIC(10,2) DEFAULT 0,
    created_at                                TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at                                  TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_order_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id)
        ON DELETE RESTRICT
);

CREATE TABLE order_items (
    order_item_id                 SERIAL PRIMARY KEY,
    order_id                          INTEGER NOT NULL,
    product_id                          INTEGER NOT NULL,
    quantity_ordered                       INTEGER NOT NULL DEFAULT 1,
    unit_price_at_order                       NUMERIC(10,2) NOT NULL,
    line_total                                  NUMERIC(15,2) NOT NULL DEFAULT 0,
    CONSTRAINT fk_orderitem_order
        FOREIGN KEY (order_id)
        REFERENCES orders (order_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_orderitem_product
        FOREIGN KEY (product_id)
        REFERENCES products (product_id)
        ON DELETE RESTRICT
);

CREATE TABLE audit_log (
    audit_id                        BIGSERIAL PRIMARY KEY,
    table_name                          VARCHAR(100) NOT NULL,
    operation_type                        VARCHAR(20) NOT NULL,
    changed_by                              VARCHAR(150),
    change_timestamp                          TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_data_snapshot                           TEXT,
    new_data_snapshot                             TEXT
);

-- ------------------------------------------------------------
-- SECTION 4: ALTER TABLE STATEMENTS (AUTOCOMMIT, NO CHECK CONSTRAINTS)
-- ------------------------------------------------------------

ALTER TABLE employees ADD COLUMN termination_date DATE;

ALTER TABLE products ADD COLUMN warehouse_location VARCHAR(100);

ALTER TABLE orders ADD COLUMN internal_notes TEXT;

-- ------------------------------------------------------------
-- SECTION 5: REVOKE DEFAULT PRIVILEGES BEFORE GRANTING NEW ONES
-- ------------------------------------------------------------

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM sales_readonly_role;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM app_service_account;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM reporting_user;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM hr_admin_role;

-- ------------------------------------------------------------
-- SECTION 6: GRANT SCHEMA-LEVEL PERMISSIONS
-- ------------------------------------------------------------

GRANT USAGE ON SCHEMA public TO hr_admin_role;
GRANT USAGE ON SCHEMA public TO sales_readonly_role;
GRANT USAGE ON SCHEMA public TO app_service_account;
GRANT USAGE ON SCHEMA public TO reporting_user;

-- ------------------------------------------------------------
-- SECTION 7: GRANT TABLE-LEVEL PERMISSIONS - HR ADMIN
-- ------------------------------------------------------------

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO hr_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO hr_admin_role;
GRANT SELECT ON audit_log TO hr_admin_role;
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO hr_admin_role;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO hr_admin_role;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO hr_admin_role;
GRANT USAGE, SELECT ON SEQUENCE employee_projects_employee_project_id_seq TO hr_admin_role;

-- ------------------------------------------------------------
-- SECTION 8: GRANT TABLE-LEVEL PERMISSIONS - SALES READONLY
-- ------------------------------------------------------------

GRANT SELECT ON customers TO sales_readonly_role;
GRANT SELECT ON orders TO sales_readonly_role;
GRANT SELECT ON order_items TO sales_readonly_role;
GRANT SELECT ON products TO sales_readonly_role;
GRANT SELECT ON categories TO sales_readonly_role;

-- ------------------------------------------------------------
-- SECTION 9: GRANT TABLE-LEVEL PERMISSIONS - APP SERVICE ACCOUNT
-- ------------------------------------------------------------

GRANT SELECT, INSERT, UPDATE ON customers TO app_service_account;
GRANT SELECT, INSERT, UPDATE ON orders TO app_service_account;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_service_account;
GRANT SELECT, INSERT, UPDATE ON products TO app_service_account;
GRANT SELECT, INSERT, UPDATE ON categories TO app_service_account;
GRANT INSERT ON audit_log TO app_service_account;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO app_service_account;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO app_service_account;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO app_service_account;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO app_service_account;
GRANT USAGE, SELECT ON SEQUENCE categories_category_id_seq TO app_service_account;
GRANT USAGE, SELECT ON SEQUENCE audit_log_audit_id_seq TO app_service_account;

-- ------------------------------------------------------------
-- SECTION 10: GRANT TABLE-LEVEL PERMISSIONS - REPORTING USER
-- ------------------------------------------------------------

GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON employee_projects TO reporting_user;
GRANT SELECT ON customers TO reporting_user;
GRANT SELECT ON orders TO reporting_user;
GRANT SELECT ON order_items TO reporting_user;
GRANT SELECT ON products TO reporting_user;
GRANT SELECT ON categories TO reporting_user;
GRANT SELECT ON audit_log TO reporting_user;

-- ------------------------------------------------------------
-- SECTION 11: CREATE INDEXES FOR PERFORMANCE
-- ------------------------------------------------------------

CREATE INDEX idx_employees_department_id ON employees (department_id);
CREATE INDEX idx_employees_manager_id ON employees (manager_id);
CREATE INDEX idx_projects_department_id ON projects (department_id);
CREATE INDEX idx_employee_projects_employee_id ON employee_projects (employee_id);
CREATE INDEX idx_employee_projects_project_id ON employee_projects (project_id);
CREATE INDEX idx_products_category_id ON products (category_id);
CREATE INDEX idx_orders_customer_id ON orders (customer_id);
CREATE INDEX idx_order_items_order_id ON order_items (order_id);
CREATE INDEX idx_order_items_product_id ON order_items (product_id);
CREATE INDEX idx_audit_log_table_name ON audit_log (table_name);
CREATE INDEX idx_audit_log_change_timestamp ON audit_log (change_timestamp);

-- ------------------------------------------------------------
-- SECTION 12: SEED SOME INITIAL DATA
-- ------------------------------------------------------------

INSERT INTO departments (department_name, department_code, location_city, location_country, annual_budget)
VALUES
    ('Human Resources', 'HR001', 'New York', 'USA', 500000.00),
    ('Engineering', 'ENG001', 'San Francisco', 'USA', 2500000.00),
    ('Sales', 'SAL001', 'Chicago', 'USA', 1200000.00),
    ('Marketing', 'MKT001', 'Austin', 'USA', 800000.00);

INSERT INTO categories (category_name, description)
VALUES
    ('Electronics', 'Electronic devices and gadgets'),
    ('Furniture', 'Office and home furniture'),
    ('Software Licenses', 'Digital software products');

INSERT INTO employees (first_name, last_name, email_address, hire_date, job_title, salary_amount, department_id)
VALUES
    ('Alice', 'Johnson', 'alice.johnson@example.com', '2020-01-15', 'HR Manager', 85000.00, 1),
    ('Bob', 'Smith', 'bob.smith@example.com', '2019-06-01', 'Senior Engineer', 110000.00, 2),
    ('Carol', 'Williams', 'carol.williams@example.com', '2021-03-10', 'Sales Lead', 95000.00, 3);