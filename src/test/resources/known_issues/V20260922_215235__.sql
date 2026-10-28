-- ============================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates roles, tables, relationships, indexes and permissions
-- Compatible with PostgreSQL 16
-- ============================================================

-- ------------------------------------------------------------
-- SECTION 1: ROLE / USER MANAGEMENT
-- ------------------------------------------------------------

DROP ROLE IF EXISTS app_admin_user;
CREATE ROLE app_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER CREATEDB CREATEROLE;

DROP ROLE IF EXISTS app_write_user;
CREATE ROLE app_write_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

DROP ROLE IF EXISTS app_read_user;
CREATE ROLE app_read_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

DROP ROLE IF EXISTS app_audit_user;
CREATE ROLE app_audit_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

-- ------------------------------------------------------------
-- SECTION 2: DROP EXISTING TABLES (REVERSE DEPENDENCY ORDER)
-- ------------------------------------------------------------

DROP TABLE IF EXISTS employee_project_assignments;
DROP TABLE IF EXISTS project_budgets;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_salaries;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_log_entries;
DROP TABLE IF EXISTS company_locations;

-- ------------------------------------------------------------
-- SECTION 3: TABLE CREATION
-- ------------------------------------------------------------

CREATE TABLE company_locations (
    location_id SERIAL PRIMARY KEY,
    location_name VARCHAR(150) NOT NULL,
    address_line_one VARCHAR(255) NOT NULL,
    address_line_two VARCHAR(255),
    city_name VARCHAR(100) NOT NULL,
    state_or_province VARCHAR(100),
    postal_code VARCHAR(20),
    country_name VARCHAR(100) NOT NULL DEFAULT 'Unknown',
    created_at_timestamp TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at_timestamp TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(120) NOT NULL,
    department_code VARCHAR(20) NOT NULL UNIQUE,
    location_id INTEGER,
    department_head_name VARCHAR(150),
    is_active_department BOOLEAN NOT NULL DEFAULT TRUE,
    created_at_timestamp TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_department_location
        FOREIGN KEY (location_id)
        REFERENCES company_locations (location_id)
        ON DELETE RESTRICT
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date_value DATE NOT NULL DEFAULT CURRENT_DATE,
    department_id INTEGER,
    job_title VARCHAR(120) NOT NULL DEFAULT 'Unassigned',
    is_currently_employed BOOLEAN NOT NULL DEFAULT TRUE,
    manager_employee_id INTEGER,
    created_at_timestamp TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at_timestamp TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employee_department
        FOREIGN KEY (department_id)
        REFERENCES departments (department_id)
        ON DELETE RESTRICT,
    CONSTRAINT fk_employee_manager
        FOREIGN KEY (manager_employee_id)
        REFERENCES employees (employee_id)
        ON DELETE RESTRICT
);

CREATE TABLE employee_salaries (
    salary_record_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL,
    base_salary_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    bonus_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    currency_code VARCHAR(10) NOT NULL DEFAULT 'USD',
    effective_start_date DATE NOT NULL DEFAULT CURRENT_DATE,
    effective_end_date DATE,
    created_at_timestamp TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_salary_employee
        FOREIGN KEY (employee_id)
        REFERENCES employees (employee_id)
        ON DELETE RESTRICT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    department_id INTEGER,
    project_start_date DATE NOT NULL DEFAULT CURRENT_DATE,
    project_end_date DATE,
    project_status VARCHAR(50) NOT NULL DEFAULT 'PLANNED',
    created_at_timestamp TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_project_department
        FOREIGN KEY (department_id)
        REFERENCES departments (department_id)
        ON DELETE RESTRICT
);

CREATE TABLE project_budgets (
    budget_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    allocated_budget_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    spent_budget_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    budget_currency_code VARCHAR(10) NOT NULL DEFAULT 'USD',
    fiscal_year_value INTEGER NOT NULL DEFAULT EXTRACT(YEAR FROM CURRENT_DATE)::INTEGER,
    created_at_timestamp TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_budget_project
        FOREIGN KEY (project_id)
        REFERENCES projects (project_id)
        ON DELETE RESTRICT
);

CREATE TABLE employee_project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL,
    project_id INTEGER NOT NULL,
    assignment_role_name VARCHAR(100) NOT NULL DEFAULT 'Contributor',
    hours_allocated_per_week NUMERIC(5, 2) NOT NULL DEFAULT 40.00,
    assignment_start_date DATE NOT NULL DEFAULT CURRENT_DATE,
    assignment_end_date DATE,
    created_at_timestamp TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_assignment_employee
        FOREIGN KEY (employee_id)
        REFERENCES employees (employee_id)
        ON DELETE RESTRICT,
    CONSTRAINT fk_assignment_project
        FOREIGN KEY (project_id)
        REFERENCES projects (project_id)
        ON DELETE RESTRICT,
    CONSTRAINT unique_employee_project_pair
        UNIQUE (employee_id, project_id)
);

CREATE TABLE audit_log_entries (
    audit_entry_id BIGSERIAL PRIMARY KEY,
    table_name_value VARCHAR(120) NOT NULL,
    operation_type_value VARCHAR(20) NOT NULL,
    changed_by_user_name VARCHAR(150) NOT NULL DEFAULT CURRENT_USER,
    change_description TEXT,
    row_identifier_value INTEGER,
    changed_at_timestamp TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- SECTION 4: INDEXES
-- ------------------------------------------------------------

DROP INDEX IF EXISTS idx_employees_department_id;
CREATE INDEX idx_employees_department_id ON employees (department_id);

DROP INDEX IF EXISTS idx_employees_manager_id;
CREATE INDEX idx_employees_manager_id ON employees (manager_employee_id);

DROP INDEX IF EXISTS idx_projects_department_id;
CREATE INDEX idx_projects_department_id ON projects (department_id);

DROP INDEX IF EXISTS idx_assignments_employee_id;
CREATE INDEX idx_assignments_employee_id ON employee_project_assignments (employee_id);

DROP INDEX IF EXISTS idx_assignments_project_id;
CREATE INDEX idx_assignments_project_id ON employee_project_assignments (project_id);

DROP INDEX IF EXISTS idx_audit_table_name;
CREATE INDEX idx_audit_table_name ON audit_log_entries (table_name_value);

-- ------------------------------------------------------------
-- SECTION 5: ALTER TABLE ADJUSTMENTS (AUTOCOMMIT, NON-VIEW ONLY)
-- ------------------------------------------------------------

ALTER TABLE employees ADD COLUMN IF NOT EXISTS employee_notes_text TEXT;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_priority_level INTEGER NOT NULL DEFAULT 1;

ALTER TABLE company_locations ADD COLUMN IF NOT EXISTS timezone_name VARCHAR(60) NOT NULL DEFAULT 'UTC';

-- ------------------------------------------------------------
-- SECTION 6: PERMISSIONS AND GRANTS
-- ------------------------------------------------------------

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM app_read_user;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM app_write_user;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM app_audit_user;

GRANT USAGE ON SCHEMA public TO app_read_user;
GRANT USAGE ON SCHEMA public TO app_write_user;
GRANT USAGE ON SCHEMA public TO app_audit_user;
GRANT USAGE ON SCHEMA public TO app_admin_user;

GRANT SELECT ON company_locations TO app_read_user;
GRANT SELECT ON departments TO app_read_user;
GRANT SELECT ON employees TO app_read_user;
GRANT SELECT ON employee_salaries TO app_read_user;
GRANT SELECT ON projects TO app_read_user;
GRANT SELECT ON project_budgets TO app_read_user;
GRANT SELECT ON employee_project_assignments TO app_read_user;
GRANT SELECT ON audit_log_entries TO app_read_user;

GRANT SELECT, INSERT, UPDATE ON company_locations TO app_write_user;
GRANT SELECT, INSERT, UPDATE ON departments TO app_write_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_write_user;
GRANT SELECT, INSERT, UPDATE ON employee_salaries TO app_write_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_write_user;
GRANT SELECT, INSERT, UPDATE ON project_budgets TO app_write_user;
GRANT SELECT, INSERT, UPDATE ON employee_project_assignments TO app_write_user;

GRANT SELECT, INSERT ON audit_log_entries TO app_audit_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_write_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin_user;
GRANT USAGE, SELECT ON audit_log_entries_audit_entry_id_seq TO app_audit_user;

-- ------------------------------------------------------------
-- SECTION 7: FINAL COMMENTS FOR DOCUMENTATION
-- ------------------------------------------------------------

COMMENT ON TABLE departments IS 'Stores organizational department information linked to physical locations';
COMMENT ON TABLE employees IS 'Stores employee personal and employment information including manager hierarchy';
COMMENT ON TABLE employee_salaries IS 'Historical record of employee compensation over time';
COMMENT ON TABLE projects IS 'Stores project metadata associated with departments';
COMMENT ON TABLE project_budgets IS 'Financial budget tracking per project per fiscal year';
COMMENT ON TABLE employee_project_assignments IS 'Junction table mapping employees to projects with role and allocation details';
COMMENT ON TABLE audit_log_entries IS 'Generic audit trail table for tracking changes across the schema';
COMMENT ON TABLE company_locations IS 'Physical office or site locations for the organization';