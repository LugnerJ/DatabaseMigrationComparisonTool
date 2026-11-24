-- ============================================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates roles/users, schemas, multiple tables with relationships,
-- and configures permissions for a Human Resources / Project Management system
-- Target: PostgreSQL 16
-- ============================================================================

-- ----------------------------------------------------------------------------
-- SECTION 1: ROLE / USER MANAGEMENT
-- Drop existing roles if present, then recreate them with proper privileges
-- ----------------------------------------------------------------------------

DROP ROLE IF EXISTS app_admin;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER CREATEDB CREATEROLE;

DROP ROLE IF EXISTS app_readwrite;
CREATE ROLE app_readwrite WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

DROP ROLE IF EXISTS app_reporting;
CREATE ROLE app_reporting WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

DROP ROLE IF EXISTS app_auditor;
CREATE ROLE app_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

-- ----------------------------------------------------------------------------
-- SECTION 2: TABLE - departments
-- Stores organizational department information
-- ----------------------------------------------------------------------------

DROP TABLE IF EXISTS employee_projects CASCADE;
DROP TABLE IF EXISTS project_milestones CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS salaries CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS locations CASCADE;

CREATE TABLE departments (
    department_id BIGSERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_code CHAR(6) NOT NULL UNIQUE,
    description TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    annual_budget NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (annual_budget >= 0)
);

-- ----------------------------------------------------------------------------
-- SECTION 3: TABLE - locations
-- Physical office locations linked loosely to departments
-- ----------------------------------------------------------------------------

CREATE TABLE locations (
    location_id BIGSERIAL PRIMARY KEY,
    building_name VARCHAR(120) NOT NULL,
    street_address VARCHAR(200) NOT NULL,
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100),
    postal_code VARCHAR(20),
    country_name VARCHAR(100) NOT NULL,
    capacity INTEGER NOT NULL DEFAULT 0 CHECK (capacity >= 0),
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ----------------------------------------------------------------------------
-- SECTION 4: TABLE - employees
-- Core employee master data with self-referencing manager relationship
-- ----------------------------------------------------------------------------

CREATE TABLE employees (
    employee_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(80) NOT NULL,
    last_name VARCHAR(80) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(120) NOT NULL,
    department_id BIGINT REFERENCES departments (department_id) ON DELETE RESTRICT,
    manager_id BIGINT REFERENCES employees (employee_id) ON DELETE RESTRICT,
    location_id BIGINT REFERENCES locations (location_id) ON DELETE RESTRICT,
    employment_status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE' CHECK (employment_status IN ('ACTIVE','ON_LEAVE','TERMINATED','RETIRED')),
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ----------------------------------------------------------------------------
-- SECTION 5: TABLE - salaries
-- Historical salary tracking per employee with effective date ranges
-- ----------------------------------------------------------------------------

CREATE TABLE salaries (
    salary_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES employees (employee_id) ON DELETE CASCADE,
    base_salary NUMERIC(12,2) NOT NULL CHECK (base_salary >= 0),
    bonus_amount NUMERIC(12,2) NOT NULL DEFAULT 0.00 CHECK (bonus_amount >= 0),
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    effective_from DATE NOT NULL DEFAULT CURRENT_DATE,
    effective_to DATE,
    approved_by BIGINT REFERENCES employees (employee_id) ON DELETE RESTRICT,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_effective_period CHECK (effective_to IS NULL OR effective_to > effective_from)
);

-- ----------------------------------------------------------------------------
-- SECTION 6: TABLE - projects
-- Project master records with owning department
-- ----------------------------------------------------------------------------

CREATE TABLE projects (
    project_id BIGSERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_code VARCHAR(30) NOT NULL UNIQUE,
    department_id BIGINT REFERENCES departments (department_id) ON DELETE RESTRICT,
    start_date DATE NOT NULL,
    end_date DATE,
    project_status VARCHAR(20) NOT NULL DEFAULT 'PLANNED' CHECK (project_status IN ('PLANNED','IN_PROGRESS','ON_HOLD','COMPLETED','CANCELLED')),
    total_budget NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (total_budget >= 0),
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_project_dates CHECK (end_date IS NULL OR end_date >= start_date)
);

-- ----------------------------------------------------------------------------
-- SECTION 7: TABLE - project_milestones
-- Milestone tracking for individual projects
-- ----------------------------------------------------------------------------

CREATE TABLE project_milestones (
    milestone_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES projects (project_id) ON DELETE CASCADE,
    milestone_name VARCHAR(150) NOT NULL,
    due_date DATE NOT NULL,
    completed_date DATE,
    is_completed BOOLEAN NOT NULL DEFAULT FALSE,
    notes TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ----------------------------------------------------------------------------
-- SECTION 8: TABLE - employee_projects
-- Many-to-many linking table between employees and projects
-- ----------------------------------------------------------------------------

CREATE TABLE employee_projects (
    employee_project_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES employees (employee_id) ON DELETE CASCADE,
    project_id BIGINT NOT NULL REFERENCES projects (project_id) ON DELETE CASCADE,
    role_on_project VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    allocation_percentage NUMERIC(5,2) NOT NULL DEFAULT 100.00 CHECK (allocation_percentage > 0 AND allocation_percentage <= 100),
    assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
    removed_date DATE,
    CONSTRAINT uq_employee_project UNIQUE (employee_id, project_id)
);

-- ----------------------------------------------------------------------------
-- SECTION 9: TABLE - audit_log
-- Generic audit trail for tracking changes across the system
-- ----------------------------------------------------------------------------

CREATE TABLE audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id BIGINT NOT NULL,
    action_type VARCHAR(20) NOT NULL CHECK (action_type IN ('INSERT','UPDATE','DELETE')),
    changed_by VARCHAR(150) NOT NULL DEFAULT CURRENT_USER,
    change_description TEXT,
    changed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ----------------------------------------------------------------------------
-- SECTION 10: PERMISSION MANAGEMENT
-- Revoke default public privileges, then grant fine grained access
-- ----------------------------------------------------------------------------

REVOKE ALL ON departments, locations, employees, salaries, projects, project_milestones, employee_projects, audit_log FROM PUBLIC;

GRANT ALL PRIVILEGES ON departments, locations, employees, salaries, projects, project_milestones, employee_projects, audit_log TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments, locations, employees, salaries, projects, project_milestones, employee_projects TO app_readwrite;
GRANT SELECT ON audit_log TO app_readwrite;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite;

GRANT SELECT ON departments, locations, employees, salaries, projects, project_milestones, employee_projects, audit_log TO app_readonly;

GRANT SELECT ON departments, projects, project_milestones, employee_projects TO app_reporting;

GRANT SELECT ON audit_log, employees, salaries TO app_auditor;
GRANT INSERT ON audit_log TO app_auditor;

-- ----------------------------------------------------------------------------
-- SECTION 11: SEED REFERENCE DATA
-- Insert baseline department and location rows for immediate usability
-- ----------------------------------------------------------------------------

INSERT INTO departments (department_name, department_code, description, annual_budget)
VALUES
    ('Human Resources', 'HR0001', 'Handles recruitment, benefits and employee relations', 250000.00),
    ('Engineering', 'ENG001', 'Responsible for product development and technical infrastructure', 1500000.00),
    ('Finance', 'FIN001', 'Manages budgeting, accounting and financial reporting', 500000.00),
    ('Sales', 'SAL001', 'Drives revenue generation and customer acquisition', 750000.00);

INSERT INTO locations (building_name, street_address, city, state_province, postal_code, country_name, capacity)
VALUES
    ('Headquarters Tower', '100 Main Street', 'Metropolis', 'NY', '10001', 'United States', 500),
    ('West Campus Building B', '55 Innovation Way', 'Sunnyvale', 'CA', '94085', 'United States', 300);

-- ============================================================================
-- END OF MIGRATION SCRIPT
-- ============================================================================