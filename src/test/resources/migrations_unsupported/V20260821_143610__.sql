-- =====================================================================
-- COMPLEX MULTI-DATABASE MIGRATION SCRIPT
-- Target: PostgreSQL 16
-- =====================================================================

-- ---------------------------------------------------------------------
-- 1. CREATE A SECONDARY ANALYTICS DATABASE
-- ---------------------------------------------------------------------
DROP DATABASE IF EXISTS analytics_db;
CREATE DATABASE analytics_db;

-- ---------------------------------------------------------------------
-- 2. ROLES / USERS MANAGEMENT (idempotent: drop then create)
-- ---------------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin;
CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

DROP ROLE IF EXISTS hr_readonly;
CREATE ROLE hr_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_readwrite;
CREATE ROLE hr_readwrite WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS analytics_service;
CREATE ROLE analytics_service WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ---------------------------------------------------------------------
-- 3. SCHEMA CREATION IN MAIN DATABASE
-- ---------------------------------------------------------------------
DROP SCHEMA IF EXISTS hr_core CASCADE;
CREATE SCHEMA hr_core;

-- ---------------------------------------------------------------------
-- 4. CORE TABLES: DEPARTMENTS
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS hr_core.departments;
CREATE TABLE hr_core.departments (
    department_id       BIGINT PRIMARY KEY,
    department_name     VARCHAR(150) NOT NULL,
    department_code     VARCHAR(20)  NOT NULL,
    location_city        VARCHAR(100),
    location_country     VARCHAR(100),
    budget_amount        NUMERIC(14,2) DEFAULT 0,
    created_at           TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at           TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- ---------------------------------------------------------------------
-- 5. CORE TABLES: EMPLOYEES
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS hr_core.employees;
CREATE TABLE hr_core.employees (
    employee_id          BIGINT PRIMARY KEY,
    first_name           VARCHAR(100) NOT NULL,
    last_name            VARCHAR(100) NOT NULL,
    email_address        VARCHAR(200) NOT NULL UNIQUE,
    hire_date            DATE NOT NULL,
    job_title            VARCHAR(150),
    salary_amount        NUMERIC(12,2) DEFAULT 0,
    department_id        BIGINT,
    manager_id           BIGINT,
    is_active            BOOLEAN DEFAULT TRUE,
    created_at           TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- ---------------------------------------------------------------------
-- 6. CORE TABLES: CLIENTS
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS hr_core.clients;
CREATE TABLE hr_core.clients (
    client_id            BIGINT PRIMARY KEY,
    client_name          VARCHAR(200) NOT NULL,
    contact_email        VARCHAR(200),
    contact_phone        VARCHAR(50),
    industry_sector      VARCHAR(120),
    registration_number  VARCHAR(80),
    created_at           TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- ---------------------------------------------------------------------
-- 7. CORE TABLES: PROJECTS
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS hr_core.projects;
CREATE TABLE hr_core.projects (
    project_id           BIGINT PRIMARY KEY,
    project_name         VARCHAR(200) NOT NULL,
    client_id            BIGINT,
    department_id        BIGINT,
    start_date           DATE,
    end_date             DATE,
    status               VARCHAR(50) DEFAULT 'PLANNED',
    total_budget         NUMERIC(14,2) DEFAULT 0,
    created_at           TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- ---------------------------------------------------------------------
-- 8. CORE TABLES: TASKS
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS hr_core.tasks;
CREATE TABLE hr_core.tasks (
    task_id              BIGINT PRIMARY KEY,
    project_id           BIGINT,
    task_name            VARCHAR(250) NOT NULL,
    task_description     TEXT,
    priority_level       SMALLINT DEFAULT 1,
    due_date             DATE,
    is_completed         BOOLEAN DEFAULT FALSE,
    created_at           TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- ---------------------------------------------------------------------
-- 9. CORE TABLES: TASK ASSIGNMENTS (many-to-many between employees/tasks)
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS hr_core.task_assignments;
CREATE TABLE hr_core.task_assignments (
    assignment_id        BIGINT PRIMARY KEY,
    task_id              BIGINT NOT NULL,
    employee_id          BIGINT NOT NULL,
    assigned_date         DATE DEFAULT CURRENT_DATE,
    hours_logged          NUMERIC(6,2) DEFAULT 0
);

-- ---------------------------------------------------------------------
-- 10. CORE TABLES: INVOICES
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS hr_core.invoices;
CREATE TABLE hr_core.invoices (
    invoice_id           BIGINT PRIMARY KEY,
    client_id            BIGINT NOT NULL,
    project_id           BIGINT,
    invoice_amount        NUMERIC(14,2) NOT NULL,
    issued_date          DATE DEFAULT CURRENT_DATE,
    due_date             DATE,
    payment_status        VARCHAR(50) DEFAULT 'PENDING'
);

-- ---------------------------------------------------------------------
-- 11. CORE TABLES: AUDIT LOG
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS hr_core.audit_log;
CREATE TABLE hr_core.audit_log (
    audit_id             BIGSERIAL PRIMARY KEY,
    table_name           VARCHAR(100) NOT NULL,
    operation_type        VARCHAR(20) NOT NULL,
    performed_by          VARCHAR(100),
    performed_at          TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details_text         TEXT
);

-- ---------------------------------------------------------------------
-- 12. FOREIGN KEY CONSTRAINTS (via autocommit ALTER TABLE statements)
-- ---------------------------------------------------------------------
ALTER TABLE hr_core.employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES hr_core.departments (department_id) ON DELETE CASCADE;

ALTER TABLE hr_core.employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES hr_core.employees (employee_id) ON DELETE CASCADE;

ALTER TABLE hr_core.projects
    ADD CONSTRAINT fk_projects_client
    FOREIGN KEY (client_id) REFERENCES hr_core.clients (client_id) ON DELETE CASCADE;

ALTER TABLE hr_core.projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES hr_core.departments (department_id) ON DELETE CASCADE;

ALTER TABLE hr_core.tasks
    ADD CONSTRAINT fk_tasks_project
    FOREIGN KEY (project_id) REFERENCES hr_core.projects (project_id) ON DELETE CASCADE;

ALTER TABLE hr_core.task_assignments
    ADD CONSTRAINT fk_assignments_task
    FOREIGN KEY (task_id) REFERENCES hr_core.tasks (task_id) ON DELETE CASCADE;

ALTER TABLE hr_core.task_assignments
    ADD CONSTRAINT fk_assignments_employee
    FOREIGN KEY (employee_id) REFERENCES hr_core.employees (employee_id) ON DELETE CASCADE;

ALTER TABLE hr_core.invoices
    ADD CONSTRAINT fk_invoices_client
    FOREIGN KEY (client_id) REFERENCES hr_core.clients (client_id) ON DELETE CASCADE;

ALTER TABLE hr_core.invoices
    ADD CONSTRAINT fk_invoices_project
    FOREIGN KEY (project_id) REFERENCES hr_core.projects (project_id) ON DELETE CASCADE;

-- ---------------------------------------------------------------------
-- 13. PERMISSIONS MANAGEMENT
-- ---------------------------------------------------------------------
GRANT USAGE ON SCHEMA hr_core TO hr_admin, hr_readonly, hr_readwrite;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA hr_core TO hr_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA hr_core TO hr_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA hr_core TO hr_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA hr_core TO hr_readwrite;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr_core TO hr_readwrite;

REVOKE ALL PRIVILEGES ON hr_core.audit_log FROM hr_readwrite;
GRANT SELECT ON hr_core.audit_log TO hr_readwrite;

REVOKE ALL PRIVILEGES ON hr_core.invoices FROM hr_readonly;
GRANT SELECT (invoice_id, client_id, project_id, payment_status) ON hr_core.invoices TO hr_readonly;

-- ---------------------------------------------------------------------
-- 14. SUPPORTING ANALYTICS SCHEMA AND TABLES (WITHIN CURRENT DATABASE SESSION)
-- ---------------------------------------------------------------------
DROP SCHEMA IF EXISTS analytics CASCADE;
CREATE SCHEMA analytics;

DROP TABLE IF EXISTS analytics.employee_metrics;
CREATE TABLE analytics.employee_metrics (
    metric_id            BIGSERIAL PRIMARY KEY,
    employee_id          BIGINT NOT NULL,
    metric_month          DATE NOT NULL,
    tasks_completed_count  INTEGER DEFAULT 0,
    hours_worked_total     NUMERIC(8,2) DEFAULT 0,
    performance_score      NUMERIC(5,2) DEFAULT 0,
    recorded_at           TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS analytics.department_summary;
CREATE TABLE analytics.department_summary (
    summary_id           BIGSERIAL PRIMARY KEY,
    department_id        BIGINT NOT NULL,
    summary_month         DATE NOT NULL,
    total_headcount       INTEGER DEFAULT 0,
    total_budget_spent     NUMERIC(14,2) DEFAULT 0,
    average_salary        NUMERIC(12,2) DEFAULT 0,
    recorded_at           TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS analytics.revenue_reports;
CREATE TABLE analytics.revenue_reports (
    report_id            BIGSERIAL PRIMARY KEY,
    client_id            BIGINT NOT NULL,
    project_id           BIGINT,
    report_period        VARCHAR(20) NOT NULL,
    revenue_amount        NUMERIC(16,2) DEFAULT 0,
    generated_at          TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT USAGE ON SCHEMA analytics TO analytics_service;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA analytics TO analytics_service;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA analytics TO analytics_service;

-- ---------------------------------------------------------------------
-- 15. FINAL PERMISSION HARDENING ON ANALYTICS SCHEMA
-- ---------------------------------------------------------------------
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA analytics FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SCHEMA analytics FROM PUBLIC;