-- ============================================================
-- COMPLEX MIGRATION: HR MANAGEMENT SYSTEM
-- Creates roles, tables, indexes, and configures permissions
-- Idempotent: drops existing entities before creating new ones
-- ============================================================

-- ------------------------------------------------------------
-- SECTION 1: ROLE / USER MANAGEMENT
-- ------------------------------------------------------------

DROP ROLE IF EXISTS hr_admin;
CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

DROP ROLE IF EXISTS hr_readwrite;
CREATE ROLE hr_readwrite WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_readonly;
CREATE ROLE hr_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_auditor;
CREATE ROLE hr_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- SECTION 2: DROP EXISTING TABLES (REVERSE DEPENDENCY ORDER)
-- ------------------------------------------------------------

DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- ------------------------------------------------------------
-- SECTION 3: TABLE CREATION
-- ------------------------------------------------------------

CREATE TABLE departments (
    department_id       SERIAL PRIMARY KEY,
    department_name     VARCHAR(150) NOT NULL,
    location            VARCHAR(200),
    cost_center_code    VARCHAR(50),
    created_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active           BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id         SERIAL PRIMARY KEY,
    first_name          VARCHAR(100) NOT NULL,
    last_name           VARCHAR(100) NOT NULL,
    email               VARCHAR(255) NOT NULL UNIQUE,
    phone_number         VARCHAR(30),
    hire_date           DATE NOT NULL,
    termination_date    DATE,
    salary              NUMERIC(12,2) NOT NULL CHECK (salary >= 0),
    department_id       INTEGER REFERENCES departments (department_id),
    manager_id          INTEGER REFERENCES employees (employee_id),
    is_active           BOOLEAN NOT NULL DEFAULT TRUE,
    created_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id          SERIAL PRIMARY KEY,
    project_name         VARCHAR(200) NOT NULL,
    project_code         VARCHAR(50) NOT NULL UNIQUE,
    department_id        INTEGER REFERENCES departments (department_id),
    start_date           DATE NOT NULL,
    end_date             DATE,
    budget               NUMERIC(14,2) CHECK (budget >= 0),
    status               VARCHAR(50) NOT NULL DEFAULT 'PLANNED',
    created_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_id          INTEGER NOT NULL REFERENCES employees (employee_id),
    project_id           INTEGER NOT NULL REFERENCES projects (project_id),
    role_in_project      VARCHAR(100) NOT NULL,
    hours_allocated      NUMERIC(6,2) NOT NULL DEFAULT 0,
    assigned_on          DATE NOT NULL DEFAULT CURRENT_DATE,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE audit_log (
    log_id               SERIAL PRIMARY KEY,
    table_name           VARCHAR(100) NOT NULL,
    operation_type       VARCHAR(20) NOT NULL,
    changed_by           VARCHAR(150) NOT NULL,
    changed_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data             TEXT,
    new_data             TEXT
);

-- ------------------------------------------------------------
-- SECTION 4: INDEXES
-- ------------------------------------------------------------

DROP INDEX IF EXISTS idx_employees_department_id;
CREATE INDEX idx_employees_department_id ON employees (department_id);

DROP INDEX IF EXISTS idx_employees_manager_id;
CREATE INDEX idx_employees_manager_id ON employees (manager_id);

DROP INDEX IF EXISTS idx_projects_department_id;
CREATE INDEX idx_projects_department_id ON projects (department_id);

DROP INDEX IF EXISTS idx_employee_projects_project_id;
CREATE INDEX idx_employee_projects_project_id ON employee_projects (project_id);

DROP INDEX IF EXISTS idx_audit_log_table_name;
CREATE INDEX idx_audit_log_table_name ON audit_log (table_name);

-- ------------------------------------------------------------
-- SECTION 5: PERMISSIONS AND ACCESS CONTROL
-- ------------------------------------------------------------

REVOKE ALL PRIVILEGES ON departments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON employees FROM PUBLIC;
REVOKE ALL PRIVILEGES ON projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON employee_projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON audit_log FROM PUBLIC;

GRANT ALL PRIVILEGES ON departments TO hr_admin;
GRANT ALL PRIVILEGES ON employees TO hr_admin;
GRANT ALL PRIVILEGES ON projects TO hr_admin;
GRANT ALL PRIVILEGES ON employee_projects TO hr_admin;
GRANT ALL PRIVILEGES ON audit_log TO hr_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO hr_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO hr_readwrite;
GRANT SELECT ON audit_log TO hr_readwrite;

GRANT SELECT ON departments TO hr_readonly;
GRANT SELECT ON employees TO hr_readonly;
GRANT SELECT ON projects TO hr_readonly;
GRANT SELECT ON employee_projects TO hr_readonly;
GRANT SELECT ON audit_log TO hr_readonly;

GRANT SELECT ON audit_log TO hr_auditor;
GRANT SELECT ON employees TO hr_auditor;
GRANT SELECT ON departments TO hr_auditor;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_readwrite;

-- ------------------------------------------------------------
-- SECTION 6: BASELINE REFERENCE DATA
-- ------------------------------------------------------------

INSERT INTO departments (department_name, location, cost_center_code)
VALUES
    ('Engineering', 'Berlin', 'CC-ENG-001'),
    ('Human Resources', 'Vienna', 'CC-HR-002'),
    ('Finance', 'Zurich', 'CC-FIN-003'),
    ('Sales', 'Munich', 'CC-SAL-004');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id)
VALUES
    ('Anna', 'Schmidt', 'anna.schmidt@example.com', '2020-01-15', 65000.00, 1),
    ('Lukas', 'Weber', 'lukas.weber@example.com', '2019-03-22', 72000.00, 1),
    ('Julia', 'Fischer', 'julia.fischer@example.com', '2021-07-01', 58000.00, 2),
    ('Michael', 'Bauer', 'michael.bauer@example.com', '2018-11-05', 81000.00, 3);

INSERT INTO projects (project_name, project_code, department_id, start_date, budget, status)
VALUES
    ('Cloud Migration', 'PRJ-001', 1, '2023-01-10', 150000.00, 'IN_PROGRESS'),
    ('Payroll Overhaul', 'PRJ-002', 2, '2023-04-01', 45000.00, 'PLANNED'),
    ('Q3 Audit', 'PRJ-003', 3, '2023-07-15', 30000.00, 'COMPLETED');

INSERT INTO employee_projects (employee_id, project_id, role_in_project, hours_allocated)
VALUES
    (1, 1, 'Lead Developer', 120.5),
    (2, 1, 'DevOps Engineer', 95.0),
    (3, 2, 'Project Coordinator', 60.0),
    (4, 3, 'Financial Analyst', 40.0);