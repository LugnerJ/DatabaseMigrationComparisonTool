-- =========================================================================
-- MIGRATION: Human Resources & Project Management Schema
-- Description: Creates roles/users, core tables, indexes, and grants
-- Target: PostgreSQL 16
-- =========================================================================

-- -------------------------------------------------------------------------
-- SECTION 1: ROLE / USER MANAGEMENT
-- -------------------------------------------------------------------------

DROP ROLE IF EXISTS hr_admin;
CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

DROP ROLE IF EXISTS hr_writer;
CREATE ROLE hr_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_readonly;
CREATE ROLE hr_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_auditor;
CREATE ROLE hr_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- -------------------------------------------------------------------------
-- SECTION 2: DROP EXISTING TABLES (IN DEPENDENCY-SAFE ORDER)
-- -------------------------------------------------------------------------

DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- -------------------------------------------------------------------------
-- SECTION 3: CREATE TABLE - DEPARTMENTS
-- -------------------------------------------------------------------------

CREATE TABLE departments (
    department_id       SERIAL PRIMARY KEY,
    department_name      VARCHAR(150) NOT NULL UNIQUE,
    location             VARCHAR(200),
    cost_center_code     VARCHAR(50),
    is_active            BOOLEAN NOT NULL DEFAULT TRUE,
    created_at           TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at           TIMESTAMP NOT NULL DEFAULT NOW()
);

-- -------------------------------------------------------------------------
-- SECTION 4: CREATE TABLE - EMPLOYEES
-- -------------------------------------------------------------------------

CREATE TABLE employees (
    employee_id          SERIAL PRIMARY KEY,
    first_name           VARCHAR(100) NOT NULL,
    last_name            VARCHAR(100) NOT NULL,
    email                VARCHAR(255) NOT NULL UNIQUE,
    phone_number         VARCHAR(30),
    hire_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    salary               NUMERIC(12, 2) NOT NULL CHECK (salary >= 0),
    department_id        INTEGER REFERENCES departments (department_id),
    manager_id           INTEGER REFERENCES employees (employee_id),
    employment_status    VARCHAR(20) NOT NULL DEFAULT 'active'
                         CHECK (employment_status IN ('active', 'inactive', 'terminated', 'on_leave')),
    created_at           TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at           TIMESTAMP NOT NULL DEFAULT NOW()
);

-- -------------------------------------------------------------------------
-- SECTION 5: CREATE TABLE - PROJECTS
-- -------------------------------------------------------------------------

CREATE TABLE projects (
    project_id           SERIAL PRIMARY KEY,
    project_name         VARCHAR(200) NOT NULL,
    project_code         VARCHAR(50) NOT NULL UNIQUE,
    department_id        INTEGER REFERENCES departments (department_id),
    start_date           DATE NOT NULL,
    end_date             DATE,
    budget               NUMERIC(15, 2) NOT NULL DEFAULT 0 CHECK (budget >= 0),
    project_status       VARCHAR(20) NOT NULL DEFAULT 'planned'
                         CHECK (project_status IN ('planned', 'in_progress', 'completed', 'cancelled')),
    created_at           TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at           TIMESTAMP NOT NULL DEFAULT NOW()
);

-- -------------------------------------------------------------------------
-- SECTION 6: CREATE TABLE - EMPLOYEE_PROJECTS (JUNCTION TABLE)
-- -------------------------------------------------------------------------

CREATE TABLE employee_projects (
    employee_id          INTEGER NOT NULL REFERENCES employees (employee_id),
    project_id           INTEGER NOT NULL REFERENCES projects (project_id),
    role_on_project      VARCHAR(100) NOT NULL DEFAULT 'contributor',
    assigned_date         DATE NOT NULL DEFAULT CURRENT_DATE,
    hours_allocated       NUMERIC(6, 2) NOT NULL DEFAULT 0 CHECK (hours_allocated >= 0),
    PRIMARY KEY (employee_id, project_id)
);

-- -------------------------------------------------------------------------
-- SECTION 7: CREATE TABLE - AUDIT_LOG
-- -------------------------------------------------------------------------

CREATE TABLE audit_log (
    log_id               SERIAL PRIMARY KEY,
    table_name           VARCHAR(100) NOT NULL,
    operation_type       VARCHAR(20) NOT NULL
                         CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE')),
    changed_by           VARCHAR(150) NOT NULL,
    changed_at            TIMESTAMP NOT NULL DEFAULT NOW(),
    old_data             TEXT,
    new_data             TEXT
);

-- -------------------------------------------------------------------------
-- SECTION 8: INDEXES FOR PERFORMANCE
-- -------------------------------------------------------------------------

CREATE INDEX idx_employees_department_id ON employees (department_id);
CREATE INDEX idx_employees_manager_id ON employees (manager_id);
CREATE INDEX idx_projects_department_id ON projects (department_id);
CREATE INDEX idx_employee_projects_project_id ON employee_projects (project_id);
CREATE INDEX idx_audit_log_table_name ON audit_log (table_name);

-- -------------------------------------------------------------------------
-- SECTION 9: ADDITIONAL COLUMN VIA ALTER TABLE (AUTOCOMMIT, NOT A VIEW)
-- -------------------------------------------------------------------------

ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(100);

-- -------------------------------------------------------------------------
-- SECTION 10: REVOKE DEFAULT PRIVILEGES
-- -------------------------------------------------------------------------

REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON projects FROM PUBLIC;
REVOKE ALL ON employee_projects FROM PUBLIC;
REVOKE ALL ON audit_log FROM PUBLIC;

-- -------------------------------------------------------------------------
-- SECTION 11: GRANT PRIVILEGES TO hr_admin (FULL ACCESS)
-- -------------------------------------------------------------------------

GRANT ALL PRIVILEGES ON departments TO hr_admin;
GRANT ALL PRIVILEGES ON employees TO hr_admin;
GRANT ALL PRIVILEGES ON projects TO hr_admin;
GRANT ALL PRIVILEGES ON employee_projects TO hr_admin;
GRANT ALL PRIVILEGES ON audit_log TO hr_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_admin;

-- -------------------------------------------------------------------------
-- SECTION 12: GRANT PRIVILEGES TO hr_writer (READ + WRITE, NO DELETE ON AUDIT)
-- -------------------------------------------------------------------------

GRANT SELECT, INSERT, UPDATE ON departments TO hr_writer;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_writer;
GRANT SELECT, INSERT, UPDATE ON projects TO hr_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO hr_writer;
GRANT SELECT, INSERT ON audit_log TO hr_writer;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO hr_writer;

-- -------------------------------------------------------------------------
-- SECTION 13: GRANT PRIVILEGES TO hr_readonly (READ-ONLY ACCESS)
-- -------------------------------------------------------------------------

GRANT SELECT ON departments TO hr_readonly;
GRANT SELECT ON employees TO hr_readonly;
GRANT SELECT ON projects TO hr_readonly;
GRANT SELECT ON employee_projects TO hr_readonly;
GRANT SELECT ON audit_log TO hr_readonly;

-- -------------------------------------------------------------------------
-- SECTION 14: GRANT PRIVILEGES TO hr_auditor (AUDIT TABLE ONLY)
-- -------------------------------------------------------------------------

GRANT SELECT ON audit_log TO hr_auditor;
GRANT SELECT ON employees TO hr_auditor;
GRANT SELECT ON departments TO hr_auditor;

-- -------------------------------------------------------------------------
-- SECTION 15: SEED DATA FOR DEPARTMENTS
-- -------------------------------------------------------------------------

INSERT INTO departments (department_name, location, cost_center_code, is_active)
VALUES
    ('Engineering', 'Building A, Floor 3', 'CC-ENG-001', TRUE),
    ('Human Resources', 'Building B, Floor 1', 'CC-HR-002', TRUE),
    ('Finance', 'Building B, Floor 2', 'CC-FIN-003', TRUE),
    ('Marketing', 'Building C, Floor 1', 'CC-MKT-004', TRUE),
    ('Operations', 'Building A, Floor 1', 'CC-OPS-005', TRUE);

-- -------------------------------------------------------------------------
-- SECTION 16: SEED DATA FOR EMPLOYEES
-- -------------------------------------------------------------------------

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, salary, department_id, employment_status)
VALUES
    ('Alice', 'Johnson', 'alice.johnson@example.com', '555-0101', '2019-03-15', 95000.00, 1, 'active'),
    ('Bob', 'Smith', 'bob.smith@example.com', '555-0102', '2020-06-01', 72000.00, 2, 'active'),
    ('Carol', 'Williams', 'carol.williams@example.com', '555-0103', '2018-11-20', 88000.00, 3, 'active'),
    ('David', 'Brown', 'david.brown@example.com', '555-0104', '2021-01-10', 67000.00, 4, 'active'),
    ('Eva', 'Davis', 'eva.davis@example.com', '555-0105', '2022-04-05', 71000.00, 5, 'active');

-- -------------------------------------------------------------------------
-- SECTION 17: SEED DATA FOR PROJECTS
-- -------------------------------------------------------------------------

INSERT INTO projects (project_name, project_code, department_id, start_date, end_date, budget, project_status)
VALUES
    ('Platform Migration', 'PRJ-1001', 1, '2023-01-01', '2023-12-31', 250000.00, 'in_progress'),
    ('Recruitment Overhaul', 'PRJ-1002', 2, '2023-02-15', NULL, 80000.00, 'in_progress'),
    ('Budget Automation', 'PRJ-1003', 3, '2023-03-01', '2023-09-30', 120000.00, 'completed');

-- -------------------------------------------------------------------------
-- SECTION 18: SEED DATA FOR EMPLOYEE_PROJECTS
-- -------------------------------------------------------------------------

INSERT INTO employee_projects (employee_id, project_id, role_on_project, assigned_date, hours_allocated)
VALUES
    (1, 1, 'Lead Engineer', '2023-01-05', 400.00),
    (2, 2, 'HR Coordinator', '2023-02-20', 150.00),
    (3, 3, 'Financial Analyst', '2023-03-05', 200.00);

-- =========================================================================
-- END OF MIGRATION
-- =========================================================================