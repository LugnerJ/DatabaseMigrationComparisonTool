-- ============================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates schemas, roles/users, multiple tables with relationships,
-- and configures granular permissions.
-- ============================================================

-- ------------------------------------------------------------
-- STEP 1: Clean up existing tables (children first) to avoid
-- dependency conflicts before recreating schemas and objects.
-- ------------------------------------------------------------
DROP TABLE IF EXISTS retail.order_items;
DROP TABLE IF EXISTS retail.orders;
DROP TABLE IF EXISTS retail.customers;
DROP TABLE IF EXISTS retail.products;
DROP TABLE IF EXISTS retail.categories;
DROP TABLE IF EXISTS corporate.employee_projects;
DROP TABLE IF EXISTS corporate.projects;
DROP TABLE IF EXISTS corporate.audit_log;
DROP TABLE IF EXISTS corporate.employees;
DROP TABLE IF EXISTS corporate.departments;

-- ------------------------------------------------------------
-- STEP 2: Drop existing schemas (now that they are empty) and
-- recreate them fresh.
-- ------------------------------------------------------------
DROP SCHEMA IF EXISTS corporate;
DROP SCHEMA IF EXISTS retail;

CREATE SCHEMA corporate;
CREATE SCHEMA retail;

-- ------------------------------------------------------------
-- STEP 3: Drop and recreate application roles/users.
-- ------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin;
DROP ROLE IF EXISTS hr_readonly;
DROP ROLE IF EXISTS sales_admin;
DROP ROLE IF EXISTS sales_readonly;
DROP ROLE IF EXISTS app_service_account;

CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE hr_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE sales_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE sales_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_service_account WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- STEP 4: Create core HR / Corporate tables.
-- ------------------------------------------------------------
CREATE TABLE corporate.departments (
    department_id       BIGSERIAL PRIMARY KEY,
    department_name      VARCHAR(150) NOT NULL,
    department_code      VARCHAR(20) NOT NULL UNIQUE,
    cost_center_number   VARCHAR(30),
    is_active            BOOLEAN NOT NULL DEFAULT TRUE,
    created_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE corporate.employees (
    employee_id          BIGSERIAL PRIMARY KEY,
    department_id        BIGINT,
    first_name           VARCHAR(100) NOT NULL,
    last_name            VARCHAR(100) NOT NULL,
    email_address         VARCHAR(255) NOT NULL UNIQUE,
    hire_date             DATE NOT NULL DEFAULT CURRENT_DATE,
    termination_date      DATE,
    annual_salary         NUMERIC(12,2) NOT NULL DEFAULT 0,
    employment_status     VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',
    manager_employee_id   BIGINT,
    created_at            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE corporate.projects (
    project_id           BIGSERIAL PRIMARY KEY,
    project_name          VARCHAR(200) NOT NULL,
    project_description   TEXT,
    department_id         BIGINT,
    start_date             DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date               DATE,
    budget_allocated       NUMERIC(14,2) NOT NULL DEFAULT 0,
    project_status         VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    created_at              TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE corporate.employee_projects (
    employee_project_id   BIGSERIAL PRIMARY KEY,
    employee_id            BIGINT NOT NULL,
    project_id             BIGINT NOT NULL,
    role_on_project         VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    allocation_percentage   NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    assigned_at              TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (employee_id, project_id)
);

CREATE TABLE corporate.audit_log (
    audit_log_id           BIGSERIAL PRIMARY KEY,
    table_name              VARCHAR(100) NOT NULL,
    operation_type           VARCHAR(20) NOT NULL,
    changed_by_employee_id    BIGINT,
    change_description        TEXT,
    changed_at                 TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 5: Create Retail / Sales tables.
-- ------------------------------------------------------------
CREATE TABLE retail.categories (
    category_id           BIGSERIAL PRIMARY KEY,
    category_name           VARCHAR(150) NOT NULL UNIQUE,
    parent_category_id      BIGINT,
    created_at                TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE retail.products (
    product_id             BIGSERIAL PRIMARY KEY,
    category_id              BIGINT,
    product_name              VARCHAR(200) NOT NULL,
    product_sku                VARCHAR(64) NOT NULL UNIQUE,
    unit_price                  NUMERIC(10,2) NOT NULL DEFAULT 0,
    quantity_in_stock            INTEGER NOT NULL DEFAULT 0,
    is_discontinued               BOOLEAN NOT NULL DEFAULT FALSE,
    created_at                     TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE retail.customers (
    customer_id              BIGSERIAL PRIMARY KEY,
    full_name                  VARCHAR(200) NOT NULL,
    email_address                VARCHAR(255) NOT NULL UNIQUE,
    phone_number                 VARCHAR(30),
    registration_date              DATE NOT NULL DEFAULT CURRENT_DATE,
    loyalty_points                  INTEGER NOT NULL DEFAULT 0,
    created_at                        TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE retail.orders (
    order_id                   BIGSERIAL PRIMARY KEY,
    customer_id                  BIGINT NOT NULL,
    order_date                     TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_status                     VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    total_amount                       NUMERIC(14,2) NOT NULL DEFAULT 0,
    shipping_address                     TEXT,
    created_at                             TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE retail.order_items (
    order_item_id                 BIGSERIAL PRIMARY KEY,
    order_id                        BIGINT NOT NULL,
    product_id                        BIGINT NOT NULL,
    quantity_ordered                    INTEGER NOT NULL DEFAULT 1,
    unit_price_at_order                    NUMERIC(10,2) NOT NULL DEFAULT 0,
    line_total                                NUMERIC(14,2) NOT NULL DEFAULT 0
);

-- ------------------------------------------------------------
-- STEP 6: Add foreign key constraints (autocommit, not on views).
-- ------------------------------------------------------------
ALTER TABLE corporate.employees
    ADD CONSTRAINT fk_employees_department FOREIGN KEY (department_id)
        REFERENCES corporate.departments (department_id);

ALTER TABLE corporate.employees
    ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_employee_id)
        REFERENCES corporate.employees (employee_id);

ALTER TABLE corporate.projects
    ADD CONSTRAINT fk_projects_department FOREIGN KEY (department_id)
        REFERENCES corporate.departments (department_id);

ALTER TABLE corporate.employee_projects
    ADD CONSTRAINT fk_emp_projects_employee FOREIGN KEY (employee_id)
        REFERENCES corporate.employees (employee_id);

ALTER TABLE corporate.employee_projects
    ADD CONSTRAINT fk_emp_projects_project FOREIGN KEY (project_id)
        REFERENCES corporate.projects (project_id);

ALTER TABLE corporate.audit_log
    ADD CONSTRAINT fk_audit_log_employee FOREIGN KEY (changed_by_employee_id)
        REFERENCES corporate.employees (employee_id);

ALTER TABLE retail.products
    ADD CONSTRAINT fk_products_category FOREIGN KEY (category_id)
        REFERENCES retail.categories (category_id);

ALTER TABLE retail.categories
    ADD CONSTRAINT fk_categories_parent FOREIGN KEY (parent_category_id)
        REFERENCES retail.categories (category_id);

ALTER TABLE retail.orders
    ADD CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id)
        REFERENCES retail.customers (customer_id);

ALTER TABLE retail.order_items
    ADD CONSTRAINT fk_order_items_order FOREIGN KEY (order_id)
        REFERENCES retail.orders (order_id);

ALTER TABLE retail.order_items
    ADD CONSTRAINT fk_order_items_product FOREIGN KEY (product_id)
        REFERENCES retail.products (product_id);

-- ------------------------------------------------------------
-- STEP 7: Grant schema usage privileges to roles.
-- ------------------------------------------------------------
GRANT USAGE ON SCHEMA corporate TO hr_admin, hr_readonly, app_service_account;
GRANT USAGE ON SCHEMA retail TO sales_admin, sales_readonly, app_service_account;

-- ------------------------------------------------------------
-- STEP 8: Grant table-level privileges for HR roles.
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA corporate TO hr_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA corporate TO hr_readonly;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corporate TO hr_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corporate TO hr_readonly;

-- ------------------------------------------------------------
-- STEP 9: Grant table-level privileges for Sales/Retail roles.
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA retail TO sales_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA retail TO sales_readonly;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA retail TO sales_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA retail TO sales_readonly;

-- ------------------------------------------------------------
-- STEP 10: Grant limited cross-schema access to the service account.
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE ON corporate.employees TO app_service_account;
GRANT SELECT, INSERT, UPDATE ON corporate.departments TO app_service_account;
GRANT SELECT, INSERT, UPDATE ON retail.orders TO app_service_account;
GRANT SELECT, INSERT, UPDATE ON retail.order_items TO app_service_account;
GRANT SELECT ON retail.products TO app_service_account;
GRANT SELECT ON retail.customers TO app_service_account;

-- ------------------------------------------------------------
-- STEP 11: Revoke write privileges from readonly roles explicitly.
-- ------------------------------------------------------------
REVOKE INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA corporate FROM hr_readonly;
REVOKE INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA retail FROM sales_readonly;