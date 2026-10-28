-- =========================================================
-- MIGRATION SCRIPT: Complex Multi-Table / Multi-User Setup
-- Target: PostgreSQL 16
-- =========================================================

-- =========================================================
-- SECTION 1: CLEAN UP TABLES (CHILD TABLES FIRST)
-- =========================================================
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;

COMMIT;

-- =========================================================
-- SECTION 2: CLEAN UP ROLES / USERS
-- =========================================================
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_readonly;

COMMIT;

-- =========================================================
-- SECTION 3: CREATE ROLES / USERS
-- =========================================================
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER;
CREATE ROLE app_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

COMMIT;

-- =========================================================
-- SECTION 4: CREATE CORE TABLES IN DEFAULT DATABASE
-- =========================================================
CREATE TABLE departments (
    department_id       SERIAL PRIMARY KEY,
    department_name     VARCHAR(150) NOT NULL,
    department_budget   NUMERIC(14,2) DEFAULT 0.00,
    created_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id          SERIAL PRIMARY KEY,
    first_name           VARCHAR(100) NOT NULL,
    last_name            VARCHAR(100) NOT NULL,
    email                VARCHAR(255) NOT NULL UNIQUE,
    hire_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    salary               NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    department_id        INTEGER,
    is_active            BOOLEAN NOT NULL DEFAULT TRUE,
    created_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id           SERIAL PRIMARY KEY,
    project_name         VARCHAR(200) NOT NULL,
    project_description  TEXT,
    start_date           DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date             DATE,
    project_status       VARCHAR(50) NOT NULL DEFAULT 'PLANNED',
    department_id         INTEGER
);

CREATE TABLE employee_projects (
    employee_id          INTEGER NOT NULL,
    project_id           INTEGER NOT NULL,
    role_on_project       VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    allocated_hours       NUMERIC(6,2) DEFAULT 0.00,
    assigned_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE audit_log (
    audit_id             BIGSERIAL PRIMARY KEY,
    table_name           VARCHAR(100) NOT NULL,
    operation_type        VARCHAR(20) NOT NULL,
    performed_by          VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    performed_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    change_details         TEXT
);

COMMIT;

-- =========================================================
-- SECTION 5: ADD FOREIGN KEY CONSTRAINTS (AUTOCOMMIT DDL)
-- =========================================================
ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id)
    REFERENCES departments (department_id)
    ON DELETE CASCADE;

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id)
    REFERENCES departments (department_id)
    ON DELETE CASCADE;

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_emp_projects_employee
    FOREIGN KEY (employee_id)
    REFERENCES employees (employee_id)
    ON DELETE CASCADE;

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_emp_projects_project
    FOREIGN KEY (project_id)
    REFERENCES projects (project_id)
    ON DELETE CASCADE;

COMMIT;

-- =========================================================
-- SECTION 6: CREATE A SECOND DATABASE (SEPARATE ADMIN STEP)
-- NOTE: Table creation for this database must be executed
-- in a separate connection to "company_sales_db" since a
-- single SQL session cannot switch databases mid-script.
-- =========================================================
DROP DATABASE IF EXISTS company_sales_db;

CREATE DATABASE company_sales_db;

COMMIT;

-- =========================================================
-- SECTION 6b: SALES-RELATED TABLES CREATED IN CURRENT SESSION
-- (Kept in the default database's public schema so that this
-- entire migration remains a single valid SQL script.)
-- =========================================================
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;

COMMIT;

CREATE TABLE customers (
    customer_id          SERIAL PRIMARY KEY,
    customer_name         VARCHAR(200) NOT NULL,
    customer_email        VARCHAR(255) NOT NULL UNIQUE,
    customer_phone        VARCHAR(50),
    registered_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id             SERIAL PRIMARY KEY,
    customer_id           INTEGER NOT NULL,
    order_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    order_status           VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    total_amount           NUMERIC(14,2) NOT NULL DEFAULT 0.00
);

CREATE TABLE order_items (
    order_item_id         BIGSERIAL PRIMARY KEY,
    order_id              INTEGER NOT NULL,
    product_name           VARCHAR(200) NOT NULL,
    quantity               INTEGER NOT NULL DEFAULT 1,
    unit_price              NUMERIC(12,2) NOT NULL DEFAULT 0.00
);

COMMIT;

ALTER TABLE orders
    ADD CONSTRAINT fk_orders_customer
    FOREIGN KEY (customer_id)
    REFERENCES customers (customer_id)
    ON DELETE CASCADE;

ALTER TABLE order_items
    ADD CONSTRAINT fk_order_items_order
    FOREIGN KEY (order_id)
    REFERENCES orders (order_id)
    ON DELETE CASCADE;

COMMIT;

-- =========================================================
-- SECTION 7: GRANT PERMISSIONS FOR SALES TABLES
-- =========================================================
GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_admin;

GRANT SELECT ON customers, orders, order_items TO app_readonly;
GRANT SELECT, INSERT, UPDATE ON customers, orders, order_items TO app_writer;
GRANT ALL PRIVILEGES ON customers, orders, order_items TO app_admin;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;

COMMIT;

-- =========================================================
-- SECTION 8: GRANT PERMISSIONS FOR CORE TABLES
-- =========================================================
GRANT SELECT ON departments, employees, projects, employee_projects, audit_log TO app_readonly;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments, employees, projects, employee_projects TO app_writer;
GRANT SELECT, INSERT ON audit_log TO app_writer;
GRANT ALL PRIVILEGES ON departments, employees, projects, employee_projects, audit_log TO app_admin;

COMMIT;

-- =========================================================
-- SECTION 9: SEED SOME BASE DATA
-- =========================================================
INSERT INTO departments (department_name, department_budget)
VALUES
    ('Engineering', 500000.00),
    ('Human Resources', 120000.00),
    ('Sales', 300000.00),
    ('Marketing', 200000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary)
VALUES
    ('Alice', 'Johnson', 'alice.johnson@example.com', 1, 95000.00),
    ('Bob', 'Smith', 'bob.smith@example.com', 1, 87000.00),
    ('Carol', 'Williams', 'carol.williams@example.com', 2, 65000.00),
    ('David', 'Brown', 'david.brown@example.com', 3, 72000.00);

INSERT INTO projects (project_name, project_description, department_id, project_status)
VALUES
    ('Platform Revamp', 'Modernize the core platform architecture', 1, 'IN_PROGRESS'),
    ('Recruitment Drive', 'Annual hiring initiative', 2, 'PLANNED'),
    ('Q3 Sales Push', 'Boost quarterly sales performance', 3, 'IN_PROGRESS');

INSERT INTO employee_projects (employee_id, project_id, role_on_project, allocated_hours)
VALUES
    (1, 1, 'LEAD', 120.00),
    (2, 1, 'CONTRIBUTOR', 80.00),
    (3, 2, 'COORDINATOR', 60.00),
    (4, 3, 'LEAD', 100.00);

COMMIT;