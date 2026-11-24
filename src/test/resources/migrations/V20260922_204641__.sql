-- ============================================================
-- MIGRATION: Corporate Operations Schema, Tables, Roles & Users
-- Target: PostgreSQL 16
-- ============================================================

-- ------------------------------------------------------------
-- STEP 1: Clean up existing tables (children first to respect FK order)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS corporate_ops.inventory_logs;
DROP TABLE IF EXISTS corporate_ops.order_items;
DROP TABLE IF EXISTS corporate_ops.orders;
DROP TABLE IF EXISTS corporate_ops.products;
DROP TABLE IF EXISTS corporate_ops.categories;
DROP TABLE IF EXISTS corporate_ops.suppliers;
DROP TABLE IF EXISTS corporate_ops.customers;
DROP TABLE IF EXISTS corporate_ops.employees;
DROP TABLE IF EXISTS corporate_ops.departments;

-- ------------------------------------------------------------
-- STEP 2: Clean up and recreate the schema
-- ------------------------------------------------------------
DROP SCHEMA IF EXISTS corporate_ops;
CREATE SCHEMA corporate_ops;

-- ------------------------------------------------------------
-- STEP 3: Clean up and recreate application roles
-- ------------------------------------------------------------
DROP ROLE IF EXISTS corporate_readonly_role;
DROP ROLE IF EXISTS corporate_readwrite_role;
DROP ROLE IF EXISTS corporate_admin_role;

CREATE ROLE corporate_readonly_role NOLOGIN;
CREATE ROLE corporate_readwrite_role NOLOGIN;
CREATE ROLE corporate_admin_role NOLOGIN;

-- ------------------------------------------------------------
-- STEP 4: Clean up and recreate service account users
-- ------------------------------------------------------------
DROP USER IF EXISTS hr_service_account;
DROP USER IF EXISTS inventory_service_account;
DROP USER IF EXISTS reporting_service_account;

CREATE USER hr_service_account WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER inventory_service_account WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_service_account WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT corporate_admin_role TO hr_service_account;
GRANT corporate_readwrite_role TO inventory_service_account;
GRANT corporate_readonly_role TO reporting_service_account;

-- ------------------------------------------------------------
-- STEP 5: Create the departments table
-- ------------------------------------------------------------
CREATE TABLE corporate_ops.departments (
    department_id       SERIAL PRIMARY KEY,
    department_name      VARCHAR(150) NOT NULL UNIQUE,
    department_budget    NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (department_budget >= 0),
    department_location  VARCHAR(200),
    created_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 6: Create the employees table (self-referencing manager)
-- ------------------------------------------------------------
CREATE TABLE corporate_ops.employees (
    employee_id          SERIAL PRIMARY KEY,
    first_name             VARCHAR(100) NOT NULL,
    last_name              VARCHAR(100) NOT NULL,
    email_address          VARCHAR(255) NOT NULL UNIQUE,
    department_id         INTEGER,
    manager_id             INTEGER,
    hire_date               DATE NOT NULL DEFAULT CURRENT_DATE,
    annual_salary          NUMERIC(12,2) NOT NULL CHECK (annual_salary >= 0),
    employment_status      VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',
    created_at              TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 7: Create the suppliers table
-- ------------------------------------------------------------
CREATE TABLE corporate_ops.suppliers (
    supplier_id           SERIAL PRIMARY KEY,
    supplier_name          VARCHAR(200) NOT NULL,
    contact_email           VARCHAR(255) NOT NULL,
    contact_phone           VARCHAR(50),
    supplier_address        VARCHAR(300),
    is_active                BOOLEAN NOT NULL DEFAULT TRUE,
    created_at               TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 8: Create the categories table
-- ------------------------------------------------------------
CREATE TABLE corporate_ops.categories (
    category_id            SERIAL PRIMARY KEY,
    category_name           VARCHAR(150) NOT NULL UNIQUE,
    category_description    TEXT,
    created_at               TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 9: Create the products table
-- ------------------------------------------------------------
CREATE TABLE corporate_ops.products (
    product_id              SERIAL PRIMARY KEY,
    product_name             VARCHAR(200) NOT NULL,
    category_id              INTEGER,
    supplier_id               INTEGER,
    unit_price                 NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0),
    stock_quantity             INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    product_description       TEXT,
    created_at                  TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                  TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 10: Create the customers table
-- ------------------------------------------------------------
CREATE TABLE corporate_ops.customers (
    customer_id              SERIAL PRIMARY KEY,
    first_name                 VARCHAR(100) NOT NULL,
    last_name                  VARCHAR(100) NOT NULL,
    email_address               VARCHAR(255) NOT NULL UNIQUE,
    phone_number                VARCHAR(50),
    registration_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    loyalty_points                INTEGER NOT NULL DEFAULT 0 CHECK (loyalty_points >= 0)
);

-- ------------------------------------------------------------
-- STEP 11: Create the orders table
-- ------------------------------------------------------------
CREATE TABLE corporate_ops.orders (
    order_id                  SERIAL PRIMARY KEY,
    customer_id                 INTEGER,
    employee_id                  INTEGER,
    order_date                    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_status                  VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    total_amount                   NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (total_amount >= 0)
);

-- ------------------------------------------------------------
-- STEP 12: Create the order_items table
-- ------------------------------------------------------------
CREATE TABLE corporate_ops.order_items (
    order_item_id               SERIAL PRIMARY KEY,
    order_id                      INTEGER,
    product_id                    INTEGER,
    item_quantity                  INTEGER NOT NULL CHECK (item_quantity > 0),
    item_unit_price                 NUMERIC(10,2) NOT NULL CHECK (item_unit_price >= 0)
);

-- ------------------------------------------------------------
-- STEP 13: Create the inventory_logs table
-- ------------------------------------------------------------
CREATE TABLE corporate_ops.inventory_logs (
    log_id                        SERIAL PRIMARY KEY,
    product_id                     INTEGER,
    change_quantity                  INTEGER NOT NULL,
    log_reason                        VARCHAR(255),
    log_date                           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 14: Add foreign key constraints (AUTOCOMMIT ALTER TABLE statements)
-- ------------------------------------------------------------
ALTER TABLE corporate_ops.employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES corporate_ops.departments (department_id);

ALTER TABLE corporate_ops.employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES corporate_ops.employees (employee_id);

ALTER TABLE corporate_ops.products
    ADD CONSTRAINT fk_products_category
    FOREIGN KEY (category_id) REFERENCES corporate_ops.categories (category_id);

ALTER TABLE corporate_ops.products
    ADD CONSTRAINT fk_products_supplier
    FOREIGN KEY (supplier_id) REFERENCES corporate_ops.suppliers (supplier_id);

ALTER TABLE corporate_ops.orders
    ADD CONSTRAINT fk_orders_customer
    FOREIGN KEY (customer_id) REFERENCES corporate_ops.customers (customer_id);

ALTER TABLE corporate_ops.orders
    ADD CONSTRAINT fk_orders_employee
    FOREIGN KEY (employee_id) REFERENCES corporate_ops.employees (employee_id);

ALTER TABLE corporate_ops.order_items
    ADD CONSTRAINT fk_order_items_order
    FOREIGN KEY (order_id) REFERENCES corporate_ops.orders (order_id);

ALTER TABLE corporate_ops.order_items
    ADD CONSTRAINT fk_order_items_product
    FOREIGN KEY (product_id) REFERENCES corporate_ops.products (product_id);

ALTER TABLE corporate_ops.inventory_logs
    ADD CONSTRAINT fk_inventory_logs_product
    FOREIGN KEY (product_id) REFERENCES corporate_ops.products (product_id);

-- ------------------------------------------------------------
-- STEP 15: Grant schema usage to roles
-- ------------------------------------------------------------
GRANT USAGE ON SCHEMA corporate_ops TO corporate_readonly_role;
GRANT USAGE ON SCHEMA corporate_ops TO corporate_readwrite_role;
GRANT USAGE ON SCHEMA corporate_ops TO corporate_admin_role;

-- ------------------------------------------------------------
-- STEP 16: Grant table-level privileges to readonly role
-- ------------------------------------------------------------
GRANT SELECT ON ALL TABLES IN SCHEMA corporate_ops TO corporate_readonly_role;

-- ------------------------------------------------------------
-- STEP 17: Grant table-level privileges to readwrite role
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA corporate_ops TO corporate_readwrite_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corporate_ops TO corporate_readwrite_role;

-- ------------------------------------------------------------
-- STEP 18: Grant full privileges to admin role
-- ------------------------------------------------------------
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA corporate_ops TO corporate_admin_role;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA corporate_ops TO corporate_admin_role;
GRANT CREATE ON SCHEMA corporate_ops TO corporate_admin_role;

-- ------------------------------------------------------------
-- STEP 19: Explicit grants to service account users
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE ON corporate_ops.employees TO hr_service_account;
GRANT SELECT, INSERT, UPDATE ON corporate_ops.departments TO hr_service_account;
GRANT SELECT, INSERT, UPDATE, DELETE ON corporate_ops.products TO inventory_service_account;
GRANT SELECT, INSERT, UPDATE, DELETE ON corporate_ops.inventory_logs TO inventory_service_account;
GRANT SELECT ON corporate_ops.orders TO reporting_service_account;
GRANT SELECT ON corporate_ops.order_items TO reporting_service_account;
GRANT SELECT ON corporate_ops.customers TO reporting_service_account;