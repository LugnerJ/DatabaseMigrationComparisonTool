-- ============================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates a new database, schema, multiple tables,
-- roles/users and configures permissions accordingly.
-- ============================================================

-- ------------------------------------------------------------
-- 1. CREATE A DEDICATED DATABASE FOR ANALYTICS WORKLOADS
-- ------------------------------------------------------------
DROP DATABASE IF EXISTS corp_analytics_db;
CREATE DATABASE corp_analytics_db;

COMMIT;

-- ------------------------------------------------------------
-- 2. DROP AND RECREATE ROLES / USERS
-- ------------------------------------------------------------
DROP ROLE IF EXISTS corp_admin;
CREATE ROLE corp_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

DROP ROLE IF EXISTS corp_writer;
CREATE ROLE corp_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS corp_reader;
CREATE ROLE corp_reader WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS corp_auditor;
CREATE ROLE corp_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

COMMIT;

-- ------------------------------------------------------------
-- 3. DROP AND RECREATE SCHEMA
-- ------------------------------------------------------------
DROP SCHEMA IF EXISTS corp_hr;
CREATE SCHEMA corp_hr;

COMMIT;

-- ------------------------------------------------------------
-- 4. DROP EXISTING TABLES (CHILD TABLES FIRST TO AVOID FK ISSUES)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS corp_hr.audit_log;
DROP TABLE IF EXISTS corp_hr.employee_projects;
DROP TABLE IF EXISTS corp_hr.projects;
DROP TABLE IF EXISTS corp_hr.employees;
DROP TABLE IF EXISTS corp_hr.departments;

COMMIT;

-- ------------------------------------------------------------
-- 5. CREATE CORE TABLES
-- ------------------------------------------------------------

CREATE TABLE corp_hr.departments (
    department_id     SERIAL PRIMARY KEY,
    department_name   VARCHAR(100) NOT NULL UNIQUE,
    department_budget NUMERIC(14,2) CHECK (department_budget >= 0),
    created_at        TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at        TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE corp_hr.employees (
    employee_id     SERIAL PRIMARY KEY,
    first_name      VARCHAR(50)  NOT NULL,
    last_name       VARCHAR(50)  NOT NULL,
    email           VARCHAR(150) NOT NULL UNIQUE,
    hire_date       DATE NOT NULL DEFAULT CURRENT_DATE,
    salary          NUMERIC(12,2) NOT NULL CHECK (salary >= 0),
    department_id   INTEGER,
    manager_id      INTEGER,
    is_active       BOOLEAN NOT NULL DEFAULT TRUE,
    created_at      TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE corp_hr.projects (
    project_id      SERIAL PRIMARY KEY,
    project_name    VARCHAR(150) NOT NULL,
    start_date      DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date        DATE,
    budget          NUMERIC(14,2) CHECK (budget >= 0),
    status          VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    created_at      TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE corp_hr.employee_projects (
    employee_id     INTEGER NOT NULL,
    project_id      INTEGER NOT NULL,
    role_name       VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    assigned_date   DATE NOT NULL DEFAULT CURRENT_DATE,
    hours_allocated NUMERIC(6,2) CHECK (hours_allocated >= 0),
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE corp_hr.audit_log (
    log_id          BIGSERIAL PRIMARY KEY,
    table_name      VARCHAR(100) NOT NULL,
    action          VARCHAR(20)  NOT NULL,
    changed_by      VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at      TIMESTAMP NOT NULL DEFAULT NOW(),
    details         TEXT
);

COMMIT;

-- ------------------------------------------------------------
-- 6. ADD FOREIGN KEY CONSTRAINTS (SEPARATE AUTOCOMMIT ALTER STATEMENTS)
-- ------------------------------------------------------------

ALTER TABLE corp_hr.employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id)
    REFERENCES corp_hr.departments (department_id);

ALTER TABLE corp_hr.employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id)
    REFERENCES corp_hr.employees (employee_id);

ALTER TABLE corp_hr.employee_projects
    ADD CONSTRAINT fk_employee_projects_employee
    FOREIGN KEY (employee_id)
    REFERENCES corp_hr.employees (employee_id);

ALTER TABLE corp_hr.employee_projects
    ADD CONSTRAINT fk_employee_projects_project
    FOREIGN KEY (project_id)
    REFERENCES corp_hr.projects (project_id);

COMMIT;

-- ------------------------------------------------------------
-- 7. CREATE INDEXES FOR PERFORMANCE
-- ------------------------------------------------------------
DROP INDEX IF EXISTS corp_hr.idx_employees_department_id;
CREATE INDEX idx_employees_department_id ON corp_hr.employees (department_id);

DROP INDEX IF EXISTS corp_hr.idx_employees_manager_id;
CREATE INDEX idx_employees_manager_id ON corp_hr.employees (manager_id);

DROP INDEX IF EXISTS corp_hr.idx_projects_status;
CREATE INDEX idx_projects_status ON corp_hr.projects (status);

DROP INDEX IF EXISTS corp_hr.idx_audit_log_table_name;
CREATE INDEX idx_audit_log_table_name ON corp_hr.audit_log (table_name);

COMMIT;

-- ------------------------------------------------------------
-- 8. GRANT SCHEMA-LEVEL PERMISSIONS
-- ------------------------------------------------------------
GRANT ALL PRIVILEGES ON SCHEMA corp_hr TO corp_admin;
GRANT USAGE ON SCHEMA corp_hr TO corp_writer;
GRANT USAGE ON SCHEMA corp_hr TO corp_reader;
GRANT USAGE ON SCHEMA corp_hr TO corp_auditor;

-- ------------------------------------------------------------
-- 9. GRANT TABLE-LEVEL PERMISSIONS
-- ------------------------------------------------------------
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA corp_hr TO corp_admin;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON corp_hr.departments,
       corp_hr.employees,
       corp_hr.projects,
       corp_hr.employee_projects
    TO corp_writer;

GRANT SELECT
    ON corp_hr.departments,
       corp_hr.employees,
       corp_hr.projects,
       corp_hr.employee_projects,
       corp_hr.audit_log
    TO corp_reader;

GRANT SELECT
    ON corp_hr.audit_log
    TO corp_auditor;

GRANT INSERT
    ON corp_hr.audit_log
    TO corp_writer;

-- ------------------------------------------------------------
-- 10. GRANT SEQUENCE PERMISSIONS FOR SERIAL COLUMNS
-- ------------------------------------------------------------
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corp_hr TO corp_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corp_hr TO corp_admin;

-- ------------------------------------------------------------
-- 11. REVOKE UNNECESSARY PRIVILEGES FROM PUBLIC
-- ------------------------------------------------------------
REVOKE ALL PRIVILEGES ON SCHEMA corp_hr FROM PUBLIC;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA corp_hr FROM PUBLIC;

COMMIT;

-- ------------------------------------------------------------
-- 12. INSERT SEED DATA FOR REFERENCE PURPOSES
-- ------------------------------------------------------------
INSERT INTO corp_hr.departments (department_name, department_budget)
VALUES
    ('Engineering', 500000.00),
    ('Human Resources', 120000.00),
    ('Sales', 250000.00),
    ('Finance', 300000.00);

INSERT INTO corp_hr.employees (first_name, last_name, email, salary, department_id)
VALUES
    ('Alice', 'Johnson', 'alice.johnson@corp.example.com', 95000.00, 1),
    ('Bob', 'Smith', 'bob.smith@corp.example.com', 72000.00, 2),
    ('Carol', 'Williams', 'carol.williams@corp.example.com', 88000.00, 3),
    ('David', 'Brown', 'david.brown@corp.example.com', 105000.00, 1);

INSERT INTO corp_hr.projects (project_name, budget, status)
VALUES
    ('Platform Migration', 150000.00, 'IN_PROGRESS'),
    ('Recruitment Drive', 40000.00, 'PLANNED'),
    ('Q3 Sales Push', 60000.00, 'COMPLETED');

INSERT INTO corp_hr.employee_projects (employee_id, project_id, role_name, hours_allocated)
VALUES
    (1, 1, 'LEAD', 160.00),
    (2, 2, 'COORDINATOR', 80.00),
    (3, 3, 'CONTRIBUTOR', 120.00),
    (4, 1, 'CONTRIBUTOR', 100.00);

COMMIT;