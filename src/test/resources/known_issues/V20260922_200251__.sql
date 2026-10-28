-- ==========================================================
-- COMPLEX MIGRATION SCRIPT: Corporate Management System
-- ==========================================================

-- ----------------------------------------------------------
-- SECTION 1: SCHEMA SETUP
-- ----------------------------------------------------------
DROP SCHEMA IF EXISTS corporate;
CREATE SCHEMA corporate;

-- ----------------------------------------------------------
-- SECTION 2: DROP EXISTING TABLES (IN DEPENDENCY ORDER)
-- ----------------------------------------------------------
DROP TABLE IF EXISTS corporate.audit_log;
DROP TABLE IF EXISTS corporate.tasks;
DROP TABLE IF EXISTS corporate.projects;
DROP TABLE IF EXISTS corporate.employees;
DROP TABLE IF EXISTS corporate.departments;

-- ----------------------------------------------------------
-- SECTION 3: CREATE CORE TABLES
-- ----------------------------------------------------------
CREATE TABLE corporate.departments (
    department_id      SERIAL PRIMARY KEY,
    department_name    VARCHAR(150) NOT NULL,
    location            VARCHAR(200),
    budget              NUMERIC(14,2) NOT NULL DEFAULT 0,
    created_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE corporate.employees (
    employee_id        SERIAL PRIMARY KEY,
    first_name          VARCHAR(100) NOT NULL,
    last_name           VARCHAR(100) NOT NULL,
    email                VARCHAR(255) NOT NULL UNIQUE,
    hire_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    salary               NUMERIC(12,2) NOT NULL DEFAULT 0,
    department_id        INTEGER,
    manager_id           INTEGER,
    created_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employee_department FOREIGN KEY (department_id)
        REFERENCES corporate.departments (department_id),
    CONSTRAINT fk_employee_manager FOREIGN KEY (manager_id)
        REFERENCES corporate.employees (employee_id)
);

CREATE TABLE corporate.projects (
    project_id          SERIAL PRIMARY KEY,
    project_name         VARCHAR(200) NOT NULL,
    start_date           DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date             DATE,
    department_id        INTEGER,
    budget               NUMERIC(14,2) NOT NULL DEFAULT 0,
    created_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_project_department FOREIGN KEY (department_id)
        REFERENCES corporate.departments (department_id)
);

CREATE TABLE corporate.tasks (
    task_id              SERIAL PRIMARY KEY,
    project_id           INTEGER NOT NULL,
    employee_id          INTEGER,
    task_name            VARCHAR(255) NOT NULL,
    status               VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    due_date             DATE,
    created_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_task_project FOREIGN KEY (project_id)
        REFERENCES corporate.projects (project_id),
    CONSTRAINT fk_task_employee FOREIGN KEY (employee_id)
        REFERENCES corporate.employees (employee_id)
);

CREATE TABLE corporate.audit_log (
    log_id               SERIAL PRIMARY KEY,
    table_name           VARCHAR(100) NOT NULL,
    operation            VARCHAR(20) NOT NULL,
    changed_by           VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    details              TEXT
);

-- ----------------------------------------------------------
-- SECTION 4: ADDITIONAL COLUMNS VIA AUTOCOMMIT ALTER TABLE
-- ----------------------------------------------------------
ALTER TABLE corporate.employees ADD COLUMN IF NOT EXISTS phone_number VARCHAR(30);
ALTER TABLE corporate.departments ADD COLUMN IF NOT EXISTS active_flag BOOLEAN NOT NULL DEFAULT TRUE;
ALTER TABLE corporate.projects ADD COLUMN IF NOT EXISTS priority_level SMALLINT NOT NULL DEFAULT 1;

-- ----------------------------------------------------------
-- SECTION 5: INDEXES FOR PERFORMANCE
-- ----------------------------------------------------------
DROP INDEX IF EXISTS corporate.idx_employees_department;
CREATE INDEX idx_employees_department ON corporate.employees (department_id);

DROP INDEX IF EXISTS corporate.idx_tasks_project;
CREATE INDEX idx_tasks_project ON corporate.tasks (project_id);

DROP INDEX IF EXISTS corporate.idx_projects_department;
CREATE INDEX idx_projects_department ON corporate.projects (department_id);

-- ----------------------------------------------------------
-- SECTION 6: ROLE / USER MANAGEMENT
-- ----------------------------------------------------------
DROP ROLE IF EXISTS hr_admin_role;
CREATE ROLE hr_admin_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS project_manager_role;
CREATE ROLE project_manager_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS readonly_role;
CREATE ROLE readonly_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS corporate_app_user;
CREATE ROLE corporate_app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_group;
CREATE ROLE hr_group WITH NOLOGIN;

GRANT hr_group TO hr_admin_role;

-- ----------------------------------------------------------
-- SECTION 7: SCHEMA-LEVEL PERMISSIONS
-- ----------------------------------------------------------
GRANT USAGE ON SCHEMA corporate TO hr_admin_role;
GRANT USAGE ON SCHEMA corporate TO project_manager_role;
GRANT USAGE ON SCHEMA corporate TO readonly_role;
GRANT USAGE ON SCHEMA corporate TO corporate_app_user;

-- ----------------------------------------------------------
-- SECTION 8: TABLE-LEVEL PERMISSIONS
-- ----------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON corporate.employees TO hr_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON corporate.departments TO hr_admin_role;
GRANT SELECT ON corporate.audit_log TO hr_admin_role;

GRANT SELECT, INSERT, UPDATE ON corporate.projects TO project_manager_role;
GRANT SELECT, INSERT, UPDATE ON corporate.tasks TO project_manager_role;
GRANT SELECT ON corporate.employees TO project_manager_role;
GRANT SELECT ON corporate.departments TO project_manager_role;

GRANT SELECT ON corporate.employees TO readonly_role;
GRANT SELECT ON corporate.departments TO readonly_role;
GRANT SELECT ON corporate.projects TO readonly_role;
GRANT SELECT ON corporate.tasks TO readonly_role;
GRANT SELECT ON corporate.audit_log TO readonly_role;

GRANT SELECT, INSERT, UPDATE, DELETE ON corporate.tasks TO corporate_app_user;
GRANT SELECT, INSERT, UPDATE ON corporate.projects TO corporate_app_user;
GRANT SELECT ON corporate.employees TO corporate_app_user;
GRANT SELECT ON corporate.departments TO corporate_app_user;
GRANT INSERT ON corporate.audit_log TO corporate_app_user;

-- ----------------------------------------------------------
-- SECTION 9: SEQUENCE PERMISSIONS
-- ----------------------------------------------------------
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corporate TO hr_admin_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corporate TO project_manager_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corporate TO corporate_app_user;

-- ----------------------------------------------------------
-- SECTION 10: REVOKE DEFAULT PUBLIC PRIVILEGES
-- ----------------------------------------------------------
REVOKE ALL ON corporate.employees FROM PUBLIC;
REVOKE ALL ON corporate.departments FROM PUBLIC;
REVOKE ALL ON corporate.projects FROM PUBLIC;
REVOKE ALL ON corporate.tasks FROM PUBLIC;
REVOKE ALL ON corporate.audit_log FROM PUBLIC;

-- ----------------------------------------------------------
-- SECTION 11: INITIAL SEED DATA
-- ----------------------------------------------------------
INSERT INTO corporate.departments (department_name, location, budget)
VALUES
    ('Engineering', 'Berlin', 500000.00),
    ('Human Resources', 'Munich', 150000.00),
    ('Sales', 'Hamburg', 300000.00);

INSERT INTO corporate.employees (first_name, last_name, email, department_id, salary)
VALUES
    ('Anna', 'Schmidt', 'anna.schmidt@corporate.example', 1, 75000.00),
    ('Max', 'Mueller', 'max.mueller@corporate.example', 2, 62000.00),
    ('Lisa', 'Wagner', 'lisa.wagner@corporate.example', 3, 68000.00);

INSERT INTO corporate.projects (project_name, department_id, budget)
VALUES
    ('Core Platform Rewrite', 1, 250000.00),
    ('Talent Acquisition Initiative', 2, 50000.00),
    ('Q3 Sales Expansion', 3, 100000.00);

INSERT INTO corporate.tasks (project_id, employee_id, task_name, status)
VALUES
    (1, 1, 'Design new architecture', 'IN_PROGRESS'),
    (2, 2, 'Screen candidates', 'PENDING'),
    (3, 3, 'Prepare client presentations', 'PENDING');

-- ----------------------------------------------------------
-- SECTION 12: FINAL AUDIT ENTRY
-- ----------------------------------------------------------
INSERT INTO corporate.audit_log (table_name, operation, changed_by, details)
VALUES
    ('corporate.departments', 'MIGRATION_INIT', CURRENT_USER, 'Initial migration executed successfully'),
    ('corporate.employees', 'MIGRATION_INIT', CURRENT_USER, 'Initial migration executed successfully'),
    ('corporate.projects', 'MIGRATION_INIT', CURRENT_USER, 'Initial migration executed successfully'),
    ('corporate.tasks', 'MIGRATION_INIT', CURRENT_USER, 'Initial migration executed successfully');