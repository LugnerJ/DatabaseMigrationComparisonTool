-- ============================================================
-- COMPLEX MIGRATION SCRIPT
-- Company HR / Project Management System
-- Creates schema, tables, roles and permissions
-- ============================================================

-- ------------------------------------------------------------
-- 1. SCHEMA SETUP
-- ------------------------------------------------------------
DROP SCHEMA IF EXISTS hr CASCADE;
CREATE SCHEMA hr;

-- ------------------------------------------------------------
-- 2. DROP EXISTING TABLES (IF ANY) BEFORE RECREATION
-- ------------------------------------------------------------
DROP TABLE IF EXISTS hr.employee_projects CASCADE;
DROP TABLE IF EXISTS hr.audit_log CASCADE;
DROP TABLE IF EXISTS hr.projects CASCADE;
DROP TABLE IF EXISTS hr.employees CASCADE;
DROP TABLE IF EXISTS hr.departments CASCADE;

-- ------------------------------------------------------------
-- 3. TABLE: departments
-- ------------------------------------------------------------
CREATE TABLE hr.departments (
    department_id       SERIAL PRIMARY KEY,
    department_name     VARCHAR(150) NOT NULL,
    department_code     VARCHAR(20) NOT NULL UNIQUE,
    department_location VARCHAR(200),
    established_date    DATE NOT NULL DEFAULT CURRENT_DATE,
    is_active            BOOLEAN NOT NULL DEFAULT TRUE,
    created_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

-- ------------------------------------------------------------
-- 4. TABLE: employees
-- ------------------------------------------------------------
CREATE TABLE hr.employees (
    employee_id          SERIAL PRIMARY KEY,
    first_name           VARCHAR(100) NOT NULL,
    last_name            VARCHAR(100) NOT NULL,
    email_address        VARCHAR(255) NOT NULL UNIQUE,
    phone_number         VARCHAR(30),
    hire_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title            VARCHAR(150) NOT NULL,
    annual_salary        NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    department_id        INTEGER,
    manager_id           INTEGER,
    employment_status     VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',
    created_at            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    CONSTRAINT fk_employees_department
        FOREIGN KEY (department_id)
        REFERENCES hr.departments (department_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_employees_manager
        FOREIGN KEY (manager_id)
        REFERENCES hr.employees (employee_id)
);

-- ------------------------------------------------------------
-- 5. TABLE: projects
-- ------------------------------------------------------------
CREATE TABLE hr.projects (
    project_id           SERIAL PRIMARY KEY,
    project_name          VARCHAR(200) NOT NULL,
    project_description   TEXT,
    start_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date              DATE,
    project_budget         NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    lead_department_id     INTEGER,
    project_status         VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    created_at             TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at             TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    CONSTRAINT fk_projects_department
        FOREIGN KEY (lead_department_id)
        REFERENCES hr.departments (department_id)
        ON DELETE CASCADE
);

-- ------------------------------------------------------------
-- 6. TABLE: employee_projects (many-to-many relation)
-- ------------------------------------------------------------
CREATE TABLE hr.employee_projects (
    employee_project_id   SERIAL PRIMARY KEY,
    employee_id           INTEGER NOT NULL,
    project_id            INTEGER NOT NULL,
    assigned_role          VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    allocation_percentage   NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    assigned_date          DATE NOT NULL DEFAULT CURRENT_DATE,
    created_at             TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    CONSTRAINT fk_employee_projects_employee
        FOREIGN KEY (employee_id)
        REFERENCES hr.employees (employee_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_employee_projects_project
        FOREIGN KEY (project_id)
        REFERENCES hr.projects (project_id)
        ON DELETE CASCADE,
    CONSTRAINT uq_employee_project UNIQUE (employee_id, project_id)
);

-- ------------------------------------------------------------
-- 7. TABLE: audit_log
-- ------------------------------------------------------------
CREATE TABLE hr.audit_log (
    audit_id              BIGSERIAL PRIMARY KEY,
    table_name             VARCHAR(100) NOT NULL,
    operation_type          VARCHAR(20) NOT NULL,
    changed_by               VARCHAR(150) NOT NULL DEFAULT CURRENT_USER,
    changed_at                TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    old_data_snapshot          TEXT,
    new_data_snapshot           TEXT
);

-- ------------------------------------------------------------
-- 8. ADDITIONAL FOREIGN KEY VIA ALTER TABLE (NOT A CHECK CONSTRAINT)
-- ------------------------------------------------------------
ALTER TABLE hr.employees
    ADD CONSTRAINT fk_employees_department_extra
    FOREIGN KEY (department_id)
    REFERENCES hr.departments (department_id)
    ON DELETE CASCADE;

-- ------------------------------------------------------------
-- 9. ROLE / USER MANAGEMENT
-- ------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin;
CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

DROP ROLE IF EXISTS hr_readwrite;
CREATE ROLE hr_readwrite WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_readonly;
CREATE ROLE hr_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- 10. SCHEMA LEVEL PERMISSIONS
-- ------------------------------------------------------------
GRANT USAGE ON SCHEMA hr TO hr_admin;
GRANT USAGE ON SCHEMA hr TO hr_readwrite;
GRANT USAGE ON SCHEMA hr TO hr_readonly;

GRANT CREATE ON SCHEMA hr TO hr_admin;

-- ------------------------------------------------------------
-- 11. TABLE LEVEL PERMISSIONS FOR ADMIN
-- ------------------------------------------------------------
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA hr TO hr_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA hr TO hr_admin;

-- ------------------------------------------------------------
-- 12. TABLE LEVEL PERMISSIONS FOR READ-WRITE ROLE
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON hr.departments TO hr_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON hr.employees TO hr_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON hr.projects TO hr_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON hr.employee_projects TO hr_readwrite;
GRANT SELECT, INSERT ON hr.audit_log TO hr_readwrite;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr TO hr_readwrite;

-- ------------------------------------------------------------
-- 13. TABLE LEVEL PERMISSIONS FOR READ-ONLY ROLE
-- ------------------------------------------------------------
GRANT SELECT ON hr.departments TO hr_readonly;
GRANT SELECT ON hr.employees TO hr_readonly;
GRANT SELECT ON hr.projects TO hr_readonly;
GRANT SELECT ON hr.employee_projects TO hr_readonly;
GRANT SELECT ON hr.audit_log TO hr_readonly;

-- ------------------------------------------------------------
-- 14. REVOKE UNNECESSARY DEFAULT PRIVILEGES FROM PUBLIC
-- ------------------------------------------------------------
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA hr FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SCHEMA hr FROM PUBLIC;

-- ------------------------------------------------------------
-- 15. SAMPLE SEED DATA FOR DEPARTMENTS
-- ------------------------------------------------------------
INSERT INTO hr.departments (department_name, department_code, department_location, established_date, is_active)
VALUES
    ('Engineering', 'ENG', 'Building A, Floor 3', '2010-01-15', TRUE),
    ('Human Resources', 'HRD', 'Building B, Floor 1', '2008-06-20', TRUE),
    ('Finance', 'FIN', 'Building A, Floor 2', '2009-03-10', TRUE),
    ('Marketing', 'MKT', 'Building C, Floor 1', '2012-11-05', TRUE);

-- ------------------------------------------------------------
-- 16. SAMPLE SEED DATA FOR EMPLOYEES
-- ------------------------------------------------------------
INSERT INTO hr.employees (first_name, last_name, email_address, phone_number, hire_date, job_title, annual_salary, department_id, employment_status)
VALUES
    ('Alice', 'Johnson', 'alice.johnson@example.com', '+1-555-0101', '2015-04-12', 'Senior Software Engineer', 95000.00, 1, 'ACTIVE'),
    ('Bob', 'Smith', 'bob.smith@example.com', '+1-555-0102', '2017-08-23', 'HR Specialist', 62000.00, 2, 'ACTIVE'),
    ('Carol', 'Davis', 'carol.davis@example.com', '+1-555-0103', '2013-02-01', 'Finance Manager', 88000.00, 3, 'ACTIVE'),
    ('David', 'Wilson', 'david.wilson@example.com', '+1-555-0104', '2019-09-15', 'Marketing Coordinator', 55000.00, 4, 'ACTIVE');

-- ------------------------------------------------------------
-- 17. SAMPLE SEED DATA FOR PROJECTS
-- ------------------------------------------------------------
INSERT INTO hr.projects (project_name, project_description, start_date, end_date, project_budget, lead_department_id, project_status)
VALUES
    ('Next-Gen Platform', 'Rebuilding the core product platform using modern architecture.', '2023-01-10', '2023-12-31', 500000.00, 1, 'IN_PROGRESS'),
    ('Employee Wellness Initiative', 'Companywide wellness and benefits improvement program.', '2023-03-01', '2023-10-31', 75000.00, 2, 'IN_PROGRESS'),
    ('Q4 Budget Review', 'Annual financial review and forecasting project.', '2023-10-01', '2023-12-15', 20000.00, 3, 'PLANNED');

-- ------------------------------------------------------------
-- 18. SAMPLE SEED DATA FOR EMPLOYEE_PROJECTS
-- ------------------------------------------------------------
INSERT INTO hr.employee_projects (employee_id, project_id, assigned_role, allocation_percentage, assigned_date)
VALUES
    (1, 1, 'LEAD_ENGINEER', 100.00, '2023-01-10'),
    (2, 2, 'PROGRAM_MANAGER', 80.00, '2023-03-01'),
    (3, 3, 'FINANCIAL_ANALYST', 60.00, '2023-10-01'),
    (4, 2, 'CONTRIBUTOR', 40.00, '2023-03-05');

-- ------------------------------------------------------------
-- 19. FINAL GRANT ADJUSTMENTS FOR AUDIT PURPOSES
-- ------------------------------------------------------------
GRANT INSERT ON hr.audit_log TO hr_admin;
GRANT SELECT ON hr.audit_log TO hr_admin;

-- ============================================================
-- END OF MIGRATION SCRIPT
-- ============================================================