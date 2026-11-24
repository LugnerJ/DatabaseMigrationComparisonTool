-- ============================================================
-- COMPLEX MULTI-TABLE MIGRATION WITH USERS AND PERMISSIONS
-- Target: PostgreSQL 16
-- ============================================================

-- ------------------------------------------------------------
-- STEP 0: Optional dedicated database for this migration
-- ------------------------------------------------------------
DROP DATABASE IF EXISTS corporate_management_db;
CREATE DATABASE corporate_management_db;

COMMIT;

-- ------------------------------------------------------------
-- STEP 1: Clean up existing schema objects (idempotent drops)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS salary_history;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;

DROP SCHEMA IF EXISTS hr_schema;

COMMIT;

-- ------------------------------------------------------------
-- STEP 2: Create fresh schema
-- ------------------------------------------------------------
CREATE SCHEMA hr_schema;

-- ------------------------------------------------------------
-- STEP 3: Create core tables inside hr_schema
-- ------------------------------------------------------------
CREATE TABLE hr_schema.departments (
    department_id            BIGSERIAL PRIMARY KEY,
    department_name          VARCHAR(150) NOT NULL,
    department_code          VARCHAR(20) NOT NULL UNIQUE,
    location_city            VARCHAR(100),
    location_country         VARCHAR(100),
    annual_budget_amount     NUMERIC(16,2) DEFAULT 0.00,
    is_active_department     BOOLEAN NOT NULL DEFAULT TRUE,
    department_created_at    TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    department_updated_at    TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE hr_schema.employees (
    employee_id              BIGSERIAL PRIMARY KEY,
    first_name                VARCHAR(100) NOT NULL,
    last_name                 VARCHAR(100) NOT NULL,
    email_address              VARCHAR(255) NOT NULL UNIQUE,
    phone_number               VARCHAR(30),
    hire_date                  DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title                  VARCHAR(150),
    base_salary_amount          NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    department_id               BIGINT,
    manager_employee_id          BIGINT,
    employment_status_flag         VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    employee_created_at              TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    employee_updated_at              TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE hr_schema.projects (
    project_id                BIGSERIAL PRIMARY KEY,
    project_name                VARCHAR(200) NOT NULL,
    project_description          TEXT,
    project_start_date            DATE NOT NULL,
    project_end_date               DATE,
    project_status_label            VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    total_project_budget              NUMERIC(16,2) DEFAULT 0.00,
    owning_department_id               BIGINT,
    project_created_at                  TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE hr_schema.employee_projects (
    employee_project_id        BIGSERIAL PRIMARY KEY,
    employee_id                  BIGINT NOT NULL,
    project_id                    BIGINT NOT NULL,
    role_on_project                 VARCHAR(100),
    allocation_percentage             NUMERIC(5,2) DEFAULT 100.00,
    assignment_start_date               DATE NOT NULL DEFAULT CURRENT_DATE,
    assignment_end_date                  DATE
);

CREATE TABLE hr_schema.salary_history (
    salary_history_id         BIGSERIAL PRIMARY KEY,
    employee_id                  BIGINT NOT NULL,
    previous_salary_amount         NUMERIC(14,2),
    new_salary_amount                NUMERIC(14,2) NOT NULL,
    change_reason_description          VARCHAR(255),
    changed_by_username                  VARCHAR(100),
    salary_change_effective_date          DATE NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE hr_schema.audit_log (
    audit_log_id               BIGSERIAL PRIMARY KEY,
    table_name_reference           VARCHAR(100) NOT NULL,
    operation_type_label             VARCHAR(20) NOT NULL,
    performed_by_username              VARCHAR(100),
    operation_timestamp                  TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    additional_details_text                TEXT
);

COMMIT;

-- ------------------------------------------------------------
-- STEP 4: Add foreign key relationships (AUTOCOMMIT ALTER TABLE)
-- ------------------------------------------------------------
ALTER TABLE hr_schema.employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id)
    REFERENCES hr_schema.departments (department_id);

ALTER TABLE hr_schema.employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_employee_id)
    REFERENCES hr_schema.employees (employee_id);

ALTER TABLE hr_schema.projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (owning_department_id)
    REFERENCES hr_schema.departments (department_id);

ALTER TABLE hr_schema.employee_projects
    ADD CONSTRAINT fk_employee_projects_employee
    FOREIGN KEY (employee_id)
    REFERENCES hr_schema.employees (employee_id);

ALTER TABLE hr_schema.employee_projects
    ADD CONSTRAINT fk_employee_projects_project
    FOREIGN KEY (project_id)
    REFERENCES hr_schema.projects (project_id);

ALTER TABLE hr_schema.salary_history
    ADD CONSTRAINT fk_salary_history_employee
    FOREIGN KEY (employee_id)
    REFERENCES hr_schema.employees (employee_id);

COMMIT;

-- ------------------------------------------------------------
-- STEP 5: Create supporting indexes for query performance
-- ------------------------------------------------------------
CREATE INDEX idx_employees_department_id ON hr_schema.employees (department_id);
CREATE INDEX idx_employees_manager_id ON hr_schema.employees (manager_employee_id);
CREATE INDEX idx_projects_department_id ON hr_schema.projects (owning_department_id);
CREATE INDEX idx_employee_projects_employee_id ON hr_schema.employee_projects (employee_id);
CREATE INDEX idx_employee_projects_project_id ON hr_schema.employee_projects (project_id);
CREATE INDEX idx_salary_history_employee_id ON hr_schema.salary_history (employee_id);

COMMIT;

-- ------------------------------------------------------------
-- STEP 6: Recreate application roles/users (idempotent)
-- ------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin_user;
CREATE ROLE hr_admin_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_readonly_user;
CREATE ROLE hr_readonly_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_app_service_user;
CREATE ROLE hr_app_service_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_auditor_user;
CREATE ROLE hr_auditor_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

COMMIT;

-- ------------------------------------------------------------
-- STEP 7: Grant schema usage to all functional roles
-- ------------------------------------------------------------
GRANT USAGE ON SCHEMA hr_schema TO hr_admin_user;
GRANT USAGE ON SCHEMA hr_schema TO hr_readonly_user;
GRANT USAGE ON SCHEMA hr_schema TO hr_app_service_user;
GRANT USAGE ON SCHEMA hr_schema TO hr_auditor_user;

-- ------------------------------------------------------------
-- STEP 8: Grant full privileges to administrative role
-- ------------------------------------------------------------
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA hr_schema TO hr_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA hr_schema TO hr_admin_user;

-- ------------------------------------------------------------
-- STEP 9: Grant read-only privileges to reporting role
-- ------------------------------------------------------------
GRANT SELECT ON hr_schema.departments TO hr_readonly_user;
GRANT SELECT ON hr_schema.employees TO hr_readonly_user;
GRANT SELECT ON hr_schema.projects TO hr_readonly_user;
GRANT SELECT ON hr_schema.employee_projects TO hr_readonly_user;
GRANT SELECT ON hr_schema.salary_history TO hr_readonly_user;

-- ------------------------------------------------------------
-- STEP 10: Grant operational privileges to the service role
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE ON hr_schema.departments TO hr_app_service_user;
GRANT SELECT, INSERT, UPDATE ON hr_schema.employees TO hr_app_service_user;
GRANT SELECT, INSERT, UPDATE ON hr_schema.projects TO hr_app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON hr_schema.employee_projects TO hr_app_service_user;
GRANT SELECT, INSERT ON hr_schema.salary_history TO hr_app_service_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr_schema TO hr_app_service_user;

-- ------------------------------------------------------------
-- STEP 11: Grant audit-only privileges to the auditor role
-- ------------------------------------------------------------
GRANT SELECT ON hr_schema.audit_log TO hr_auditor_user;
GRANT INSERT ON hr_schema.audit_log TO hr_app_service_user;
GRANT INSERT ON hr_schema.audit_log TO hr_admin_user;

COMMIT;

-- ------------------------------------------------------------
-- STEP 12: Seed baseline reference data for departments
-- ------------------------------------------------------------
INSERT INTO hr_schema.departments
    (department_name, department_code, location_city, location_country, annual_budget_amount)
VALUES
    ('Engineering', 'ENG001', 'Berlin', 'Germany', 2500000.00),
    ('Human Resources', 'HR001', 'Munich', 'Germany', 500000.00),
    ('Finance', 'FIN001', 'Frankfurt', 'Germany', 900000.00),
    ('Sales', 'SAL001', 'Hamburg', 'Germany', 1200000.00);

COMMIT;

-- ------------------------------------------------------------
-- STEP 13: Seed baseline reference data for projects
-- ------------------------------------------------------------
INSERT INTO hr_schema.projects
    (project_name, project_description, project_start_date, project_status_label, total_project_budget, owning_department_id)
VALUES
    ('Platform Modernization', 'Migrate legacy platform to modern stack', CURRENT_DATE, 'IN_PROGRESS', 750000.00, 1),
    ('Talent Acquisition Revamp', 'Redesign hiring pipeline', CURRENT_DATE, 'PLANNED', 150000.00, 2),
    ('Quarterly Financial Audit', 'Internal audit for compliance', CURRENT_DATE, 'PLANNED', 90000.00, 3);

COMMIT;