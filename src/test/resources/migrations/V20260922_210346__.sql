-- ============================================================
-- MIGRATION: Corporate HR & Project Management Schema
-- Includes: Departments, Employees, Projects, Salaries,
-- Employee-Project assignments, Performance Reviews, Audit Log
-- Also creates application roles/users and configures grants
-- ============================================================

-- ------------------------------------------------------------
-- SECTION 1: Cleanup existing objects (idempotent migration)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS performance_reviews;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;

DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_readwrite;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS hr_manager;
DROP ROLE IF EXISTS project_lead;

-- ------------------------------------------------------------
-- SECTION 2: Create application roles/users with strong password
-- ------------------------------------------------------------
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER CREATEDB CREATEROLE CONNECTION LIMIT 20;
CREATE ROLE app_readwrite WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE CONNECTION LIMIT 50;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE CONNECTION LIMIT 100;
CREATE ROLE hr_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE CONNECTION LIMIT 10;
CREATE ROLE project_lead WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE CONNECTION LIMIT 10;

-- ------------------------------------------------------------
-- SECTION 3: Core table definitions
-- ------------------------------------------------------------

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_code VARCHAR(20) NOT NULL UNIQUE,
    location VARCHAR(255),
    budget_allocation NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(150) NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    manager_id BIGINT,
    employment_status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_code VARCHAR(30) NOT NULL UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    project_lead_id BIGINT,
    start_date DATE NOT NULL,
    end_date DATE,
    project_status VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    estimated_cost NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_project_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES employees(employee_id),
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    role_on_project VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    hours_allocated NUMERIC(6,2) NOT NULL DEFAULT 0.00,
    assigned_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (employee_id, project_id)
);

CREATE TABLE salaries (
    salary_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES employees(employee_id),
    base_salary NUMERIC(14,2) NOT NULL,
    bonus NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    currency_code VARCHAR(3) NOT NULL DEFAULT 'USD',
    effective_from DATE NOT NULL,
    effective_to DATE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE performance_reviews (
    review_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES employees(employee_id),
    reviewer_id BIGINT REFERENCES employees(employee_id),
    review_period_start DATE NOT NULL,
    review_period_end DATE NOT NULL,
    overall_rating NUMERIC(3,1) NOT NULL DEFAULT 0.0,
    strengths_summary TEXT,
    improvement_summary TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    changed_by VARCHAR(150) NOT NULL DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);

-- ------------------------------------------------------------
-- SECTION 4: Additional foreign key relationships (self references)
-- ------------------------------------------------------------
ALTER TABLE employees ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id);
ALTER TABLE projects ADD CONSTRAINT fk_projects_lead FOREIGN KEY (project_lead_id) REFERENCES employees(employee_id);

-- ------------------------------------------------------------
-- SECTION 5: Ownership assignment for administrative role
-- ------------------------------------------------------------
ALTER TABLE departments OWNER TO app_admin;
ALTER TABLE employees OWNER TO app_admin;
ALTER TABLE projects OWNER TO app_admin;
ALTER TABLE employee_projects OWNER TO app_admin;
ALTER TABLE salaries OWNER TO app_admin;
ALTER TABLE performance_reviews OWNER TO app_admin;
ALTER TABLE audit_log OWNER TO app_admin;

-- ------------------------------------------------------------
-- SECTION 6: Grants for read/write role covering operational tables
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON salaries TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON performance_reviews TO app_readwrite;
GRANT SELECT ON audit_log TO app_readwrite;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite;

-- ------------------------------------------------------------
-- SECTION 7: Grants for read-only reporting role
-- ------------------------------------------------------------
GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON employee_projects TO app_readonly;
GRANT SELECT ON salaries TO app_readonly;
GRANT SELECT ON performance_reviews TO app_readonly;
GRANT SELECT ON audit_log TO app_readonly;

-- ------------------------------------------------------------
-- SECTION 8: Grants for HR manager role limited to HR-relevant tables
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON salaries TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON performance_reviews TO hr_manager;
GRANT SELECT ON departments TO hr_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_manager;

-- ------------------------------------------------------------
-- SECTION 9: Grants for project lead role limited to project data
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE ON projects TO project_lead;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO project_lead;
GRANT SELECT ON employees TO project_lead;
GRANT SELECT ON departments TO project_lead;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO project_lead;

-- ------------------------------------------------------------
-- SECTION 10: Explicit revocations to enforce least privilege
-- ------------------------------------------------------------
REVOKE INSERT, UPDATE, DELETE ON departments FROM app_readonly;
REVOKE INSERT, UPDATE, DELETE ON employees FROM app_readonly;
REVOKE INSERT, UPDATE, DELETE ON projects FROM app_readonly;
REVOKE INSERT, UPDATE, DELETE ON employee_projects FROM app_readonly;
REVOKE INSERT, UPDATE, DELETE ON salaries FROM app_readonly;
REVOKE INSERT, UPDATE, DELETE ON performance_reviews FROM app_readonly;
REVOKE ALL PRIVILEGES ON audit_log FROM hr_manager;
REVOKE ALL PRIVILEGES ON audit_log FROM project_lead;
REVOKE DELETE ON employees FROM hr_manager;
REVOKE DELETE ON salaries FROM hr_manager;