-- ============================================================
-- Complex Migration Script: Corporate Management System
-- Creates schema objects, roles/users, and permission grants
-- ============================================================

-- ------------------------------------------------------------
-- SECTION 1: Cleanup existing tables (idempotent re-creation)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- ------------------------------------------------------------
-- SECTION 2: Cleanup existing roles/users (idempotent)
-- ------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin;
DROP ROLE IF EXISTS project_manager;
DROP ROLE IF EXISTS readonly_user;
DROP ROLE IF EXISTS app_service;

-- ------------------------------------------------------------
-- SECTION 3: Create core tables
-- ------------------------------------------------------------
CREATE TABLE departments (
    department_id       SERIAL PRIMARY KEY,
    department_name      VARCHAR(120) NOT NULL,
    department_code      VARCHAR(20) NOT NULL UNIQUE,
    location_city         VARCHAR(100),
    location_country      VARCHAR(100),
    established_date      DATE,
    annual_budget          NUMERIC(14,2) DEFAULT 0,
    is_active               BOOLEAN DEFAULT TRUE,
    created_at              TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at              TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id           SERIAL PRIMARY KEY,
    first_name             VARCHAR(80) NOT NULL,
    last_name              VARCHAR(80) NOT NULL,
    email_address           VARCHAR(150) NOT NULL UNIQUE,
    phone_number            VARCHAR(30),
    hire_date               DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title                VARCHAR(100),
    salary                   NUMERIC(12,2) DEFAULT 0,
    department_id           INTEGER,
    manager_id               INTEGER,
    is_full_time              BOOLEAN DEFAULT TRUE,
    created_at                TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at                TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employees_department
        FOREIGN KEY (department_id) REFERENCES departments(department_id),
    CONSTRAINT fk_employees_manager
        FOREIGN KEY (manager_id) REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id             SERIAL PRIMARY KEY,
    project_name             VARCHAR(150) NOT NULL,
    project_description      TEXT,
    start_date                 DATE NOT NULL,
    end_date                   DATE,
    project_status              VARCHAR(30) DEFAULT 'PLANNED',
    total_budget                 NUMERIC(14,2) DEFAULT 0,
    lead_department_id           INTEGER,
    created_at                    TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at                    TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_projects_department
        FOREIGN KEY (lead_department_id) REFERENCES departments(department_id)
);

CREATE TABLE employee_projects (
    employee_project_id       SERIAL PRIMARY KEY,
    employee_id                 INTEGER NOT NULL,
    project_id                   INTEGER NOT NULL,
    role_in_project               VARCHAR(100),
    allocation_percentage           NUMERIC(5,2) DEFAULT 100.00,
    assigned_at                      TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_ep_employee
        FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    CONSTRAINT fk_ep_project
        FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT uq_employee_project UNIQUE (employee_id, project_id)
);

CREATE TABLE audit_log (
    audit_id                SERIAL PRIMARY KEY,
    table_name                VARCHAR(100) NOT NULL,
    operation_type              VARCHAR(20) NOT NULL,
    record_id                    INTEGER,
    changed_by                     VARCHAR(100),
    change_description             TEXT,
    changed_at                      TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- SECTION 4: Extend tables with additional columns (ALTER TABLE)
-- ------------------------------------------------------------
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(150);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(30);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'MEDIUM';
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(30);

-- ------------------------------------------------------------
-- SECTION 5: Create application roles and login users
-- ------------------------------------------------------------
CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE project_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_service WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- SECTION 6: Grant schema level access
-- ------------------------------------------------------------
GRANT USAGE ON SCHEMA public TO hr_admin;
GRANT USAGE ON SCHEMA public TO project_manager;
GRANT USAGE ON SCHEMA public TO readonly_user;
GRANT USAGE ON SCHEMA public TO app_service;

-- ------------------------------------------------------------
-- SECTION 7: Grant table level privileges - hr_admin (full HR data control)
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_admin;
GRANT SELECT ON projects TO hr_admin;
GRANT SELECT ON employee_projects TO hr_admin;
GRANT SELECT, INSERT ON audit_log TO hr_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_admin;

-- ------------------------------------------------------------
-- SECTION 8: Grant table level privileges - project_manager
-- ------------------------------------------------------------
GRANT SELECT ON departments TO project_manager;
GRANT SELECT ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO project_manager;
GRANT SELECT, INSERT ON audit_log TO project_manager;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO project_manager;
GRANT USAGE, SELECT ON SEQUENCE employee_projects_employee_project_id_seq TO project_manager;

-- ------------------------------------------------------------
-- SECTION 9: Grant table level privileges - readonly_user
-- ------------------------------------------------------------
GRANT SELECT ON departments TO readonly_user;
GRANT SELECT ON employees TO readonly_user;
GRANT SELECT ON projects TO readonly_user;
GRANT SELECT ON employee_projects TO readonly_user;
GRANT SELECT ON audit_log TO readonly_user;

-- ------------------------------------------------------------
-- SECTION 10: Grant table level privileges - app_service (backend service account)
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE ON departments TO app_service;
GRANT SELECT, INSERT, UPDATE ON employees TO app_service;
GRANT SELECT, INSERT, UPDATE ON projects TO app_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO app_service;
GRANT SELECT, INSERT ON audit_log TO app_service;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_service;

-- ------------------------------------------------------------
-- SECTION 11: Revoke unwanted default privileges for safety
-- ------------------------------------------------------------
REVOKE DELETE ON departments FROM app_service;
REVOKE DELETE ON employees FROM readonly_user;
REVOKE DELETE ON projects FROM readonly_user;
REVOKE INSERT, UPDATE, DELETE ON audit_log FROM readonly_user;
REVOKE ALL ON audit_log FROM project_manager;
GRANT SELECT, INSERT ON audit_log TO project_manager;

-- ------------------------------------------------------------
-- SECTION 12: Insert baseline reference data
-- ------------------------------------------------------------
INSERT INTO departments (department_name, department_code, location_city, location_country, established_date, annual_budget, cost_center_code)
VALUES
    ('Human Resources', 'HR001', 'Berlin', 'Germany', '2010-01-15', 500000.00, 'CC-HR-01'),
    ('Engineering', 'ENG001', 'Munich', 'Germany', '2008-03-22', 2500000.00, 'CC-ENG-01'),
    ('Sales', 'SLS001', 'Hamburg', 'Germany', '2012-07-01', 1200000.00, 'CC-SLS-01'),
    ('Marketing', 'MKT001', 'Frankfurt', 'Germany', '2015-11-10', 800000.00, 'CC-MKT-01');

INSERT INTO employees (first_name, last_name, email_address, phone_number, hire_date, job_title, salary, department_id)
VALUES
    ('Anna', 'Schmidt', 'anna.schmidt@example.com', '+49-30-1234567', '2018-05-01', 'HR Manager', 65000.00, 1),
    ('Lukas', 'Fischer', 'lukas.fischer@example.com', '+49-89-2345678', '2016-09-15', 'Senior Engineer', 78000.00, 2),
    ('Sophie', 'Weber', 'sophie.weber@example.com', '+49-40-3456789', '2019-02-20', 'Sales Executive', 58000.00, 3),
    ('Max', 'Wagner', 'max.wagner@example.com', '+49-69-4567890', '2020-06-30', 'Marketing Specialist', 52000.00, 4);

INSERT INTO projects (project_name, project_description, start_date, end_date, project_status, total_budget, lead_department_id)
VALUES
    ('Digital Transformation Initiative', 'Company wide digitalization effort', '2022-01-01', '2023-12-31', 'IN_PROGRESS', 450000.00, 2),
    ('Q3 Sales Campaign', 'Regional sales boost campaign', '2023-07-01', '2023-09-30', 'COMPLETED', 120000.00, 3);

INSERT INTO employee_projects (employee_id, project_id, role_in_project, allocation_percentage)
VALUES
    (2, 1, 'Lead Developer', 80.00),
    (3, 2, 'Sales Coordinator', 60.00);

-- ------------------------------------------------------------
-- SECTION 13: Record migration completion in audit log
-- ------------------------------------------------------------
INSERT INTO audit_log (table_name, operation_type, record_id, changed_by, change_description)
VALUES
    ('MIGRATION', 'CREATE', 0, 'system', 'Initial migration executed: schema, roles, permissions, and seed data created successfully.');