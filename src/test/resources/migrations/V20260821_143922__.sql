-- ==========================================
-- Roles and Users Setup
-- ==========================================
DROP ROLE IF EXISTS hr_admin;
CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

DROP ROLE IF EXISTS hr_readonly;
CREATE ROLE hr_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_user;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS audit_service;
CREATE ROLE audit_service WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ==========================================
-- NOTE: CREATE DATABASE / DROP DATABASE statements have been
-- intentionally removed from this migration because PostgreSQL
-- does not allow DROP DATABASE or CREATE DATABASE to run inside
-- a pipelined/transactional batch (they must run as standalone,
-- autocommitted statements outside of any transaction block).
-- All objects below are therefore created inside the current
-- database using a dedicated schema instead.
-- ==========================================

-- ==========================================
-- Schema Setup
-- ==========================================
DROP SCHEMA IF EXISTS corporate_hr;
CREATE SCHEMA corporate_hr;

-- ==========================================
-- Drop Existing Tables (children first, safe due to fresh schema)
-- ==========================================
DROP TABLE IF EXISTS corporate_hr.employee_projects;
DROP TABLE IF EXISTS corporate_hr.audit_log;
DROP TABLE IF EXISTS corporate_hr.employees;
DROP TABLE IF EXISTS corporate_hr.projects;
DROP TABLE IF EXISTS corporate_hr.departments;

-- ==========================================
-- Table: departments
-- ==========================================
CREATE TABLE corporate_hr.departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_code CHAR(5) NOT NULL,
    location VARCHAR(200),
    established_date DATE NOT NULL DEFAULT CURRENT_DATE,
    annual_budget NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================
-- Table: employees
-- ==========================================
CREATE TABLE corporate_hr.employees (
    employee_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(120) NOT NULL,
    salary NUMERIC(12,2) NOT NULL CHECK (salary >= 0),
    department_id INTEGER,
    manager_id BIGINT,
    is_remote BOOLEAN NOT NULL DEFAULT FALSE,
    performance_score NUMERIC(4,2) DEFAULT 0.00,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================
-- Table: projects
-- ==========================================
CREATE TABLE corporate_hr.projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_code VARCHAR(30) NOT NULL UNIQUE,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    status VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    lead_department_id INTEGER,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================
-- Table: employee_projects (junction table)
-- ==========================================
CREATE TABLE corporate_hr.employee_projects (
    employee_id BIGINT NOT NULL,
    project_id INTEGER NOT NULL,
    role_on_project VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    allocation_percentage NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    assigned_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

-- ==========================================
-- Table: audit_log
-- ==========================================
CREATE TABLE corporate_hr.audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    changed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);

-- ==========================================
-- Foreign Key Constraints
-- ==========================================
ALTER TABLE corporate_hr.employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES corporate_hr.departments (department_id);

ALTER TABLE corporate_hr.employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES corporate_hr.employees (employee_id);

ALTER TABLE corporate_hr.projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (lead_department_id) REFERENCES corporate_hr.departments (department_id);

ALTER TABLE corporate_hr.employee_projects
    ADD CONSTRAINT fk_empproj_employee
    FOREIGN KEY (employee_id) REFERENCES corporate_hr.employees (employee_id);

ALTER TABLE corporate_hr.employee_projects
    ADD CONSTRAINT fk_empproj_project
    FOREIGN KEY (project_id) REFERENCES corporate_hr.projects (project_id);

-- ==========================================
-- Indexes for Performance
-- ==========================================
CREATE INDEX idx_employees_department_id ON corporate_hr.employees (department_id);
CREATE INDEX idx_employees_manager_id ON corporate_hr.employees (manager_id);
CREATE INDEX idx_projects_lead_department_id ON corporate_hr.projects (lead_department_id);
CREATE INDEX idx_audit_log_table_name ON corporate_hr.audit_log (table_name);
CREATE INDEX idx_employee_projects_project_id ON corporate_hr.employee_projects (project_id);

-- ==========================================
-- Permission Grants
-- ==========================================
GRANT USAGE ON SCHEMA corporate_hr TO hr_admin, hr_readonly, app_user, audit_service;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA corporate_hr TO hr_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA corporate_hr TO hr_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA corporate_hr TO hr_readonly;

GRANT SELECT, INSERT, UPDATE ON corporate_hr.employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON corporate_hr.projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON corporate_hr.employee_projects TO app_user;
GRANT SELECT ON corporate_hr.departments TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corporate_hr TO app_user;

GRANT SELECT, INSERT ON corporate_hr.audit_log TO audit_service;
GRANT USAGE, SELECT ON corporate_hr.audit_log_audit_id_seq TO audit_service;

REVOKE ALL PRIVILEGES ON corporate_hr.audit_log FROM hr_readonly;
REVOKE ALL PRIVILEGES ON corporate_hr.employees FROM PUBLIC;
REVOKE ALL PRIVILEGES ON corporate_hr.projects FROM PUBLIC;

-- ==========================================
-- Seed Sample Data
-- ==========================================
INSERT INTO corporate_hr.departments (department_name, department_code, location, annual_budget) VALUES
    ('Engineering', 'ENG01', 'Berlin, Germany', 2500000.00),
    ('Human Resources', 'HR001', 'Vienna, Austria', 450000.00),
    ('Sales', 'SAL01', 'Zurich, Switzerland', 1200000.00),
    ('Finance', 'FIN01', 'Munich, Germany', 900000.00);

INSERT INTO corporate_hr.employees (first_name, last_name, email, job_title, salary, department_id) VALUES
    ('Anna', 'Keller', 'anna.keller@example.com', 'Senior Software Engineer', 95000.00, 1),
    ('Marco', 'Beltrami', 'marco.beltrami@example.com', 'HR Manager', 72000.00, 2),
    ('Lena', 'Fischer', 'lena.fischer@example.com', 'Sales Executive', 68000.00, 3),
    ('Peter', 'Novak', 'peter.novak@example.com', 'Financial Analyst', 71000.00, 4);

INSERT INTO corporate_hr.projects (project_name, project_code, start_date, budget, lead_department_id) VALUES
    ('Cloud Migration Initiative', 'PRJ-CLOUD-01', '2024-01-15', 350000.00, 1),
    ('Employee Wellness Program', 'PRJ-HRW-02', '2024-03-01', 80000.00, 2);

INSERT INTO corporate_hr.employee_projects (employee_id, project_id, role_on_project, allocation_percentage) VALUES
    (1, 1, 'TECH LEAD', 60.00),
    (2, 2, 'PROGRAM MANAGER', 40.00);