-- ============================================================
-- COMPLEX POSTGRESQL 16 MIGRATION SCRIPT
-- Company Management System: Departments, Employees, Projects
-- ============================================================

-- ------------------------------------------------------------
-- STEP 1: Create a fresh database for this migration
-- ------------------------------------------------------------
DROP DATABASE IF EXISTS company_management_db;
CREATE DATABASE company_management_db;

-- ------------------------------------------------------------
-- STEP 2: Drop and recreate application roles/users
-- ------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin;
CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_readonly;
CREATE ROLE hr_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_service_user;
CREATE ROLE app_service_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS payroll_auditor;
CREATE ROLE payroll_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

COMMIT;

-- ------------------------------------------------------------
-- STEP 3: Drop existing tables (dependency-safe order)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS salary_history;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

COMMIT;

-- ------------------------------------------------------------
-- STEP 4: Create core tables
-- ------------------------------------------------------------
CREATE TABLE departments (
    department_id       SERIAL PRIMARY KEY,
    department_name      VARCHAR(150) NOT NULL UNIQUE,
    location             VARCHAR(200),
    budget               NUMERIC(14,2) DEFAULT 0.00,
    is_active            BOOLEAN DEFAULT TRUE,
    created_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id          SERIAL PRIMARY KEY,
    first_name           VARCHAR(100) NOT NULL,
    last_name            VARCHAR(100) NOT NULL,
    email                VARCHAR(255) NOT NULL UNIQUE,
    hire_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    salary               NUMERIC(12,2) NOT NULL CHECK (salary >= 0),
    department_id        INTEGER,
    manager_id           INTEGER,
    is_terminated        BOOLEAN DEFAULT FALSE,
    created_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id           SERIAL PRIMARY KEY,
    project_name          VARCHAR(200) NOT NULL,
    start_date            DATE NOT NULL,
    end_date              DATE,
    budget                NUMERIC(14,2) DEFAULT 0.00,
    department_id         INTEGER,
    status                VARCHAR(50) DEFAULT 'PLANNED',
    created_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id         SERIAL PRIMARY KEY,
    employee_id           INTEGER NOT NULL,
    project_id            INTEGER NOT NULL,
    role_name             VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    hours_allocated       NUMERIC(6,2) DEFAULT 0.00,
    assigned_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE salary_history (
    history_id            SERIAL PRIMARY KEY,
    employee_id           INTEGER NOT NULL,
    old_salary            NUMERIC(12,2),
    new_salary            NUMERIC(12,2),
    change_reason         TEXT,
    change_date           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_log (
    log_id                SERIAL PRIMARY KEY,
    table_name            VARCHAR(100) NOT NULL,
    action_type           VARCHAR(50) NOT NULL,
    changed_by            VARCHAR(150),
    changed_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    details               TEXT
);

COMMIT;

-- ------------------------------------------------------------
-- STEP 5: Add Foreign Key Constraints via ALTER TABLE
-- ------------------------------------------------------------
ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES employees (employee_id);

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE project_assignments
    ADD CONSTRAINT fk_assignments_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE project_assignments
    ADD CONSTRAINT fk_assignments_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

ALTER TABLE salary_history
    ADD CONSTRAINT fk_salaryhistory_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

COMMIT;

-- ------------------------------------------------------------
-- STEP 6: Seed some initial data
-- ------------------------------------------------------------
INSERT INTO departments (department_name, location, budget)
VALUES
    ('Engineering', 'Building A, Floor 3', 500000.00),
    ('Human Resources', 'Building B, Floor 1', 120000.00),
    ('Finance', 'Building B, Floor 2', 250000.00),
    ('Marketing', 'Building C, Floor 1', 180000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id)
VALUES
    ('Alice', 'Nguyen', 'alice.nguyen@example.com', '2020-01-15', 95000.00, 1),
    ('Bob', 'Smith', 'bob.smith@example.com', '2019-03-22', 105000.00, 1),
    ('Carla', 'Rodriguez', 'carla.rodriguez@example.com', '2021-06-10', 72000.00, 2),
    ('David', 'Kim', 'david.kim@example.com', '2018-11-05', 88000.00, 3);

INSERT INTO projects (project_name, start_date, end_date, budget, department_id, status)
VALUES
    ('Internal Platform Revamp', '2023-01-01', '2023-12-31', 150000.00, 1, 'IN_PROGRESS'),
    ('Employee Wellness Program', '2023-02-01', NULL, 30000.00, 2, 'ONGOING');

INSERT INTO project_assignments (employee_id, project_id, role_name, hours_allocated)
VALUES
    (1, 1, 'LEAD_DEVELOPER', 400.00),
    (2, 1, 'DEVELOPER', 350.00),
    (3, 2, 'COORDINATOR', 200.00);

COMMIT;

-- ------------------------------------------------------------
-- STEP 7: Grant and Revoke Permissions
-- ------------------------------------------------------------
GRANT CONNECT ON DATABASE company_management_db TO hr_admin, hr_readonly, app_service_user, payroll_auditor;

GRANT USAGE ON SCHEMA public TO hr_admin, hr_readonly, app_service_user, payroll_auditor;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments, employees, projects, project_assignments TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON salary_history, audit_log TO hr_admin;

GRANT SELECT ON departments, employees, projects, project_assignments TO hr_readonly;

GRANT SELECT, INSERT ON project_assignments TO app_service_user;
GRANT SELECT ON departments, projects TO app_service_user;

GRANT SELECT ON salary_history TO payroll_auditor;
GRANT SELECT ON employees TO payroll_auditor;

REVOKE ALL ON salary_history FROM app_service_user;
REVOKE ALL ON audit_log FROM hr_readonly, app_service_user, payroll_auditor;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_admin;
GRANT USAGE, SELECT ON departments_department_id_seq TO app_service_user;
GRANT USAGE, SELECT ON project_assignments_assignment_id_seq TO app_service_user;

COMMIT;

-- ------------------------------------------------------------
-- STEP 8: Final verification comment block
-- ------------------------------------------------------------
INSERT INTO audit_log (table_name, action_type, changed_by, details)
VALUES ('ALL', 'MIGRATION_COMPLETE', 'system', 'Initial company management schema created successfully.');

COMMIT;