-- ==========================================================
-- COMPLEX MULTI-STEP POSTGRESQL 16 MIGRATION SCRIPT
-- Creates roles, databases, tables, constraints and permissions
-- ==========================================================

-- ----------------------------------------------------------
-- STEP 1: ROLES / USERS MANAGEMENT
-- ----------------------------------------------------------
BEGIN;

DROP ROLE IF EXISTS app_read_only;
CREATE ROLE app_read_only WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_read_write;
CREATE ROLE app_read_write WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_admin;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER;

DROP ROLE IF EXISTS reporting_service;
CREATE ROLE reporting_service WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

COMMIT;

-- ----------------------------------------------------------
-- STEP 2: PRIMARY SCHEMA TABLES (public schema)
-- ----------------------------------------------------------
BEGIN;

DROP TABLE IF EXISTS employee_audit_log CASCADE;
DROP TABLE IF EXISTS project_tasks CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

CREATE TABLE departments (
    department_id       SERIAL PRIMARY KEY,
    department_name     VARCHAR(150) NOT NULL,
    department_budget   NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    is_active            BOOLEAN NOT NULL DEFAULT TRUE,
    created_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE employees (
    employee_id          SERIAL PRIMARY KEY,
    first_name           VARCHAR(100) NOT NULL,
    last_name            VARCHAR(100) NOT NULL,
    email_address        VARCHAR(255) NOT NULL UNIQUE,
    hire_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    salary               NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    department_id        INTEGER,
    manager_id            INTEGER,
    employment_status    VARCHAR(50) NOT NULL DEFAULT 'ACTIVE',
    created_at            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE projects (
    project_id            SERIAL PRIMARY KEY,
    project_name          VARCHAR(200) NOT NULL,
    project_description   TEXT,
    start_date             DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date                DATE,
    lead_employee_id       INTEGER,
    department_id           INTEGER,
    total_budget            NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    created_at               TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE project_tasks (
    task_id                 SERIAL PRIMARY KEY,
    project_id              INTEGER,
    task_title               VARCHAR(255) NOT NULL,
    task_details              TEXT,
    assigned_employee_id      INTEGER,
    task_priority               INTEGER NOT NULL DEFAULT 3,
    task_status                  VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    due_date                       DATE,
    created_at                      TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE employee_audit_log (
    audit_id                 BIGSERIAL PRIMARY KEY,
    employee_id               INTEGER,
    changed_field              VARCHAR(100) NOT NULL,
    old_value                    TEXT,
    new_value                    TEXT,
    changed_by                    VARCHAR(150) NOT NULL DEFAULT CURRENT_USER,
    changed_at                     TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

COMMIT;

-- ----------------------------------------------------------
-- STEP 3: FOREIGN KEY CONSTRAINTS (ALTER TABLE, AUTOCOMMIT)
-- ----------------------------------------------------------

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES employees (employee_id);

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_lead_employee
    FOREIGN KEY (lead_employee_id) REFERENCES employees (employee_id);

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE project_tasks
    ADD CONSTRAINT fk_tasks_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

ALTER TABLE project_tasks
    ADD CONSTRAINT fk_tasks_assigned_employee
    FOREIGN KEY (assigned_employee_id) REFERENCES employees (employee_id);

ALTER TABLE employee_audit_log
    ADD CONSTRAINT fk_audit_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

-- ----------------------------------------------------------
-- STEP 4: PERMISSIONS ON PRIMARY SCHEMA
-- ----------------------------------------------------------
BEGIN;

REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON projects FROM PUBLIC;
REVOKE ALL ON project_tasks FROM PUBLIC;
REVOKE ALL ON employee_audit_log FROM PUBLIC;

GRANT SELECT ON departments, employees, projects, project_tasks, employee_audit_log TO app_read_only;
GRANT SELECT ON departments, employees, projects, project_tasks TO reporting_service;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_read_write;
GRANT SELECT, INSERT ON employee_audit_log TO app_read_write;

GRANT ALL PRIVILEGES ON departments TO app_admin;
GRANT ALL PRIVILEGES ON employees TO app_admin;
GRANT ALL PRIVILEGES ON projects TO app_admin;
GRANT ALL PRIVILEGES ON project_tasks TO app_admin;
GRANT ALL PRIVILEGES ON employee_audit_log TO app_admin;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_read_write;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;

COMMIT;

-- ----------------------------------------------------------
-- STEP 5: CREATE NEW DATABASE FOR ANALYTICS WORKLOADS
-- ----------------------------------------------------------

DROP DATABASE IF EXISTS analytics_warehouse;
CREATE DATABASE analytics_warehouse OWNER app_admin;

-- ----------------------------------------------------------
-- STEP 6: ANALYTICS TABLES (executed within current session/database context)
-- ----------------------------------------------------------
BEGIN;

DROP TABLE IF EXISTS sales_fact CASCADE;
DROP TABLE IF EXISTS product_dimension CASCADE;
DROP TABLE IF EXISTS customer_dimension CASCADE;
DROP TABLE IF EXISTS time_dimension CASCADE;

CREATE TABLE time_dimension (
    time_id            SERIAL PRIMARY KEY,
    full_date           DATE NOT NULL,
    day_of_week          VARCHAR(20) NOT NULL,
    month_number          INTEGER NOT NULL,
    quarter_number          INTEGER NOT NULL,
    year_number               INTEGER NOT NULL
);

CREATE TABLE customer_dimension (
    customer_id           SERIAL PRIMARY KEY,
    customer_name           VARCHAR(200) NOT NULL,
    customer_segment          VARCHAR(100) NOT NULL DEFAULT 'RETAIL',
    customer_region             VARCHAR(100),
    signup_date                   DATE NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE product_dimension (
    product_id             SERIAL PRIMARY KEY,
    product_name             VARCHAR(200) NOT NULL,
    product_category            VARCHAR(150) NOT NULL,
    unit_price                     NUMERIC(10,2) NOT NULL DEFAULT 0.00
);

CREATE TABLE sales_fact (
    sale_id                  BIGSERIAL PRIMARY KEY,
    time_id                    INTEGER NOT NULL,
    customer_id                  INTEGER NOT NULL,
    product_id                     INTEGER NOT NULL,
    quantity_sold                     INTEGER NOT NULL DEFAULT 1,
    total_amount                        NUMERIC(14,2) NOT NULL DEFAULT 0.00
);

COMMIT;

ALTER TABLE sales_fact
    ADD CONSTRAINT fk_sales_time
    FOREIGN KEY (time_id) REFERENCES time_dimension (time_id);

ALTER TABLE sales_fact
    ADD CONSTRAINT fk_sales_customer
    FOREIGN KEY (customer_id) REFERENCES customer_dimension (customer_id);

ALTER TABLE sales_fact
    ADD CONSTRAINT fk_sales_product
    FOREIGN KEY (product_id) REFERENCES product_dimension (product_id);

BEGIN;

REVOKE ALL ON time_dimension, customer_dimension, product_dimension, sales_fact FROM PUBLIC;

GRANT SELECT ON time_dimension, customer_dimension, product_dimension, sales_fact TO reporting_service;
GRANT SELECT, INSERT, UPDATE ON time_dimension, customer_dimension, product_dimension, sales_fact TO app_read_write;
GRANT ALL PRIVILEGES ON time_dimension, customer_dimension, product_dimension, sales_fact TO app_admin;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_read_write;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO reporting_service;

COMMIT;