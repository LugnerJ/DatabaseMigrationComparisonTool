-- ============================================================
-- MIGRATION: HR MANAGEMENT SYSTEM - SCHEMA, TABLES, ROLES, PERMISSIONS
-- ============================================================

-- ----------------------------------------------------------
-- SECTION 1: ROLE / USER MANAGEMENT
-- ----------------------------------------------------------

DROP ROLE IF EXISTS hr_admin;
CREATE ROLE hr_admin WITH
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    SUPERUSER
    CREATEDB
    CREATEROLE
    CONNECTION LIMIT 20;

DROP ROLE IF EXISTS hr_app_user;
CREATE ROLE hr_app_user WITH
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    CONNECTION LIMIT 50;

DROP ROLE IF EXISTS hr_readonly;
CREATE ROLE hr_readonly WITH
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    CONNECTION LIMIT 100;

DROP ROLE IF EXISTS hr_auditor;
CREATE ROLE hr_auditor WITH
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE;

-- ----------------------------------------------------------
-- SECTION 2: TABLE CLEANUP (DROP IN DEPENDENCY-SAFE ORDER)
-- ----------------------------------------------------------

DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;

-- ----------------------------------------------------------
-- SECTION 3: TABLE CREATION
-- ----------------------------------------------------------

CREATE TABLE departments (
    department_id       SERIAL PRIMARY KEY,
    department_name     VARCHAR(150) NOT NULL UNIQUE,
    department_code     CHAR(5) NOT NULL,
    location             VARCHAR(200),
    established_date     DATE NOT NULL DEFAULT CURRENT_DATE,
    annual_budget         NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (annual_budget >= 0),
    is_active             BOOLEAN NOT NULL DEFAULT TRUE,
    created_at             TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at             TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE employees (
    employee_id           SERIAL PRIMARY KEY,
    first_name             VARCHAR(100) NOT NULL,
    last_name               VARCHAR(100) NOT NULL,
    email                     VARCHAR(255) NOT NULL UNIQUE,
    phone_number             VARCHAR(20),
    hire_date                 DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title                 VARCHAR(100) NOT NULL,
    salary                     NUMERIC(12,2) NOT NULL CHECK (salary > 0),
    department_id             INTEGER,
    manager_id                 INTEGER,
    employment_status         VARCHAR(20) NOT NULL DEFAULT 'ACTIVE'
        CHECK (employment_status IN ('ACTIVE','ON_LEAVE','TERMINATED','RETIRED')),
    created_at                 TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at                 TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    CONSTRAINT fk_employees_department FOREIGN KEY (department_id)
        REFERENCES departments (department_id),
    CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id)
        REFERENCES employees (employee_id)
);

CREATE TABLE projects (
    project_id                 SERIAL PRIMARY KEY,
    project_name                 VARCHAR(200) NOT NULL,
    project_description         TEXT,
    department_id                 INTEGER,
    start_date                     DATE NOT NULL,
    end_date                         DATE,
    project_budget                 NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (project_budget >= 0),
    project_status                 VARCHAR(20) NOT NULL DEFAULT 'PLANNED'
        CHECK (project_status IN ('PLANNED','IN_PROGRESS','COMPLETED','CANCELLED')),
    created_at                     TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    CONSTRAINT fk_projects_department FOREIGN KEY (department_id)
        REFERENCES departments (department_id),
    CONSTRAINT chk_project_dates CHECK (end_date IS NULL OR end_date >= start_date)
);

CREATE TABLE employee_projects (
    employee_project_id         SERIAL PRIMARY KEY,
    employee_id                     INTEGER NOT NULL,
    project_id                     INTEGER NOT NULL,
    role_in_project                 VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    hours_allocated                 NUMERIC(6,2) NOT NULL DEFAULT 0.00 CHECK (hours_allocated >= 0),
    assigned_date                     DATE NOT NULL DEFAULT CURRENT_DATE,
    CONSTRAINT fk_ep_employee FOREIGN KEY (employee_id)
        REFERENCES employees (employee_id),
    CONSTRAINT fk_ep_project FOREIGN KEY (project_id)
        REFERENCES projects (project_id),
    CONSTRAINT uq_employee_project UNIQUE (employee_id, project_id)
);

CREATE TABLE audit_log (
    audit_id             BIGSERIAL PRIMARY KEY,
    table_name             VARCHAR(100) NOT NULL,
    operation_type         VARCHAR(10) NOT NULL
        CHECK (operation_type IN ('INSERT','UPDATE','DELETE')),
    changed_by             VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at             TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    old_data                 TEXT,
    new_data                 TEXT
);

-- ----------------------------------------------------------
-- SECTION 4: ADDITIONAL COLUMN VIA ALTER TABLE (AUTOCOMMIT, NO CHECKS ON EXISTING COLUMNS)
-- ----------------------------------------------------------

ALTER TABLE employees ADD COLUMN IF NOT EXISTS notes TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_archived BOOLEAN NOT NULL DEFAULT FALSE;

-- ----------------------------------------------------------
-- SECTION 5: PERMISSIONS AND GRANTS
-- ----------------------------------------------------------

GRANT USAGE ON SCHEMA public TO hr_app_user, hr_readonly, hr_auditor;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON departments, employees, projects, employee_projects
    TO hr_app_user;

GRANT INSERT ON audit_log TO hr_app_user;

GRANT SELECT
    ON departments, employees, projects, employee_projects, audit_log
    TO hr_readonly;

GRANT SELECT
    ON audit_log
    TO hr_auditor;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_app_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO hr_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO hr_admin;

REVOKE DELETE ON audit_log FROM hr_app_user;
REVOKE UPDATE ON audit_log FROM hr_app_user;

REVOKE ALL PRIVILEGES ON employees FROM hr_readonly;
GRANT SELECT (employee_id, first_name, last_name, job_title, department_id, employment_status)
    ON employees
    TO hr_readonly;