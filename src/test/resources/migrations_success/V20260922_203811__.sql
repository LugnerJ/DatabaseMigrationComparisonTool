-- ============================================================================
-- COMPLEX MIGRATION: Human Resources & Project Management System
-- This migration creates roles, tables, relationships, and permission sets
-- ============================================================================

-- ----------------------------------------------------------------------------
-- SECTION 1: CLEAN UP EXISTING ROLES (DROP IF EXISTS PATTERN)
-- ----------------------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin_role;
DROP ROLE IF EXISTS hr_readonly_role;
DROP ROLE IF EXISTS hr_app_service_role;
DROP ROLE IF EXISTS hr_auditor_role;

-- ----------------------------------------------------------------------------
-- SECTION 2: CREATE ROLES WITH SPECIFIC PRIVILEGES AND SECURE PASSWORDS
-- ----------------------------------------------------------------------------
CREATE ROLE hr_admin_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;
CREATE ROLE hr_readonly_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE hr_app_service_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE hr_auditor_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ----------------------------------------------------------------------------
-- SECTION 3: DROP EXISTING TABLES IN CORRECT DEPENDENCY ORDER
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS salary_history;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- ----------------------------------------------------------------------------
-- SECTION 4: CREATE CORE TABLE - DEPARTMENTS
-- ----------------------------------------------------------------------------
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    department_location VARCHAR(200),
    department_budget_amount NUMERIC(14,2) DEFAULT 0.00,
    department_head_name VARCHAR(150),
    is_department_active BOOLEAN DEFAULT TRUE,
    department_created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    department_notes TEXT
);

-- ----------------------------------------------------------------------------
-- SECTION 5: CREATE CORE TABLE - EMPLOYEES
-- ----------------------------------------------------------------------------
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(150),
    department_id INTEGER,
    manager_employee_id INTEGER,
    base_salary_amount NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    is_employee_active BOOLEAN DEFAULT TRUE,
    employment_type VARCHAR(50) DEFAULT 'FULL_TIME',
    employee_created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    employee_updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- ----------------------------------------------------------------------------
-- SECTION 6: CREATE CORE TABLE - PROJECTS
-- ----------------------------------------------------------------------------
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    project_start_date DATE,
    project_end_date DATE,
    project_budget_allocated NUMERIC(14,2) DEFAULT 0.00,
    department_id INTEGER,
    project_status VARCHAR(50) DEFAULT 'PLANNED',
    project_priority_level INTEGER DEFAULT 1,
    project_created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- ----------------------------------------------------------------------------
-- SECTION 7: CREATE ASSOCIATIVE TABLE - EMPLOYEE_PROJECTS
-- ----------------------------------------------------------------------------
CREATE TABLE employee_projects (
    employee_id INTEGER NOT NULL,
    project_id INTEGER NOT NULL,
    role_in_project VARCHAR(100) DEFAULT 'CONTRIBUTOR',
    hours_allocated_per_week NUMERIC(6,2) DEFAULT 0.00,
    assigned_date DATE DEFAULT CURRENT_DATE,
    is_lead_on_project BOOLEAN DEFAULT FALSE,
    PRIMARY KEY (employee_id, project_id)
);

-- ----------------------------------------------------------------------------
-- SECTION 8: CREATE HISTORICAL TABLE - SALARY_HISTORY
-- ----------------------------------------------------------------------------
CREATE TABLE salary_history (
    history_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL,
    previous_salary_amount NUMERIC(12,2),
    new_salary_amount NUMERIC(12,2) NOT NULL,
    salary_change_reason TEXT,
    salary_effective_date DATE DEFAULT CURRENT_DATE,
    changed_by_username VARCHAR(150),
    salary_history_created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- ----------------------------------------------------------------------------
-- SECTION 9: CREATE AUDIT TABLE - AUDIT_LOG
-- ----------------------------------------------------------------------------
CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    affected_table_name VARCHAR(150) NOT NULL,
    operation_type VARCHAR(50) NOT NULL,
    affected_record_id INTEGER,
    changed_data_snapshot TEXT,
    change_timestamp TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    changed_by_user VARCHAR(150) DEFAULT CURRENT_USER
);

-- ----------------------------------------------------------------------------
-- SECTION 10: ADD FOREIGN KEY CONSTRAINTS VIA ALTER TABLE (AUTOCOMMIT SAFE)
-- ----------------------------------------------------------------------------
ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_employee_id) REFERENCES employees (employee_id);

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_employee_projects_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_employee_projects_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

ALTER TABLE salary_history
    ADD CONSTRAINT fk_salary_history_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

-- ----------------------------------------------------------------------------
-- SECTION 11: REVOKE DEFAULT PUBLIC ACCESS FOR SECURITY HARDENING
-- ----------------------------------------------------------------------------
REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON projects FROM PUBLIC;
REVOKE ALL ON employee_projects FROM PUBLIC;
REVOKE ALL ON salary_history FROM PUBLIC;
REVOKE ALL ON audit_log FROM PUBLIC;

-- ----------------------------------------------------------------------------
-- SECTION 12: GRANT FULL PRIVILEGES TO ADMIN ROLE
-- ----------------------------------------------------------------------------
GRANT ALL PRIVILEGES ON departments TO hr_admin_role;
GRANT ALL PRIVILEGES ON employees TO hr_admin_role;
GRANT ALL PRIVILEGES ON projects TO hr_admin_role;
GRANT ALL PRIVILEGES ON employee_projects TO hr_admin_role;
GRANT ALL PRIVILEGES ON salary_history TO hr_admin_role;
GRANT ALL PRIVILEGES ON audit_log TO hr_admin_role;

-- ----------------------------------------------------------------------------
-- SECTION 13: GRANT READ-ONLY PRIVILEGES TO READONLY ROLE
-- ----------------------------------------------------------------------------
GRANT SELECT ON departments TO hr_readonly_role;
GRANT SELECT ON employees TO hr_readonly_role;
GRANT SELECT ON projects TO hr_readonly_role;
GRANT SELECT ON employee_projects TO hr_readonly_role;
GRANT SELECT ON salary_history TO hr_readonly_role;
GRANT SELECT ON audit_log TO hr_readonly_role;

-- ----------------------------------------------------------------------------
-- SECTION 14: GRANT LIMITED CRUD PRIVILEGES TO APPLICATION SERVICE ROLE
-- ----------------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE ON departments TO hr_app_service_role;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_app_service_role;
GRANT SELECT, INSERT, UPDATE ON projects TO hr_app_service_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO hr_app_service_role;
GRANT SELECT, INSERT ON salary_history TO hr_app_service_role;
GRANT SELECT, INSERT ON audit_log TO hr_app_service_role;

-- ----------------------------------------------------------------------------
-- SECTION 15: GRANT AUDITOR ROLE ACCESS TO AUDIT AND HISTORY TABLES ONLY
-- ----------------------------------------------------------------------------
GRANT SELECT ON audit_log TO hr_auditor_role;
GRANT SELECT ON salary_history TO hr_auditor_role;
GRANT SELECT ON employees TO hr_auditor_role;

-- ----------------------------------------------------------------------------
-- SECTION 16: GRANT USAGE ON SEQUENCES FOR APPLICATION SERVICE ROLE
-- ----------------------------------------------------------------------------
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO hr_app_service_role;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO hr_app_service_role;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO hr_app_service_role;
GRANT USAGE, SELECT ON SEQUENCE salary_history_history_id_seq TO hr_app_service_role;
GRANT USAGE, SELECT ON SEQUENCE audit_log_log_id_seq TO hr_app_service_role;

-- ----------------------------------------------------------------------------
-- SECTION 17: GRANT SEQUENCE ACCESS TO ADMIN ROLE AS WELL
-- ----------------------------------------------------------------------------
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO hr_admin_role;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO hr_admin_role;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO hr_admin_role;
GRANT USAGE, SELECT ON SEQUENCE salary_history_history_id_seq TO hr_admin_role;
GRANT USAGE, SELECT ON SEQUENCE audit_log_log_id_seq TO hr_admin_role;

-- ----------------------------------------------------------------------------
-- SECTION 18: SEED INITIAL DEPARTMENT DATA FOR TESTING PURPOSES
-- ----------------------------------------------------------------------------
INSERT INTO departments (department_name, department_location, department_budget_amount, department_head_name)
VALUES
    ('Engineering', 'Building A - Floor 3', 500000.00, 'Alice Johnson'),
    ('Human Resources', 'Building B - Floor 1', 150000.00, 'Robert Smith'),
    ('Finance', 'Building B - Floor 2', 250000.00, 'Maria Garcia'),
    ('Marketing', 'Building C - Floor 1', 180000.00, 'James Lee');

-- ----------------------------------------------------------------------------
-- SECTION 19: SEED INITIAL EMPLOYEE DATA FOR TESTING PURPOSES
-- ----------------------------------------------------------------------------
INSERT INTO employees (first_name, last_name, email_address, job_title, department_id, base_salary_amount)
VALUES
    ('John', 'Doe', 'john.doe@example.com', 'Senior Software Engineer', 1, 95000.00),
    ('Jane', 'Roe', 'jane.roe@example.com', 'HR Manager', 2, 78000.00),
    ('Emily', 'Clark', 'emily.clark@example.com', 'Financial Analyst', 3, 68000.00),
    ('Michael', 'Brown', 'michael.brown@example.com', 'Marketing Coordinator', 4, 60000.00);

-- ----------------------------------------------------------------------------
-- SECTION 20: FINAL SANITY GRANT - ALLOW CONNECT PRIVILEGE ON DATABASE LEVEL
-- ----------------------------------------------------------------------------
GRANT CONNECT ON DATABASE postgres TO hr_admin_role;
GRANT CONNECT ON DATABASE postgres TO hr_readonly_role;
GRANT CONNECT ON DATABASE postgres TO hr_app_service_role;
GRANT CONNECT ON DATABASE postgres TO hr_auditor_role;