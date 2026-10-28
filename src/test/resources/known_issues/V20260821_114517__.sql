-- ============================================================
-- Complex Migration Script: Corporate Analytics Platform
-- Creates a dedicated database, schema, multiple related tables,
-- several roles/users with distinct privilege levels, and seed data.
-- ============================================================

-- ------------------------------------------------------------
-- 1. Create a fresh dedicated database for this platform
-- ------------------------------------------------------------
DROP DATABASE IF EXISTS corporate_analytics;
CREATE DATABASE corporate_analytics;
COMMIT;

-- ------------------------------------------------------------
-- 2. Recreate the working schema
-- ------------------------------------------------------------
DROP SCHEMA IF EXISTS hr_management;
CREATE SCHEMA hr_management;
COMMIT;

-- ------------------------------------------------------------
-- 3. Drop existing tables (child tables first, respecting FKs)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS hr_management.audit_log;
DROP TABLE IF EXISTS hr_management.task_assignments;
DROP TABLE IF EXISTS hr_management.tasks;
DROP TABLE IF EXISTS hr_management.project_members;
DROP TABLE IF EXISTS hr_management.projects;
DROP TABLE IF EXISTS hr_management.employees;
DROP TABLE IF EXISTS hr_management.departments;
DROP TABLE IF EXISTS hr_management.company_locations;
COMMIT;

-- ------------------------------------------------------------
-- 4. Create base reference table: company_locations
-- ------------------------------------------------------------
CREATE TABLE hr_management.company_locations (
    location_id SERIAL PRIMARY KEY,
    location_name VARCHAR(150) NOT NULL,
    address_line_one VARCHAR(255) NOT NULL,
    address_line_two VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100),
    postal_code VARCHAR(20),
    country_code CHAR(2) NOT NULL,
    is_headquarters BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- 5. Departments table, linked to a location
-- ------------------------------------------------------------
CREATE TABLE hr_management.departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    department_code VARCHAR(20) NOT NULL,
    location_id INTEGER REFERENCES hr_management.company_locations(location_id),
    annual_budget NUMERIC(14,2) DEFAULT 0.00,
    established_date DATE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- 6. Employees table with a self referencing manager relationship
-- ------------------------------------------------------------
CREATE TABLE hr_management.employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(150),
    salary NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    department_id INTEGER REFERENCES hr_management.departments(department_id),
    manager_id INTEGER,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employee_manager FOREIGN KEY (manager_id) REFERENCES hr_management.employees(employee_id)
);

-- ------------------------------------------------------------
-- 7. Projects table
-- ------------------------------------------------------------
CREATE TABLE hr_management.projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    department_id INTEGER REFERENCES hr_management.departments(department_id),
    start_date DATE NOT NULL,
    end_date DATE,
    project_status VARCHAR(50) NOT NULL DEFAULT 'PLANNED',
    budget_allocated NUMERIC(14,2) DEFAULT 0.00,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- 8. Project members junction table
-- ------------------------------------------------------------
CREATE TABLE hr_management.project_members (
    project_member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES hr_management.projects(project_id),
    employee_id INTEGER NOT NULL REFERENCES hr_management.employees(employee_id),
    role_in_project VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    joined_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    left_at TIMESTAMP WITHOUT TIME ZONE
);

-- ------------------------------------------------------------
-- 9. Tasks table
-- ------------------------------------------------------------
CREATE TABLE hr_management.tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES hr_management.projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    task_priority SMALLINT NOT NULL DEFAULT 3,
    task_status VARCHAR(50) NOT NULL DEFAULT 'OPEN',
    due_date DATE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- 10. Task assignments junction table
-- ------------------------------------------------------------
CREATE TABLE hr_management.task_assignments (
    task_assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES hr_management.tasks(task_id),
    employee_id INTEGER NOT NULL REFERENCES hr_management.employees(employee_id),
    assigned_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    completed_at TIMESTAMP WITHOUT TIME ZONE
);

-- ------------------------------------------------------------
-- 11. Audit log table
-- ------------------------------------------------------------
CREATE TABLE hr_management.audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    changed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);
COMMIT;

-- ------------------------------------------------------------
-- 12. Helpful indexes for common lookups
-- ------------------------------------------------------------
DROP INDEX IF EXISTS hr_management.idx_employees_department;
CREATE INDEX idx_employees_department ON hr_management.employees(department_id);

DROP INDEX IF EXISTS hr_management.idx_employees_manager;
CREATE INDEX idx_employees_manager ON hr_management.employees(manager_id);

DROP INDEX IF EXISTS hr_management.idx_tasks_project;
CREATE INDEX idx_tasks_project ON hr_management.tasks(project_id);

DROP INDEX IF EXISTS hr_management.idx_project_members_employee;
CREATE INDEX idx_project_members_employee ON hr_management.project_members(employee_id);
COMMIT;

-- ------------------------------------------------------------
-- 13. Additional columns applied via autocommit ALTER TABLE
-- ------------------------------------------------------------
ALTER TABLE hr_management.employees ADD COLUMN IF NOT EXISTS employee_notes TEXT;
ALTER TABLE hr_management.projects ADD COLUMN IF NOT EXISTS project_priority SMALLINT NOT NULL DEFAULT 5;
COMMIT;

-- ------------------------------------------------------------
-- 14. Roles and users with distinct responsibilities
-- ------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin_role;
CREATE ROLE hr_admin_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

DROP ROLE IF EXISTS hr_readonly_role;
CREATE ROLE hr_readonly_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_app_service;
CREATE ROLE hr_app_service WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_project_manager_role;
CREATE ROLE hr_project_manager_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
COMMIT;

-- ------------------------------------------------------------
-- 15. Schema level and table level privilege assignments
-- ------------------------------------------------------------
GRANT USAGE ON SCHEMA hr_management TO hr_admin_role, hr_readonly_role, hr_app_service, hr_project_manager_role;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA hr_management TO hr_admin_role;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA hr_management TO hr_admin_role;

GRANT SELECT ON ALL TABLES IN SCHEMA hr_management TO hr_readonly_role;

GRANT SELECT, INSERT, UPDATE ON hr_management.employees TO hr_app_service;
GRANT SELECT, INSERT, UPDATE ON hr_management.departments TO hr_app_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON hr_management.projects TO hr_app_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON hr_management.tasks TO hr_app_service;
GRANT SELECT, INSERT ON hr_management.audit_log TO hr_app_service;

GRANT SELECT, INSERT, UPDATE ON hr_management.projects TO hr_project_manager_role;
GRANT SELECT, INSERT, UPDATE ON hr_management.tasks TO hr_project_manager_role;
GRANT SELECT, INSERT, UPDATE ON hr_management.project_members TO hr_project_manager_role;
GRANT SELECT, INSERT, UPDATE ON hr_management.task_assignments TO hr_project_manager_role;
GRANT SELECT ON hr_management.employees TO hr_project_manager_role;
GRANT SELECT ON hr_management.departments TO hr_project_manager_role;

REVOKE DELETE ON hr_management.employees FROM hr_app_service;
REVOKE ALL PRIVILEGES ON hr_management.audit_log FROM hr_readonly_role;
COMMIT;

-- ------------------------------------------------------------
-- 16. Seed data: company locations
-- ------------------------------------------------------------
INSERT INTO hr_management.company_locations (location_name, address_line_one, city, state_province, postal_code, country_code, is_headquarters)
VALUES
    ('Headquarters', '123 Main Street', 'Metropolis', 'NY', '10001', 'US', TRUE),
    ('West Coast Office', '456 Pacific Avenue', 'San Francisco', 'CA', '94102', 'US', FALSE),
    ('European Branch', '789 Rue de Paris', 'Paris', NULL, '75001', 'FR', FALSE);

-- ------------------------------------------------------------
-- 17. Seed data: departments
-- ------------------------------------------------------------
INSERT INTO hr_management.departments (department_name, department_code, location_id, annual_budget, established_date)
VALUES
    ('Engineering', 'ENG', 1, 5000000.00, '2015-01-01'),
    ('Human Resources', 'HR', 1, 1200000.00, '2015-01-01'),
    ('Sales', 'SALES', 2, 3000000.00, '2016-06-15'),
    ('Marketing', 'MKT', 2, 2000000.00, '2017-03-10');

-- ------------------------------------------------------------
-- 18. Seed data: employees
-- ------------------------------------------------------------
INSERT INTO hr_management.employees (first_name, last_name, email_address, phone_number, hire_date, job_title, salary, department_id, manager_id, is_active)
VALUES
    ('Alice', 'Johnson', 'alice.johnson@example.com', '+1-555-1010', '2016-02-01', 'VP of Engineering', 185000.00, 1, NULL, TRUE),
    ('Bob', 'Smith', 'bob.smith@example.com', '+1-555-1011', '2017-05-12', 'Senior Software Engineer', 145000.00, 1, 1, TRUE),
    ('Carol', 'Davis', 'carol.davis@example.com', '+1-555-1012', '2018-08-23', 'HR Manager', 110000.00, 2, NULL, TRUE),
    ('David', 'Martinez', 'david.martinez@example.com', '+1-555-1013', '2019-11-05', 'Sales Director', 130000.00, 3, NULL, TRUE),
    ('Eva', 'Chen', 'eva.chen@example.com', '+1-555-1014', '2020-03-19', 'Marketing Specialist', 95000.00, 4, NULL, TRUE);

-- ------------------------------------------------------------
-- 19. Seed data: projects
-- ------------------------------------------------------------
INSERT INTO hr_management.projects (project_name, project_description, department_id, start_date, end_date, project_status, budget_allocated)
VALUES
    ('Next-Gen Platform', 'Building the next generation cloud platform for internal use across all business units.', 1, '2022-01-10', NULL, 'IN_PROGRESS', 750000.00),
    ('Talent Acquisition Overhaul', 'Revamping the recruitment pipeline and onboarding process to reduce time to hire.', 2, '2022-04-01', '2022-12-31', 'COMPLETED', 150000.00),
    ('Global Sales Expansion', 'Expanding sales operations into new international markets including EMEA and APAC.', 3, '2023-01-15', NULL, 'IN_PROGRESS', 500000.00);

-- ------------------------------------------------------------
-- 20. Seed data: project members
-- ------------------------------------------------------------
INSERT INTO hr_management.project_members (project_id, employee_id, role_in_project)
VALUES
    (1, 1, 'PROJECT_SPONSOR'),
    (1, 2, 'LEAD_DEVELOPER'),
    (2, 3, 'PROJECT_MANAGER'),
    (3, 4, 'PROJECT_MANAGER'),
    (3, 5, 'CONTRIBUTOR');

-- ------------------------------------------------------------
-- 21. Seed data: tasks
-- ------------------------------------------------------------
INSERT INTO hr_management.tasks (project_id, task_title, task_description, task_priority, task_status, due_date)
VALUES
    (1, 'Design Database Schema', 'Design and review the new platform database schema with all stakeholders.', 1, 'COMPLETED', '2022-02-15'),
    (1, 'Implement API Gateway', 'Develop the API gateway service responsible for routing platform traffic.', 2, 'IN_PROGRESS', '2023-06-30'),
    (2, 'Redesign Onboarding Flow', 'Create a new streamlined onboarding process for incoming employees.', 2, 'COMPLETED', '2022-08-01'),
    (3, 'Market Research EU', 'Conduct comprehensive market research for the European expansion effort.', 1, 'IN_PROGRESS', '2023-09-30');

-- ------------------------------------------------------------
-- 22. Seed data: task assignments
-- ------------------------------------------------------------
INSERT INTO hr_management.task_assignments (task_id, employee_id)
VALUES
    (1, 2),
    (2, 2),
    (3, 3),
    (4, 4),
    (4, 5);
COMMIT;