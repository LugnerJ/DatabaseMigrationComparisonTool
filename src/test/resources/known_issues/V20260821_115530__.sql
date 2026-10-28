-- ============================================================
-- COMPLEX MIGRATION SCRIPT: HR MANAGEMENT PLATFORM
-- Creates a dedicated database, schema, roles, tables and permissions
-- ============================================================

DROP DATABASE IF EXISTS company_db;
CREATE DATABASE company_db;

COMMIT;

-- ============================================================
-- ROLE / USER MANAGEMENT
-- ============================================================

DROP ROLE IF EXISTS hr_admin;
CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' VALID UNTIL 'infinity';

DROP ROLE IF EXISTS app_user;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' VALID UNTIL 'infinity';

DROP ROLE IF EXISTS readonly_user;
CREATE ROLE readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' VALID UNTIL 'infinity';

DROP ROLE IF EXISTS audit_service;
CREATE ROLE audit_service WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' VALID UNTIL 'infinity';

COMMIT;

-- ============================================================
-- SCHEMA CREATION
-- ============================================================

CREATE SCHEMA IF NOT EXISTS hr;

COMMIT;

-- ============================================================
-- DROP EXISTING TABLES (SAFE RE-RUN)
-- ============================================================

DROP TABLE IF EXISTS hr.employee_projects;
DROP TABLE IF EXISTS hr.audit_log;
DROP TABLE IF EXISTS hr.employees;
DROP TABLE IF EXISTS hr.projects;
DROP TABLE IF EXISTS hr.departments;

COMMIT;

-- ============================================================
-- TABLE: departments
-- ============================================================

CREATE TABLE hr.departments (
    department_id       SERIAL PRIMARY KEY,
    department_name     VARCHAR(100) NOT NULL UNIQUE,
    location             VARCHAR(150),
    budget_allocation    NUMERIC(14,2) DEFAULT 0.00 CHECK (budget_allocation >= 0),
    is_active            BOOLEAN NOT NULL DEFAULT TRUE,
    created_at           TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at           TIMESTAMP NOT NULL DEFAULT NOW()
);

-- ============================================================
-- TABLE: employees
-- ============================================================

CREATE TABLE hr.employees (
    employee_id          SERIAL PRIMARY KEY,
    first_name            VARCHAR(50) NOT NULL,
    last_name             VARCHAR(50) NOT NULL,
    email                 VARCHAR(150) NOT NULL UNIQUE,
    phone_number          VARCHAR(30),
    hire_date             DATE NOT NULL DEFAULT CURRENT_DATE,
    salary                NUMERIC(12,2) NOT NULL DEFAULT 0.00 CHECK (salary >= 0),
    department_id         INTEGER,
    manager_id            INTEGER,
    status                VARCHAR(20) NOT NULL DEFAULT 'ACTIVE'
                          CHECK (status IN ('ACTIVE', 'INACTIVE', 'TERMINATED', 'ON_LEAVE')),
    created_at            TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at            TIMESTAMP NOT NULL DEFAULT NOW()
);

-- ============================================================
-- TABLE: projects
-- ============================================================

CREATE TABLE hr.projects (
    project_id            SERIAL PRIMARY KEY,
    project_name          VARCHAR(150) NOT NULL,
    description           TEXT,
    start_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date              DATE,
    budget                NUMERIC(14,2) DEFAULT 0.00 CHECK (budget >= 0),
    department_id         INTEGER,
    status                VARCHAR(20) NOT NULL DEFAULT 'PLANNED'
                          CHECK (status IN ('PLANNED', 'IN_PROGRESS', 'COMPLETED', 'CANCELLED')),
    created_at            TIMESTAMP NOT NULL DEFAULT NOW()
);

-- ============================================================
-- TABLE: employee_projects (junction table)
-- ============================================================

CREATE TABLE hr.employee_projects (
    employee_id           INTEGER NOT NULL,
    project_id            INTEGER NOT NULL,
    role_on_project        VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    assigned_date          DATE NOT NULL DEFAULT CURRENT_DATE,
    hours_allocated         NUMERIC(6,2) DEFAULT 0.00 CHECK (hours_allocated >= 0),
    PRIMARY KEY (employee_id, project_id)
);

-- ============================================================
-- TABLE: audit_log
-- ============================================================

CREATE TABLE hr.audit_log (
    log_id                BIGSERIAL PRIMARY KEY,
    table_name             VARCHAR(100) NOT NULL,
    operation_type          VARCHAR(20) NOT NULL CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE')),
    changed_by              VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at              TIMESTAMP NOT NULL DEFAULT NOW(),
    old_data                TEXT,
    new_data                TEXT
);

COMMIT;

-- ============================================================
-- FOREIGN KEY CONSTRAINTS (AUTOCOMMIT ALTER TABLE STATEMENTS)
-- ============================================================

ALTER TABLE hr.employees DROP CONSTRAINT IF EXISTS fk_employees_department;
ALTER TABLE hr.employees ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES hr.departments(department_id);

ALTER TABLE hr.employees DROP CONSTRAINT IF EXISTS fk_employees_manager;
ALTER TABLE hr.employees ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES hr.employees(employee_id);

ALTER TABLE hr.projects DROP CONSTRAINT IF EXISTS fk_projects_department;
ALTER TABLE hr.projects ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES hr.departments(department_id);

ALTER TABLE hr.employee_projects DROP CONSTRAINT IF EXISTS fk_ep_employee;
ALTER TABLE hr.employee_projects ADD CONSTRAINT fk_ep_employee
    FOREIGN KEY (employee_id) REFERENCES hr.employees(employee_id);

ALTER TABLE hr.employee_projects DROP CONSTRAINT IF EXISTS fk_ep_project;
ALTER TABLE hr.employee_projects ADD CONSTRAINT fk_ep_project
    FOREIGN KEY (project_id) REFERENCES hr.projects(project_id);

COMMIT;

-- ============================================================
-- PERMISSIONS AND GRANTS
-- ============================================================

REVOKE ALL ON SCHEMA hr FROM PUBLIC;

GRANT USAGE ON SCHEMA hr TO hr_admin, app_user, readonly_user, audit_service;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA hr TO hr_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr TO hr_admin;

GRANT SELECT, INSERT, UPDATE ON hr.employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON hr.projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON hr.employee_projects TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr TO app_user;

GRANT SELECT ON ALL TABLES IN SCHEMA hr TO readonly_user;

GRANT SELECT, INSERT ON hr.audit_log TO audit_service;
GRANT USAGE, SELECT ON hr.audit_log_log_id_seq TO audit_service;

COMMIT;