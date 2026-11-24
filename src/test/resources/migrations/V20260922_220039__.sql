-- =========================================================================
-- COMPLEX HR MANAGEMENT SYSTEM MIGRATION
-- Creates schema objects, tables, roles and grants permissions
-- Designed to be idempotent: existing objects are dropped before creation
-- =========================================================================

-- -------------------------------------------------------------------------
-- 1. SCHEMA CREATION
-- -------------------------------------------------------------------------
CREATE SCHEMA IF NOT EXISTS corporate_hr;

-- -------------------------------------------------------------------------
-- 2. DROP EXISTING TABLES (REVERSE DEPENDENCY ORDER TO AVOID FK CONFLICTS)
-- -------------------------------------------------------------------------
DROP TABLE IF EXISTS corporate_hr.audit_log;
DROP TABLE IF EXISTS corporate_hr.employee_projects;
DROP TABLE IF EXISTS corporate_hr.projects;
DROP TABLE IF EXISTS corporate_hr.salaries;
DROP TABLE IF EXISTS corporate_hr.employees;
DROP TABLE IF EXISTS corporate_hr.departments;

-- -------------------------------------------------------------------------
-- 3. TABLE CREATION: DEPARTMENTS
-- -------------------------------------------------------------------------
CREATE TABLE corporate_hr.departments (
    department_id       SERIAL PRIMARY KEY,
    department_name      VARCHAR(100) NOT NULL UNIQUE,
    location             VARCHAR(150),
    cost_center_code     VARCHAR(30),
    department_head_name VARCHAR(120),
    created_at           TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at           TIMESTAMP NOT NULL DEFAULT NOW()
);

-- -------------------------------------------------------------------------
-- 4. TABLE CREATION: EMPLOYEES
-- -------------------------------------------------------------------------
CREATE TABLE corporate_hr.employees (
    employee_id      SERIAL PRIMARY KEY,
    first_name        VARCHAR(60) NOT NULL,
    last_name         VARCHAR(60) NOT NULL,
    email             VARCHAR(150) NOT NULL UNIQUE,
    phone             VARCHAR(20),
    hire_date         DATE NOT NULL DEFAULT CURRENT_DATE,
    department_id     INTEGER REFERENCES corporate_hr.departments(department_id),
    manager_id        INTEGER REFERENCES corporate_hr.employees(employee_id),
    job_title         VARCHAR(100),
    employment_status VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',
    is_active         BOOLEAN NOT NULL DEFAULT TRUE,
    created_at        TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at        TIMESTAMP NOT NULL DEFAULT NOW()
);

-- -------------------------------------------------------------------------
-- 5. TABLE CREATION: SALARIES
-- -------------------------------------------------------------------------
CREATE TABLE corporate_hr.salaries (
    salary_id       SERIAL PRIMARY KEY,
    employee_id      INTEGER NOT NULL REFERENCES corporate_hr.employees(employee_id),
    base_salary      NUMERIC(12,2) NOT NULL,
    bonus            NUMERIC(12,2) NOT NULL DEFAULT 0,
    currency_code    VARCHAR(10) NOT NULL DEFAULT 'USD',
    effective_date   DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date         DATE,
    approved_by      VARCHAR(120),
    created_at       TIMESTAMP NOT NULL DEFAULT NOW()
);

-- -------------------------------------------------------------------------
-- 6. TABLE CREATION: PROJECTS
-- -------------------------------------------------------------------------
CREATE TABLE corporate_hr.projects (
    project_id     SERIAL PRIMARY KEY,
    project_name    VARCHAR(150) NOT NULL,
    department_id   INTEGER REFERENCES corporate_hr.departments(department_id),
    project_status  VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    start_date      DATE,
    end_date        DATE,
    budget           NUMERIC(14,2),
    description      TEXT,
    created_at       TIMESTAMP NOT NULL DEFAULT NOW()
);

-- -------------------------------------------------------------------------
-- 7. TABLE CREATION: EMPLOYEE_PROJECTS (MANY-TO-MANY LINK TABLE)
-- -------------------------------------------------------------------------
CREATE TABLE corporate_hr.employee_projects (
    employee_project_id     SERIAL PRIMARY KEY,
    employee_id              INTEGER NOT NULL REFERENCES corporate_hr.employees(employee_id),
    project_id               INTEGER NOT NULL REFERENCES corporate_hr.projects(project_id),
    role_in_project           VARCHAR(100),
    allocation_percentage     NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    assigned_date             DATE NOT NULL DEFAULT CURRENT_DATE,
    unassigned_date           DATE,
    CONSTRAINT uq_employee_project UNIQUE (employee_id, project_id)
);

-- -------------------------------------------------------------------------
-- 8. TABLE CREATION: AUDIT_LOG
-- -------------------------------------------------------------------------
CREATE TABLE corporate_hr.audit_log (
    audit_id          SERIAL PRIMARY KEY,
    employee_id        INTEGER REFERENCES corporate_hr.employees(employee_id),
    action              VARCHAR(50) NOT NULL,
    action_timestamp    TIMESTAMP NOT NULL DEFAULT NOW(),
    performed_by        VARCHAR(120),
    details              TEXT
);

-- -------------------------------------------------------------------------
-- 9. INDEXES FOR PERFORMANCE
-- -------------------------------------------------------------------------
CREATE INDEX idx_employees_department_id ON corporate_hr.employees(department_id);
CREATE INDEX idx_employees_manager_id ON corporate_hr.employees(manager_id);
CREATE INDEX idx_salaries_employee_id ON corporate_hr.salaries(employee_id);
CREATE INDEX idx_projects_department_id ON corporate_hr.projects(department_id);
CREATE INDEX idx_employee_projects_employee_id ON corporate_hr.employee_projects(employee_id);
CREATE INDEX idx_employee_projects_project_id ON corporate_hr.employee_projects(project_id);
CREATE INDEX idx_audit_log_employee_id ON corporate_hr.audit_log(employee_id);

-- -------------------------------------------------------------------------
-- 10. ROLE / USER MANAGEMENT (DROP EXISTING ROLES FIRST FOR IDEMPOTENCY)
-- -------------------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin_user;
DROP ROLE IF EXISTS hr_manager_user;
DROP ROLE IF EXISTS hr_readonly_user;
DROP ROLE IF EXISTS hr_auditor_user;

CREATE ROLE hr_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;
CREATE ROLE hr_manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE hr_readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE hr_auditor_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- -------------------------------------------------------------------------
-- 11. SCHEMA USAGE PERMISSIONS
-- -------------------------------------------------------------------------
GRANT USAGE ON SCHEMA corporate_hr TO hr_admin_user;
GRANT USAGE ON SCHEMA corporate_hr TO hr_manager_user;
GRANT USAGE ON SCHEMA corporate_hr TO hr_readonly_user;
GRANT USAGE ON SCHEMA corporate_hr TO hr_auditor_user;

-- -------------------------------------------------------------------------
-- 12. FULL PRIVILEGES FOR ADMIN ROLE
-- -------------------------------------------------------------------------
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA corporate_hr TO hr_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA corporate_hr TO hr_admin_user;

-- -------------------------------------------------------------------------
-- 13. MANAGER ROLE PERMISSIONS (READ/WRITE ON MOST TABLES, NO DELETE ON AUDIT)
-- -------------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE ON corporate_hr.departments TO hr_manager_user;
GRANT SELECT, INSERT, UPDATE ON corporate_hr.employees TO hr_manager_user;
GRANT SELECT, INSERT, UPDATE ON corporate_hr.salaries TO hr_manager_user;
GRANT SELECT, INSERT, UPDATE ON corporate_hr.projects TO hr_manager_user;
GRANT SELECT, INSERT, UPDATE ON corporate_hr.employee_projects TO hr_manager_user;
GRANT SELECT ON corporate_hr.audit_log TO hr_manager_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corporate_hr TO hr_manager_user;

-- -------------------------------------------------------------------------
-- 14. READONLY ROLE PERMISSIONS
-- -------------------------------------------------------------------------
GRANT SELECT ON corporate_hr.departments TO hr_readonly_user;
GRANT SELECT ON corporate_hr.employees TO hr_readonly_user;
GRANT SELECT ON corporate_hr.salaries TO hr_readonly_user;
GRANT SELECT ON corporate_hr.projects TO hr_readonly_user;
GRANT SELECT ON corporate_hr.employee_projects TO hr_readonly_user;
GRANT SELECT ON corporate_hr.audit_log TO hr_readonly_user;

-- -------------------------------------------------------------------------
-- 15. AUDITOR ROLE PERMISSIONS (READ-ONLY ON AUDIT AND EMPLOYEE DATA)
-- -------------------------------------------------------------------------
GRANT SELECT ON corporate_hr.audit_log TO hr_auditor_user;
GRANT SELECT ON corporate_hr.employees TO hr_auditor_user;
GRANT SELECT ON corporate_hr.salaries TO hr_auditor_user;

-- -------------------------------------------------------------------------
-- 16. REVOKE UNWANTED DEFAULT PRIVILEGES FROM PUBLIC
-- -------------------------------------------------------------------------
REVOKE ALL ON corporate_hr.departments FROM PUBLIC;
REVOKE ALL ON corporate_hr.employees FROM PUBLIC;
REVOKE ALL ON corporate_hr.salaries FROM PUBLIC;
REVOKE ALL ON corporate_hr.projects FROM PUBLIC;
REVOKE ALL ON corporate_hr.employee_projects FROM PUBLIC;
REVOKE ALL ON corporate_hr.audit_log FROM PUBLIC;

-- -------------------------------------------------------------------------
-- 17. EXPLICITLY REVOKE DELETE PRIVILEGE FROM READONLY AND AUDITOR ROLES
-- -------------------------------------------------------------------------
REVOKE DELETE ON corporate_hr.departments FROM hr_readonly_user;
REVOKE DELETE ON corporate_hr.employees FROM hr_readonly_user;
REVOKE DELETE ON corporate_hr.salaries FROM hr_readonly_user;
REVOKE DELETE ON corporate_hr.projects FROM hr_readonly_user;
REVOKE DELETE ON corporate_hr.employee_projects FROM hr_readonly_user;
REVOKE DELETE ON corporate_hr.audit_log FROM hr_auditor_user;

-- -------------------------------------------------------------------------
-- 18. GRANT CONNECT LEVEL PERMISSIONS ON EMPLOYEE_PROJECTS SEQUENCE
-- -------------------------------------------------------------------------
GRANT USAGE, SELECT ON SEQUENCE corporate_hr.departments_department_id_seq TO hr_manager_user;
GRANT USAGE, SELECT ON SEQUENCE corporate_hr.employees_employee_id_seq TO hr_manager_user;
GRANT USAGE, SELECT ON SEQUENCE corporate_hr.salaries_salary_id_seq TO hr_manager_user;
GRANT USAGE, SELECT ON SEQUENCE corporate_hr.projects_project_id_seq TO hr_manager_user;
GRANT USAGE, SELECT ON SEQUENCE corporate_hr.employee_projects_employee_project_id_seq TO hr_manager_user;

-- -------------------------------------------------------------------------
-- 19. SEED INITIAL DEPARTMENT DATA FOR TESTING AND VALIDATION
-- -------------------------------------------------------------------------
INSERT INTO corporate_hr.departments (department_name, location, cost_center_code, department_head_name)
VALUES
    ('Human Resources', 'Building A - Floor 2', 'CC-HR-001', 'Alexandra Morgan'),
    ('Engineering', 'Building B - Floor 5', 'CC-ENG-002', 'Michael Chen'),
    ('Finance', 'Building A - Floor 3', 'CC-FIN-003', 'Priya Patel'),
    ('Sales and Marketing', 'Building C - Floor 1', 'CC-SLM-004', 'David Rodriguez'),
    ('Information Technology', 'Building B - Floor 2', 'CC-ITT-005', 'Sara Johansson');

-- =========================================================================
-- END OF MIGRATION SCRIPT
-- =========================================================================