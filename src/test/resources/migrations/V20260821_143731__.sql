-- ============================================================
-- Complex Migration Script for PostgreSQL 16
-- Creates a Company Management System with Users & Permissions
-- ============================================================

-- ============================================================
-- SECTION 1: DROP EXISTING TABLES (IF EXISTS) BEFORE RECREATION
-- ============================================================

DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS payroll_records;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_locations;
DROP TABLE IF EXISTS audit_log;

-- ============================================================
-- SECTION 2: CREATE CORE TABLES
-- ============================================================

CREATE TABLE company_locations (
    location_id SERIAL PRIMARY KEY,
    location_name VARCHAR(150) NOT NULL,
    address_line1 VARCHAR(255) NOT NULL,
    address_line2 VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100) NOT NULL,
    is_headquarters BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    department_code VARCHAR(20) NOT NULL,
    location_id INTEGER REFERENCES company_locations(location_id),
    budget NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    established_date DATE NOT NULL DEFAULT CURRENT_DATE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(150) NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    manager_id INTEGER REFERENCES employees(employee_id),
    salary NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_code VARCHAR(30) NOT NULL UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    start_date DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    status VARCHAR(50) NOT NULL DEFAULT 'PLANNED',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    priority VARCHAR(20) NOT NULL DEFAULT 'MEDIUM',
    status VARCHAR(50) NOT NULL DEFAULT 'OPEN',
    due_date DATE,
    completed_at TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    role_in_project VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    allocation_percentage NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    assigned_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE payroll_records (
    payroll_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    pay_period_start DATE NOT NULL,
    pay_period_end DATE NOT NULL,
    gross_amount NUMERIC(12,2) NOT NULL,
    tax_amount NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    net_amount NUMERIC(12,2) NOT NULL,
    payment_date DATE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_log (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    changed_by VARCHAR(100),
    change_description TEXT,
    changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- SECTION 3: INSERT SAMPLE DATA
-- ============================================================

INSERT INTO company_locations (location_name, address_line1, city, state_province, postal_code, country, is_headquarters)
VALUES
    ('Main Campus', '123 Corporate Blvd', 'Metropolis', 'NY', '10001', 'USA', TRUE),
    ('West Coast Office', '456 Innovation Way', 'San Francisco', 'CA', '94105', 'USA', FALSE),
    ('European Hub', '789 Business Park', 'Berlin', 'Berlin', '10115', 'Germany', FALSE);

INSERT INTO departments (department_name, department_code, location_id, budget, established_date)
VALUES
    ('Engineering', 'ENG', 1, 5000000.00, '2015-01-15'),
    ('Human Resources', 'HR', 1, 800000.00, '2015-01-15'),
    ('Sales', 'SALES', 2, 3000000.00, '2016-03-01'),
    ('Marketing', 'MKT', 2, 1500000.00, '2016-06-01'),
    ('Finance', 'FIN', 1, 1200000.00, '2015-02-01');

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, job_title, department_id, manager_id, salary)
VALUES
    ('Alice', 'Johnson', 'alice.johnson@company.com', '+1-555-1001', '2015-02-01', 'CTO', 1, NULL, 220000.00),
    ('Bob', 'Smith', 'bob.smith@company.com', '+1-555-1002', '2016-04-15', 'Engineering Manager', 1, 1, 160000.00),
    ('Carla', 'Diaz', 'carla.diaz@company.com', '+1-555-1003', '2017-07-20', 'Senior Software Engineer', 1, 2, 135000.00),
    ('David', 'Lee', 'david.lee@company.com', '+1-555-1004', '2018-01-10', 'HR Director', 2, NULL, 145000.00),
    ('Eva', 'Brown', 'eva.brown@company.com', '+1-555-1005', '2019-03-05', 'Sales Manager', 3, NULL, 130000.00);

INSERT INTO projects (project_name, project_code, department_id, start_date, end_date, budget, status)
VALUES
    ('Next-Gen Platform', 'PRJ-001', 1, '2023-01-01', '2024-12-31', 2000000.00, 'IN_PROGRESS'),
    ('HR Portal Revamp', 'PRJ-002', 2, '2023-05-01', '2023-12-31', 300000.00, 'COMPLETED'),
    ('Q4 Sales Campaign', 'PRJ-003', 3, '2023-10-01', '2023-12-31', 500000.00, 'IN_PROGRESS');

INSERT INTO project_tasks (project_id, task_name, description, assigned_to, priority, status, due_date)
VALUES
    (1, 'Design Database Schema', 'Design the core schema for the new platform', 3, 'HIGH', 'COMPLETED', '2023-02-15'),
    (1, 'Implement API Layer', 'Build REST API endpoints', 2, 'HIGH', 'IN_PROGRESS', '2023-06-30'),
    (2, 'Migrate Legacy Data', 'Move HR data to new portal', 4, 'MEDIUM', 'COMPLETED', '2023-08-01'),
    (3, 'Prepare Campaign Materials', 'Create marketing assets', 5, 'MEDIUM', 'OPEN', '2023-11-15');

INSERT INTO employee_projects (employee_id, project_id, role_in_project, allocation_percentage)
VALUES
    (2, 1, 'LEAD', 60.00),
    (3, 1, 'CONTRIBUTOR', 80.00),
    (4, 2, 'LEAD', 50.00),
    (5, 3, 'LEAD', 70.00);

INSERT INTO payroll_records (employee_id, pay_period_start, pay_period_end, gross_amount, tax_amount, net_amount, payment_date)
VALUES
    (1, '2023-09-01', '2023-09-30', 18333.33, 5500.00, 12833.33, '2023-10-01'),
    (2, '2023-09-01', '2023-09-30', 13333.33, 4000.00, 9333.33, '2023-10-01'),
    (3, '2023-09-01', '2023-09-30', 11250.00, 3375.00, 7875.00, '2023-10-01');

-- ============================================================
-- SECTION 4: CREATE DATABASE ROLES (USERS) SAFELY
-- ============================================================

DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_hr_manager;
DROP ROLE IF EXISTS app_finance_officer;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_hr_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_finance_officer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ============================================================
-- SECTION 5: GRANT AND REVOKE PERMISSIONS
-- ============================================================

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM app_readonly;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM app_hr_manager;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM app_finance_officer;

GRANT CONNECT ON DATABASE postgres TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;

GRANT CONNECT ON DATABASE postgres TO app_hr_manager;
GRANT USAGE ON SCHEMA public TO app_hr_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO app_hr_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO app_hr_manager;
GRANT SELECT ON company_locations TO app_hr_manager;
GRANT SELECT, INSERT ON audit_log TO app_hr_manager;

GRANT CONNECT ON DATABASE postgres TO app_finance_officer;
GRANT USAGE ON SCHEMA public TO app_finance_officer;
GRANT SELECT, INSERT, UPDATE ON payroll_records TO app_finance_officer;
GRANT SELECT ON employees TO app_finance_officer;
GRANT SELECT ON departments TO app_finance_officer;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

-- ============================================================
-- SECTION 6: ALTER TABLE STATEMENTS (AUTOCOMMIT, NO CHECK CONSTRAINTS)
-- ============================================================

ALTER TABLE employees ADD COLUMN IF NOT EXISTS employee_uuid UUID DEFAULT gen_random_uuid();
ALTER TABLE departments ADD COLUMN IF NOT EXISTS cost_center_code VARCHAR(30);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_confidential BOOLEAN NOT NULL DEFAULT FALSE;

-- ============================================================
-- SECTION 7: FINAL AUDIT LOG ENTRY FOR MIGRATION TRACKING
-- ============================================================

INSERT INTO audit_log (table_name, operation_type, changed_by, change_description)
VALUES
    ('migration_script', 'INITIAL_LOAD', 'system_migration', 'Initial company management schema created with departments, employees, projects, payroll and permissions setup.'),
    ('roles', 'ROLE_CREATION', 'system_migration', 'Created roles: app_admin, app_readonly, app_hr_manager, app_finance_officer with appropriate grants.');