-- ============================================================
-- MIGRATION: Corporate HR & Sales Management System
-- Target: PostgreSQL 16
-- Description: Creates schema, tables, roles/users and grants
-- ============================================================

-- ------------------------------------------------------------
-- STEP 1: Clean up existing tables (drop in dependency order)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS corp.order_items;
DROP TABLE IF EXISTS corp.orders;
DROP TABLE IF EXISTS corp.products;
DROP TABLE IF EXISTS corp.categories;
DROP TABLE IF EXISTS corp.customers;
DROP TABLE IF EXISTS corp.employee_projects;
DROP TABLE IF EXISTS corp.audit_log;
DROP TABLE IF EXISTS corp.projects;
DROP TABLE IF EXISTS corp.employees;
DROP TABLE IF EXISTS corp.departments;

-- ------------------------------------------------------------
-- STEP 2: Clean up and recreate schema
-- ------------------------------------------------------------
DROP SCHEMA IF EXISTS corp;
CREATE SCHEMA corp;

-- ------------------------------------------------------------
-- STEP 3: Create core tables
-- ------------------------------------------------------------
CREATE TABLE corp.departments (
    department_id       BIGSERIAL PRIMARY KEY,
    department_name     VARCHAR(150) NOT NULL,
    department_code     VARCHAR(20) NOT NULL UNIQUE,
    location             VARCHAR(255),
    established_date    DATE DEFAULT CURRENT_DATE,
    is_active            BOOLEAN DEFAULT TRUE,
    created_at           TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at           TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE corp.employees (
    employee_id          BIGSERIAL PRIMARY KEY,
    first_name           VARCHAR(100) NOT NULL,
    last_name            VARCHAR(100) NOT NULL,
    email                 VARCHAR(255) NOT NULL UNIQUE,
    phone_number         VARCHAR(30),
    hire_date             DATE NOT NULL DEFAULT CURRENT_DATE,
    salary                NUMERIC(12,2) NOT NULL DEFAULT 0,
    department_id        BIGINT,
    manager_id            BIGINT,
    is_active             BOOLEAN DEFAULT TRUE,
    created_at            TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at            TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE corp.projects (
    project_id            BIGSERIAL PRIMARY KEY,
    project_name          VARCHAR(200) NOT NULL,
    project_code          VARCHAR(30) NOT NULL UNIQUE,
    start_date             DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date               DATE,
    budget                  NUMERIC(15,2) DEFAULT 0,
    department_id          BIGINT,
    status                  VARCHAR(50) DEFAULT 'PLANNED',
    created_at              TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE corp.employee_projects (
    employee_project_id     BIGSERIAL PRIMARY KEY,
    employee_id              BIGINT NOT NULL,
    project_id                BIGINT NOT NULL,
    role_on_project           VARCHAR(100),
    allocation_percentage     NUMERIC(5,2) DEFAULT 100.00,
    assigned_at                TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE corp.audit_log (
    audit_id                 BIGSERIAL PRIMARY KEY,
    table_name                VARCHAR(100) NOT NULL,
    operation_type             VARCHAR(20) NOT NULL,
    changed_by                 VARCHAR(100),
    changed_at                  TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_data                    TEXT,
    new_data                    TEXT
);

CREATE TABLE corp.customers (
    customer_id               BIGSERIAL PRIMARY KEY,
    customer_name              VARCHAR(200) NOT NULL,
    email                       VARCHAR(255) NOT NULL UNIQUE,
    phone_number                VARCHAR(30),
    address_line                VARCHAR(255),
    city                          VARCHAR(100),
    country                       VARCHAR(100),
    registered_at                 TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE corp.categories (
    category_id                 BIGSERIAL PRIMARY KEY,
    category_name                VARCHAR(150) NOT NULL UNIQUE,
    description                    TEXT
);

CREATE TABLE corp.products (
    product_id                   BIGSERIAL PRIMARY KEY,
    product_name                  VARCHAR(200) NOT NULL,
    category_id                    BIGINT,
    unit_price                      NUMERIC(10,2) NOT NULL DEFAULT 0,
    stock_quantity                   INTEGER NOT NULL DEFAULT 0,
    is_discontinued                   BOOLEAN DEFAULT FALSE,
    created_at                         TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE corp.orders (
    order_id                      BIGSERIAL PRIMARY KEY,
    customer_id                     BIGINT NOT NULL,
    employee_id                      BIGINT,
    order_date                        TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipped_date                       TIMESTAMP WITHOUT TIME ZONE,
    order_status                        VARCHAR(50) DEFAULT 'PENDING',
    total_amount                          NUMERIC(15,2) DEFAULT 0
);

CREATE TABLE corp.order_items (
    order_item_id                   BIGSERIAL PRIMARY KEY,
    order_id                          BIGINT NOT NULL,
    product_id                          BIGINT NOT NULL,
    quantity                              INTEGER NOT NULL DEFAULT 1,
    unit_price                             NUMERIC(10,2) NOT NULL DEFAULT 0,
    discount_percentage                     NUMERIC(5,2) DEFAULT 0
);

-- ------------------------------------------------------------
-- STEP 4: Foreign key relationships (ALTER TABLE, not views)
-- ------------------------------------------------------------
ALTER TABLE corp.employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES corp.departments (department_id);

ALTER TABLE corp.employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES corp.employees (employee_id);

ALTER TABLE corp.projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES corp.departments (department_id);

ALTER TABLE corp.employee_projects
    ADD CONSTRAINT fk_empproj_employee
    FOREIGN KEY (employee_id) REFERENCES corp.employees (employee_id);

ALTER TABLE corp.employee_projects
    ADD CONSTRAINT fk_empproj_project
    FOREIGN KEY (project_id) REFERENCES corp.projects (project_id);

ALTER TABLE corp.products
    ADD CONSTRAINT fk_products_category
    FOREIGN KEY (category_id) REFERENCES corp.categories (category_id);

ALTER TABLE corp.orders
    ADD CONSTRAINT fk_orders_customer
    FOREIGN KEY (customer_id) REFERENCES corp.customers (customer_id);

ALTER TABLE corp.orders
    ADD CONSTRAINT fk_orders_employee
    FOREIGN KEY (employee_id) REFERENCES corp.employees (employee_id);

ALTER TABLE corp.order_items
    ADD CONSTRAINT fk_orderitems_order
    FOREIGN KEY (order_id) REFERENCES corp.orders (order_id);

ALTER TABLE corp.order_items
    ADD CONSTRAINT fk_orderitems_product
    FOREIGN KEY (product_id) REFERENCES corp.products (product_id);

-- ------------------------------------------------------------
-- STEP 5: Roles and Users management
-- ------------------------------------------------------------
DROP ROLE IF EXISTS corp_admin;
DROP ROLE IF EXISTS corp_readonly;
DROP ROLE IF EXISTS corp_app_user;
DROP ROLE IF EXISTS corp_auditor;

CREATE ROLE corp_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER CREATEDB CREATEROLE;
CREATE ROLE corp_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE corp_app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE corp_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- STEP 6: Grant schema usage
-- ------------------------------------------------------------
GRANT USAGE ON SCHEMA corp TO corp_admin;
GRANT USAGE ON SCHEMA corp TO corp_readonly;
GRANT USAGE ON SCHEMA corp TO corp_app_user;
GRANT USAGE ON SCHEMA corp TO corp_auditor;

-- ------------------------------------------------------------
-- STEP 7: Grant table-level permissions
-- ------------------------------------------------------------
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA corp TO corp_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA corp TO corp_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA corp TO corp_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON corp.employees, corp.departments, corp.projects,
       corp.employee_projects, corp.customers, corp.orders,
       corp.order_items, corp.products, corp.categories
    TO corp_app_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corp TO corp_app_user;

GRANT SELECT ON corp.audit_log TO corp_auditor;
GRANT SELECT ON corp.employees TO corp_auditor;
GRANT SELECT ON corp.orders TO corp_auditor;
GRANT SELECT ON corp.order_items TO corp_auditor;

-- ------------------------------------------------------------
-- STEP 8: Revoke public defaults for safety
-- ------------------------------------------------------------
REVOKE ALL ON ALL TABLES IN SCHEMA corp FROM PUBLIC;
REVOKE ALL ON SCHEMA corp FROM PUBLIC;

-- ------------------------------------------------------------
-- STEP 9: Insert baseline seed data
-- ------------------------------------------------------------
INSERT INTO corp.departments (department_name, department_code, location)
VALUES
    ('Human Resources', 'HR001', 'Berlin'),
    ('Engineering', 'ENG001', 'Munich'),
    ('Sales', 'SAL001', 'Hamburg'),
    ('Finance', 'FIN001', 'Frankfurt');

INSERT INTO corp.categories (category_name, description)
VALUES
    ('Electronics', 'Electronic devices and accessories'),
    ('Furniture', 'Office and home furniture'),
    ('Software', 'Software licenses and subscriptions');

INSERT INTO corp.employees (first_name, last_name, email, department_id, salary)
VALUES
    ('Anna', 'Schmidt', 'anna.schmidt@corp.example.com', 1, 65000.00),
    ('Max', 'Mueller', 'max.mueller@corp.example.com', 2, 78000.00),
    ('Laura', 'Fischer', 'laura.fischer@corp.example.com', 3, 55000.00);

INSERT INTO corp.customers (customer_name, email, city, country)
VALUES
    ('Global Trading GmbH', 'contact@globaltrading.example.com', 'Berlin', 'Germany'),
    ('North Star Ltd', 'info@northstar.example.com', 'Hamburg', 'Germany');

INSERT INTO corp.products (product_name, category_id, unit_price, stock_quantity)
VALUES
    ('Laptop Pro 15', 1, 1499.99, 50),
    ('Office Chair Deluxe', 2, 249.50, 120),
    ('ERP Software License', 3, 999.00, 200);