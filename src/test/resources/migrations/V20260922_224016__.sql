-- ============================================================
-- COMPLEX MIGRATION SCRIPT: HR MANAGEMENT SYSTEM
-- Creates schema, tables, roles, users and permissions
-- Fully idempotent: drops existing entities before recreating
-- ============================================================

-- ------------------------------------------------------------
-- 1. SCHEMA SETUP
-- ------------------------------------------------------------
DROP SCHEMA IF EXISTS hr_management;
CREATE SCHEMA hr_management;

-- ------------------------------------------------------------
-- 2. DROP EXISTING TABLES (in dependency-safe order)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS hr_management.employee_projects;
DROP TABLE IF EXISTS hr_management.audit_log;
DROP TABLE IF EXISTS hr_management.projects;
DROP TABLE IF EXISTS hr_management.employees;
DROP TABLE IF EXISTS hr_management.departments;

-- ------------------------------------------------------------
-- 3. CREATE TABLE: departments
-- ------------------------------------------------------------
CREATE TABLE hr_management.departments (
    department_id       BIGINT PRIMARY KEY,
    department_name     VARCHAR(150) NOT NULL,
    department_location VARCHAR(200),
    department_budget   NUMERIC(14,2) DEFAULT 0,
    created_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- 4. CREATE TABLE: employees
-- ------------------------------------------------------------
CREATE TABLE hr_management.employees (
    employee_id     BIGINT PRIMARY KEY,
    first_name      VARCHAR(100) NOT NULL,
    last_name       VARCHAR(100) NOT NULL,
    email_address   VARCHAR(255) NOT NULL,
    hire_date       DATE NOT NULL,
    job_title       VARCHAR(150),
    salary_amount   NUMERIC(12,2) NOT NULL DEFAULT 0,
    department_id   BIGINT,
    manager_id      BIGINT,
    is_active_flag  BOOLEAN NOT NULL DEFAULT TRUE,
    created_at      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- 5. CREATE TABLE: projects
-- ------------------------------------------------------------
CREATE TABLE hr_management.projects (
    project_id      BIGINT PRIMARY KEY,
    project_name    VARCHAR(200) NOT NULL,
    project_status  VARCHAR(50) NOT NULL DEFAULT 'PLANNED',
    start_date      DATE NOT NULL,
    end_date        DATE,
    total_budget    NUMERIC(14,2) DEFAULT 0,
    department_id   BIGINT,
    created_at      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- 6. CREATE TABLE: employee_projects (junction table)
-- ------------------------------------------------------------
CREATE TABLE hr_management.employee_projects (
    employee_id     BIGINT NOT NULL,
    project_id      BIGINT NOT NULL,
    role_on_project VARCHAR(150),
    assigned_date   DATE NOT NULL DEFAULT CURRENT_DATE,
    hours_allocated NUMERIC(6,2) DEFAULT 0,
    CONSTRAINT pk_employee_projects PRIMARY KEY (employee_id, project_id)
);

-- ------------------------------------------------------------
-- 7. CREATE TABLE: audit_log
-- ------------------------------------------------------------
CREATE TABLE hr_management.audit_log (
    log_id          BIGSERIAL PRIMARY KEY,
    affected_table  VARCHAR(150) NOT NULL,
    operation_type  VARCHAR(20) NOT NULL,
    changed_by_user VARCHAR(150) NOT NULL DEFAULT CURRENT_USER,
    changed_at      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_value_text  TEXT,
    new_value_text  TEXT
);

-- ------------------------------------------------------------
-- 8. ADD FOREIGN KEY CONSTRAINTS (AUTOCOMMIT ALTER TABLE)
-- ------------------------------------------------------------
ALTER TABLE hr_management.employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id)
    REFERENCES hr_management.departments (department_id)
    ON DELETE CASCADE;

ALTER TABLE hr_management.employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id)
    REFERENCES hr_management.employees (employee_id)
    ON DELETE CASCADE;

ALTER TABLE hr_management.projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id)
    REFERENCES hr_management.departments (department_id)
    ON DELETE CASCADE;

ALTER TABLE hr_management.employee_projects
    ADD CONSTRAINT fk_emp_projects_employee
    FOREIGN KEY (employee_id)
    REFERENCES hr_management.employees (employee_id)
    ON DELETE CASCADE;

ALTER TABLE hr_management.employee_projects
    ADD CONSTRAINT fk_emp_projects_project
    FOREIGN KEY (project_id)
    REFERENCES hr_management.projects (project_id)
    ON DELETE CASCADE;

-- ------------------------------------------------------------
-- 9. INDEXES FOR PERFORMANCE
-- ------------------------------------------------------------
DROP INDEX IF EXISTS hr_management.idx_employees_department_id;
CREATE INDEX idx_employees_department_id
    ON hr_management.employees (department_id);

DROP INDEX IF EXISTS hr_management.idx_employees_manager_id;
CREATE INDEX idx_employees_manager_id
    ON hr_management.employees (manager_id);

DROP INDEX IF EXISTS hr_management.idx_projects_department_id;
CREATE INDEX idx_projects_department_id
    ON hr_management.projects (department_id);

DROP INDEX IF EXISTS hr_management.idx_audit_log_table_operation;
CREATE INDEX idx_audit_log_table_operation
    ON hr_management.audit_log (affected_table, operation_type);

-- ------------------------------------------------------------
-- 10. DROP EXISTING ROLES AND USERS (idempotency)
-- ------------------------------------------------------------
DROP ROLE IF EXISTS role_hr_admin;
DROP ROLE IF EXISTS role_hr_readonly;
DROP ROLE IF EXISTS role_hr_readwrite;
DROP ROLE IF EXISTS user_hr_admin;
DROP ROLE IF EXISTS user_hr_readonly;
DROP ROLE IF EXISTS user_hr_readwrite;

-- ------------------------------------------------------------
-- 11. CREATE GROUP ROLES (NOLOGIN)
-- ------------------------------------------------------------
CREATE ROLE role_hr_admin NOLOGIN;
CREATE ROLE role_hr_readonly NOLOGIN;
CREATE ROLE role_hr_readwrite NOLOGIN;

-- ------------------------------------------------------------
-- 12. CREATE LOGIN USERS WITH STANDARD PASSWORD
-- ------------------------------------------------------------
CREATE ROLE user_hr_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE user_hr_readonly LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE user_hr_readwrite LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- 13. ASSIGN USERS TO GROUP ROLES
-- ------------------------------------------------------------
GRANT role_hr_admin TO user_hr_admin;
GRANT role_hr_readonly TO user_hr_readonly;
GRANT role_hr_readwrite TO user_hr_readwrite;

-- ------------------------------------------------------------
-- 14. SCHEMA-LEVEL PERMISSIONS
-- ------------------------------------------------------------
GRANT USAGE ON SCHEMA hr_management TO role_hr_admin;
GRANT USAGE ON SCHEMA hr_management TO role_hr_readonly;
GRANT USAGE ON SCHEMA hr_management TO role_hr_readwrite;

-- ------------------------------------------------------------
-- 15. TABLE-LEVEL PERMISSIONS FOR ADMIN ROLE (FULL ACCESS)
-- ------------------------------------------------------------
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA hr_management TO role_hr_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA hr_management TO role_hr_admin;

-- ------------------------------------------------------------
-- 16. TABLE-LEVEL PERMISSIONS FOR READONLY ROLE
-- ------------------------------------------------------------
GRANT SELECT ON hr_management.departments TO role_hr_readonly;
GRANT SELECT ON hr_management.employees TO role_hr_readonly;
GRANT SELECT ON hr_management.projects TO role_hr_readonly;
GRANT SELECT ON hr_management.employee_projects TO role_hr_readonly;
GRANT SELECT ON hr_management.audit_log TO role_hr_readonly;

-- ------------------------------------------------------------
-- 17. TABLE-LEVEL PERMISSIONS FOR READWRITE ROLE
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE ON hr_management.departments TO role_hr_readwrite;
GRANT SELECT, INSERT, UPDATE ON hr_management.employees TO role_hr_readwrite;
GRANT SELECT, INSERT, UPDATE ON hr_management.projects TO role_hr_readwrite;
GRANT SELECT, INSERT, UPDATE ON hr_management.employee_projects TO role_hr_readwrite;
GRANT SELECT, INSERT ON hr_management.audit_log TO role_hr_readwrite;

-- ------------------------------------------------------------
-- 18. SEQUENCE PERMISSIONS FOR READWRITE ROLE (audit_log serial)
-- ------------------------------------------------------------
GRANT USAGE, SELECT ON SEQUENCE hr_management.audit_log_log_id_seq TO role_hr_readwrite;

-- ------------------------------------------------------------
-- 19. REVOKE DEFAULT PUBLIC ACCESS FOR SECURITY
-- ------------------------------------------------------------
REVOKE ALL ON ALL TABLES IN SCHEMA hr_management FROM PUBLIC;
REVOKE ALL ON SCHEMA hr_management FROM PUBLIC;

-- ------------------------------------------------------------
-- 20. SEED INITIAL REFERENCE DATA
-- ------------------------------------------------------------
INSERT INTO hr_management.departments (department_id, department_name, department_location, department_budget)
VALUES
    (1, 'Human Resources', 'Building A - Floor 1', 250000.00),
    (2, 'Engineering', 'Building B - Floor 3', 950000.00),
    (3, 'Finance', 'Building A - Floor 2', 400000.00),
    (4, 'Sales', 'Building C - Floor 1', 600000.00);

INSERT INTO hr_management.employees
    (employee_id, first_name, last_name, email_address, hire_date, job_title, salary_amount, department_id, manager_id)
VALUES
    (1001, 'Alice', 'Johnson', 'alice.johnson@example.com', '2018-03-15', 'HR Director', 95000.00, 1, NULL),
    (1002, 'Bob', 'Smith', 'bob.smith@example.com', '2019-07-01', 'Senior Engineer', 110000.00, 2, NULL),
    (1003, 'Carol', 'Davis', 'carol.davis@example.com', '2020-01-20', 'Financial Analyst', 85000.00, 3, NULL),
    (1004, 'David', 'Wilson', 'david.wilson@example.com', '2021-05-11', 'Sales Manager', 90000.00, 4, NULL);

INSERT INTO hr_management.projects
    (project_id, project_name, project_status, start_date, end_date, total_budget, department_id)
VALUES
    (2001, 'Employee Onboarding Revamp', 'ACTIVE', '2023-01-01', NULL, 50000.00, 1),
    (2002, 'Core Platform Migration', 'ACTIVE', '2023-02-15', NULL, 300000.00, 2),
    (2003, 'Quarterly Financial Audit', 'PLANNED', '2023-06-01', '2023-09-30', 75000.00, 3);

INSERT INTO hr_management.employee_projects
    (employee_id, project_id, role_on_project, assigned_date, hours_allocated)
VALUES
    (1001, 2001, 'Project Lead', '2023-01-02', 120.00),
    (1002, 2002, 'Technical Lead', '2023-02-16', 200.00),
    (1003, 2003, 'Auditor', '2023-06-02', 80.00);

-- ============================================================
-- END OF MIGRATION SCRIPT
-- ============================================================