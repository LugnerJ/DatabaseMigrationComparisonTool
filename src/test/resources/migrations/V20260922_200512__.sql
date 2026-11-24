-- ============================================================
-- COMPLEX MIGRATION: HR / PROJECT MANAGEMENT SYSTEM
-- PostgreSQL 16 Compatible Migration Script
-- ============================================================

-- ------------------------------------------------------------
-- STEP 1: CLEAN UP EXISTING OBJECTS (IDEMPOTENT MIGRATION)
-- ------------------------------------------------------------

DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS roles_permissions;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP ROLE IF EXISTS hr_admin;
DROP ROLE IF EXISTS hr_manager;
DROP ROLE IF EXISTS hr_readonly;

-- ------------------------------------------------------------
-- STEP 2: CREATE CORE TABLES
-- ------------------------------------------------------------

CREATE TABLE departments (
    department_id      SERIAL PRIMARY KEY,
    department_name    VARCHAR(100) NOT NULL,
    location           VARCHAR(150),
    budget_allocated   NUMERIC(14,2) DEFAULT 0.00,
    created_at         TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at         TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id        SERIAL PRIMARY KEY,
    first_name         VARCHAR(80) NOT NULL,
    last_name          VARCHAR(80) NOT NULL,
    email              VARCHAR(150) NOT NULL UNIQUE,
    phone_number       VARCHAR(30),
    hire_date          DATE NOT NULL DEFAULT CURRENT_DATE,
    salary             NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    department_id      INTEGER,
    manager_id          INTEGER,
    is_active           BOOLEAN NOT NULL DEFAULT TRUE,
    created_at          TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at          TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id          SERIAL PRIMARY KEY,
    project_name         VARCHAR(150) NOT NULL,
    description          TEXT,
    start_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date              DATE,
    budget                NUMERIC(14,2) DEFAULT 0.00,
    department_id         INTEGER,
    status                VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    created_at            TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at            TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_id           INTEGER NOT NULL,
    project_id             INTEGER NOT NULL,
    role_in_project         VARCHAR(80) NOT NULL DEFAULT 'CONTRIBUTOR',
    assigned_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    hours_allocated           NUMERIC(6,2) DEFAULT 0.00,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE audit_log (
    log_id                    SERIAL PRIMARY KEY,
    table_name                 VARCHAR(100) NOT NULL,
    operation_type              VARCHAR(20) NOT NULL,
    changed_by                   VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at                    TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_data                       TEXT,
    new_data                        TEXT
);

CREATE TABLE roles_permissions (
    permission_id                 SERIAL PRIMARY KEY,
    role_name                      VARCHAR(80) NOT NULL,
    permission_name                 VARCHAR(120) NOT NULL,
    resource_type                    VARCHAR(80) NOT NULL DEFAULT 'TABLE',
    granted_at                        TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    granted_by                          VARCHAR(100) DEFAULT CURRENT_USER
);

-- ------------------------------------------------------------
-- STEP 3: ADD FOREIGN KEY CONSTRAINTS (AUTOCOMMIT ALTER TABLE)
-- ------------------------------------------------------------

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id)
    REFERENCES departments (department_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id)
    REFERENCES employees (employee_id);

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id)
    REFERENCES departments (department_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_empproj_employee
    FOREIGN KEY (employee_id)
    REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_empproj_project
    FOREIGN KEY (project_id)
    REFERENCES projects (project_id);

-- ------------------------------------------------------------
-- STEP 4: INSERT SEED DATA
-- ------------------------------------------------------------

INSERT INTO departments (department_name, location, budget_allocated)
VALUES
    ('Engineering', 'Berlin, Germany', 500000.00),
    ('Human Resources', 'Munich, Germany', 120000.00),
    ('Finance', 'Frankfurt, Germany', 250000.00),
    ('Marketing', 'Hamburg, Germany', 180000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, manager_id)
VALUES
    ('Anna', 'Schmidt', 'anna.schmidt@example.com', '2020-03-15', 78000.00, 1, NULL),
    ('Lukas', 'Meyer', 'lukas.meyer@example.com', '2021-06-01', 65000.00, 1, 1),
    ('Sophie', 'Wagner', 'sophie.wagner@example.com', '2019-11-20', 72000.00, 2, NULL),
    ('Felix', 'Becker', 'felix.becker@example.com', '2022-01-10', 58000.00, 3, NULL);

INSERT INTO projects (project_name, description, start_date, end_date, budget, department_id, status)
VALUES
    ('Cloud Migration Initiative', 'Migrate legacy systems to cloud infrastructure', '2023-01-01', '2023-12-31', 150000.00, 1, 'IN_PROGRESS'),
    ('Employee Wellness Program', 'Improve employee satisfaction and wellness metrics', '2023-02-01', '2023-08-31', 40000.00, 2, 'PLANNED'),
    ('Quarterly Financial Audit', 'Comprehensive audit of quarterly financial statements', '2023-04-01', '2023-05-15', 25000.00, 3, 'COMPLETED');

INSERT INTO employee_projects (employee_id, project_id, role_in_project, hours_allocated)
VALUES
    (1, 1, 'LEAD', 120.50),
    (2, 1, 'CONTRIBUTOR', 90.00),
    (3, 2, 'LEAD', 60.00),
    (4, 3, 'AUDITOR', 45.75);

-- ------------------------------------------------------------
-- STEP 5: CREATE ROLES / USERS WITH SECURE PASSWORDS
-- ------------------------------------------------------------

CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

CREATE ROLE hr_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE hr_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- STEP 6: REVOKE DEFAULT PUBLIC PRIVILEGES
-- ------------------------------------------------------------

REVOKE ALL PRIVILEGES ON departments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON employees FROM PUBLIC;
REVOKE ALL PRIVILEGES ON projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON employee_projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON audit_log FROM PUBLIC;
REVOKE ALL PRIVILEGES ON roles_permissions FROM PUBLIC;

-- ------------------------------------------------------------
-- STEP 7: GRANT PRIVILEGES BASED ON ROLE RESPONSIBILITY
-- ------------------------------------------------------------

GRANT ALL PRIVILEGES ON departments TO hr_admin;
GRANT ALL PRIVILEGES ON employees TO hr_admin;
GRANT ALL PRIVILEGES ON projects TO hr_admin;
GRANT ALL PRIVILEGES ON employee_projects TO hr_admin;
GRANT ALL PRIVILEGES ON audit_log TO hr_admin;
GRANT ALL PRIVILEGES ON roles_permissions TO hr_admin;

GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employee_projects TO hr_manager;
GRANT SELECT ON departments TO hr_manager;
GRANT SELECT ON audit_log TO hr_manager;

GRANT SELECT ON departments TO hr_readonly;
GRANT SELECT ON employees TO hr_readonly;
GRANT SELECT ON projects TO hr_readonly;
GRANT SELECT ON employee_projects TO hr_readonly;
GRANT SELECT ON audit_log TO hr_readonly;

-- ------------------------------------------------------------
-- STEP 8: RECORD PERMISSION METADATA FOR AUDITING PURPOSES
-- ------------------------------------------------------------

INSERT INTO roles_permissions (role_name, permission_name, resource_type)
VALUES
    ('hr_admin', 'ALL_PRIVILEGES_ON_ALL_TABLES', 'SCHEMA'),
    ('hr_manager', 'SELECT_INSERT_UPDATE_EMPLOYEES', 'TABLE'),
    ('hr_manager', 'SELECT_INSERT_UPDATE_PROJECTS', 'TABLE'),
    ('hr_manager', 'SELECT_INSERT_UPDATE_EMPLOYEE_PROJECTS', 'TABLE'),
    ('hr_manager', 'SELECT_DEPARTMENTS', 'TABLE'),
    ('hr_readonly', 'SELECT_ONLY_ALL_TABLES', 'SCHEMA');

-- ------------------------------------------------------------
-- STEP 9: ADD DESCRIPTIVE COMMENTS FOR DOCUMENTATION
-- ------------------------------------------------------------

COMMENT ON TABLE departments IS 'Stores organizational department information including budget and location.';
COMMENT ON TABLE employees IS 'Stores employee master data including salary, hire date, and hierarchical manager relationships.';
COMMENT ON TABLE projects IS 'Stores project information including budget, timeline, and department ownership.';
COMMENT ON TABLE employee_projects IS 'Junction table mapping employees to projects with role and allocation details.';
COMMENT ON TABLE audit_log IS 'Generic audit trail table for tracking changes across the schema.';
COMMENT ON TABLE roles_permissions IS 'Metadata table documenting role-based access control assignments.';

COMMENT ON COLUMN employees.manager_id IS 'Self-referencing foreign key pointing to the managing employee.';
COMMENT ON COLUMN projects.status IS 'Current lifecycle status of the project (PLANNED, IN_PROGRESS, COMPLETED).';
COMMENT ON COLUMN employee_projects.hours_allocated IS 'Number of hours allocated to the employee for the given project.';