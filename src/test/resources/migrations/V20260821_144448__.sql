-- ============================================================
-- COMPLEX MULTI-TABLE MIGRATION WITH ROLES AND PERMISSIONS
-- ============================================================

DROP DATABASE IF EXISTS corporate_analytics;
CREATE DATABASE corporate_analytics;

-- ============================================================
-- CLEAN UP EXISTING OBJECTS (CHILD TABLES FIRST)
-- ============================================================
BEGIN;

DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

COMMIT;

-- ============================================================
-- CORE ORGANIZATIONAL TABLES
-- ============================================================
BEGIN;

CREATE TABLE departments (
    department_id   SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location        VARCHAR(150),
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id     SERIAL PRIMARY KEY,
    first_name      VARCHAR(80) NOT NULL,
    last_name       VARCHAR(80) NOT NULL,
    email           VARCHAR(150) UNIQUE NOT NULL,
    hire_date       DATE NOT NULL DEFAULT CURRENT_DATE,
    salary          NUMERIC(12,2) NOT NULL DEFAULT 0,
    department_id   INTEGER,
    manager_id      INTEGER
);

COMMIT;

-- ============================================================
-- PROJECT MANAGEMENT TABLES
-- ============================================================
BEGIN;

CREATE TABLE projects (
    project_id      SERIAL PRIMARY KEY,
    project_name    VARCHAR(150) NOT NULL,
    start_date      DATE,
    end_date        DATE,
    budget          NUMERIC(14,2) DEFAULT 0,
    department_id   INTEGER
);

CREATE TABLE employee_projects (
    employee_id      INTEGER NOT NULL,
    project_id       INTEGER NOT NULL,
    role_in_project  VARCHAR(100),
    assigned_date    DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE tasks (
    task_id       SERIAL PRIMARY KEY,
    project_id    INTEGER,
    task_name     VARCHAR(200) NOT NULL,
    status        VARCHAR(50) DEFAULT 'PENDING',
    due_date      DATE,
    assigned_to   INTEGER
);

COMMIT;

-- ============================================================
-- SALES / CUSTOMER TABLES
-- ============================================================
BEGIN;

CREATE TABLE customers (
    customer_id     SERIAL PRIMARY KEY,
    company_name    VARCHAR(150) NOT NULL,
    contact_name    VARCHAR(100),
    contact_email   VARCHAR(150),
    phone           VARCHAR(30)
);

CREATE TABLE orders (
    order_id        SERIAL PRIMARY KEY,
    customer_id     INTEGER,
    order_date      DATE DEFAULT CURRENT_DATE,
    total_amount    NUMERIC(14,2) DEFAULT 0,
    status          VARCHAR(50) DEFAULT 'OPEN'
);

CREATE TABLE order_items (
    order_item_id   SERIAL PRIMARY KEY,
    order_id        INTEGER,
    product_name    VARCHAR(150) NOT NULL,
    quantity        INTEGER NOT NULL DEFAULT 1,
    unit_price      NUMERIC(12,2) NOT NULL DEFAULT 0
);

COMMIT;

-- ============================================================
-- AUDIT TABLE
-- ============================================================
BEGIN;

CREATE TABLE audit_log (
    log_id       BIGSERIAL PRIMARY KEY,
    table_name   VARCHAR(100) NOT NULL,
    operation    VARCHAR(20) NOT NULL,
    changed_by   VARCHAR(100),
    changed_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_data     TEXT,
    new_data     TEXT
);

COMMIT;

-- ============================================================
-- FOREIGN KEY CONSTRAINTS (AUTOCOMMIT, STANDALONE STATEMENTS)
-- ============================================================
ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES employees (employee_id);

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_empproj_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_empproj_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

ALTER TABLE tasks
    ADD CONSTRAINT fk_tasks_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

ALTER TABLE tasks
    ADD CONSTRAINT fk_tasks_employee
    FOREIGN KEY (assigned_to) REFERENCES employees (employee_id);

ALTER TABLE orders
    ADD CONSTRAINT fk_orders_customer
    FOREIGN KEY (customer_id) REFERENCES customers (customer_id);

ALTER TABLE order_items
    ADD CONSTRAINT fk_orderitems_order
    FOREIGN KEY (order_id) REFERENCES orders (order_id);

-- ============================================================
-- ROLE / USER MANAGEMENT
-- ============================================================
DROP ROLE IF EXISTS app_admin;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER;

DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readwrite;
CREATE ROLE app_readwrite WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_manager;
CREATE ROLE hr_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ============================================================
-- PERMISSIONS
-- ============================================================
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_readwrite;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite;

REVOKE ALL ON employees FROM app_readonly;
GRANT SELECT (employee_id, first_name, last_name, department_id) ON employees TO app_readonly;

GRANT SELECT, UPDATE ON employees TO hr_manager;
GRANT SELECT, UPDATE ON departments TO hr_manager;
GRANT SELECT ON projects TO hr_manager;
REVOKE DELETE ON departments FROM hr_manager;
REVOKE DELETE ON employees FROM hr_manager;

GRANT SELECT, INSERT, UPDATE ON audit_log TO app_admin;
REVOKE INSERT, UPDATE, DELETE ON audit_log FROM app_readwrite;
GRANT SELECT ON audit_log TO app_readonly;