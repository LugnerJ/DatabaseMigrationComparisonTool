-- ============================================================
-- MIGRATION: Corporate Management System - Full Schema Setup
-- ============================================================

-- ------------------------------------------------------------
-- SECTION 1: ROLE / USER MANAGEMENT
-- ------------------------------------------------------------

DROP ROLE IF EXISTS app_admin_role;
CREATE ROLE app_admin_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER CREATEDB CREATEROLE;

DROP ROLE IF EXISTS app_writer_role;
CREATE ROLE app_writer_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

DROP ROLE IF EXISTS app_readonly_role;
CREATE ROLE app_readonly_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

DROP ROLE IF EXISTS app_auditor_role;
CREATE ROLE app_auditor_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

-- ------------------------------------------------------------
-- SECTION 2: DROP EXISTING TABLES (CHILD -> PARENT ORDER)
-- ------------------------------------------------------------

DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS companies;

-- ------------------------------------------------------------
-- SECTION 3: CREATE TABLES (PARENT -> CHILD ORDER)
-- ------------------------------------------------------------

CREATE TABLE companies (
    company_id BIGSERIAL PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    company_address VARCHAR(500),
    company_tax_identifier VARCHAR(50) UNIQUE,
    founded_on DATE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id BIGSERIAL PRIMARY KEY,
    company_id BIGINT NOT NULL REFERENCES companies (company_id) ON DELETE CASCADE,
    department_name VARCHAR(255) NOT NULL,
    department_code VARCHAR(20) NOT NULL,
    annual_budget NUMERIC(18, 2) NOT NULL DEFAULT 0,
    established_on DATE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_department_code_per_company UNIQUE (company_id, department_code)
);

CREATE TABLE employees (
    employee_id BIGSERIAL PRIMARY KEY,
    company_id BIGINT NOT NULL REFERENCES companies (company_id) ON DELETE CASCADE,
    department_id BIGINT REFERENCES departments (department_id) ON DELETE RESTRICT,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    hire_date DATE NOT NULL,
    termination_date DATE,
    base_salary NUMERIC(18, 2) NOT NULL DEFAULT 0,
    employment_status VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',
    manager_id BIGINT REFERENCES employees (employee_id) ON DELETE SET NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id BIGSERIAL PRIMARY KEY,
    company_id BIGINT NOT NULL REFERENCES companies (company_id) ON DELETE CASCADE,
    project_name VARCHAR(255) NOT NULL,
    project_description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    project_budget NUMERIC(18, 2) NOT NULL DEFAULT 0,
    project_status VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_project_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES employees (employee_id) ON DELETE CASCADE,
    project_id BIGINT NOT NULL REFERENCES projects (project_id) ON DELETE CASCADE,
    project_role VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    allocation_percentage NUMERIC(5, 2) NOT NULL DEFAULT 100.00,
    assigned_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    removed_at TIMESTAMP,
    CONSTRAINT uq_employee_project UNIQUE (employee_id, project_id)
);

CREATE TABLE salaries (
    salary_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES employees (employee_id) ON DELETE CASCADE,
    salary_amount NUMERIC(18, 2) NOT NULL,
    currency_code VARCHAR(10) NOT NULL DEFAULT 'USD',
    effective_date DATE NOT NULL,
    end_date DATE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_log (
    audit_log_id BIGSERIAL PRIMARY KEY,
    affected_table_name VARCHAR(100) NOT NULL,
    affected_record_id BIGINT,
    operation_type VARCHAR(20) NOT NULL,
    changed_by_user VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    old_data_snapshot TEXT,
    new_data_snapshot TEXT,
    changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- SECTION 4: ADDITIONAL CONSTRAINTS VIA ALTER TABLE (AUTOCOMMIT)
-- ------------------------------------------------------------

ALTER TABLE employees ADD CONSTRAINT chk_employees_base_salary_positive CHECK (base_salary >= 0);

ALTER TABLE projects ADD CONSTRAINT chk_projects_budget_positive CHECK (project_budget >= 0);

ALTER TABLE employee_projects ADD CONSTRAINT chk_allocation_percentage_range CHECK (allocation_percentage >= 0 AND allocation_percentage <= 100);

ALTER TABLE salaries ADD CONSTRAINT chk_salary_amount_positive CHECK (salary_amount >= 0);

-- ------------------------------------------------------------
-- SECTION 5: INDEXES FOR PERFORMANCE
-- ------------------------------------------------------------

CREATE INDEX idx_departments_company_id ON departments (company_id);
CREATE INDEX idx_employees_company_id ON employees (company_id);
CREATE INDEX idx_employees_department_id ON employees (department_id);
CREATE INDEX idx_employees_manager_id ON employees (manager_id);
CREATE INDEX idx_projects_company_id ON projects (company_id);
CREATE INDEX idx_employee_projects_employee_id ON employee_projects (employee_id);
CREATE INDEX idx_employee_projects_project_id ON employee_projects (project_id);
CREATE INDEX idx_salaries_employee_id ON salaries (employee_id);
CREATE INDEX idx_audit_log_table_name ON audit_log (affected_table_name);
CREATE INDEX idx_audit_log_changed_at ON audit_log (changed_at);

-- ------------------------------------------------------------
-- SECTION 6: PERMISSIONS AND GRANTS
-- ------------------------------------------------------------

REVOKE ALL ON companies FROM PUBLIC;
REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON projects FROM PUBLIC;
REVOKE ALL ON employee_projects FROM PUBLIC;
REVOKE ALL ON salaries FROM PUBLIC;
REVOKE ALL ON audit_log FROM PUBLIC;

GRANT ALL PRIVILEGES ON companies TO app_admin_role;
GRANT ALL PRIVILEGES ON departments TO app_admin_role;
GRANT ALL PRIVILEGES ON employees TO app_admin_role;
GRANT ALL PRIVILEGES ON projects TO app_admin_role;
GRANT ALL PRIVILEGES ON employee_projects TO app_admin_role;
GRANT ALL PRIVILEGES ON salaries TO app_admin_role;
GRANT ALL PRIVILEGES ON audit_log TO app_admin_role;

GRANT SELECT, INSERT, UPDATE ON companies TO app_writer_role;
GRANT SELECT, INSERT, UPDATE ON departments TO app_writer_role;
GRANT SELECT, INSERT, UPDATE ON employees TO app_writer_role;
GRANT SELECT, INSERT, UPDATE ON projects TO app_writer_role;
GRANT SELECT, INSERT, UPDATE ON employee_projects TO app_writer_role;
GRANT SELECT, INSERT, UPDATE ON salaries TO app_writer_role;
GRANT SELECT, INSERT ON audit_log TO app_writer_role;

GRANT SELECT ON companies TO app_readonly_role;
GRANT SELECT ON departments TO app_readonly_role;
GRANT SELECT ON employees TO app_readonly_role;
GRANT SELECT ON projects TO app_readonly_role;
GRANT SELECT ON employee_projects TO app_readonly_role;
GRANT SELECT ON salaries TO app_readonly_role;
GRANT SELECT ON audit_log TO app_readonly_role;

GRANT SELECT ON audit_log TO app_auditor_role;
GRANT SELECT ON companies TO app_auditor_role;
GRANT SELECT ON departments TO app_auditor_role;
GRANT SELECT ON employees TO app_auditor_role;
GRANT SELECT ON salaries TO app_auditor_role;

GRANT USAGE, SELECT ON SEQUENCE companies_company_id_seq TO app_writer_role;
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO app_writer_role;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO app_writer_role;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO app_writer_role;
GRANT USAGE, SELECT ON SEQUENCE employee_projects_employee_project_id_seq TO app_writer_role;
GRANT USAGE, SELECT ON SEQUENCE salaries_salary_id_seq TO app_writer_role;
GRANT USAGE, SELECT ON SEQUENCE audit_log_audit_log_id_seq TO app_writer_role;