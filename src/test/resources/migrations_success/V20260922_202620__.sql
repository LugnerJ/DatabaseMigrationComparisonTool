-- ============================================================
-- MIGRATION: Corporate HR & Project Management Schema
-- Includes: Roles/Users, Tables, Constraints, Permissions
-- ============================================================

-- ------------------------------------------------------------
-- SECTION 1: ROLES AND USERS
-- ------------------------------------------------------------

DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_readwrite;
DROP ROLE IF EXISTS app_service_user;
DROP ROLE IF EXISTS app_auditor;

CREATE ROLE app_admin WITH
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    CREATEDB
    CREATEROLE;

CREATE ROLE app_readonly WITH
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE app_readwrite WITH
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE app_service_user WITH
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE app_auditor WITH
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- SECTION 2: DROP EXISTING TABLES (IN DEPENDENCY ORDER)
-- ------------------------------------------------------------

DROP TABLE IF EXISTS employee_projects CASCADE;
DROP TABLE IF EXISTS project_milestones CASCADE;
DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS employee_salaries_history CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

-- ------------------------------------------------------------
-- SECTION 3: CREATE TABLE - departments
-- ------------------------------------------------------------

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_description TEXT,
    department_budget NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    department_location VARCHAR(200),
    department_created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    department_updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    department_is_active BOOLEAN NOT NULL DEFAULT TRUE
);

COMMENT ON TABLE departments IS 'Stores organizational department information including budget and location.';

-- ------------------------------------------------------------
-- SECTION 4: CREATE TABLE - employees
-- ------------------------------------------------------------

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    termination_date DATE,
    salary NUMERIC(12,2) NOT NULL CHECK (salary >= 0),
    job_title VARCHAR(150) NOT NULL DEFAULT 'UNASSIGNED',
    department_id INTEGER REFERENCES departments (department_id),
    manager_id INTEGER REFERENCES employees (employee_id),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

COMMENT ON TABLE employees IS 'Stores employee personal, employment, and hierarchical management information.';

-- ------------------------------------------------------------
-- SECTION 5: CREATE TABLE - employee_salaries_history
-- ------------------------------------------------------------

CREATE TABLE employee_salaries_history (
    salary_history_id BIGSERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees (employee_id) ON DELETE CASCADE,
    previous_salary NUMERIC(12,2) NOT NULL,
    new_salary NUMERIC(12,2) NOT NULL,
    change_reason VARCHAR(255),
    changed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    changed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER
);

COMMENT ON TABLE employee_salaries_history IS 'Tracks historical salary changes for auditing purposes.';

-- ------------------------------------------------------------
-- SECTION 6: CREATE TABLE - projects
-- ------------------------------------------------------------

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    project_status VARCHAR(50) NOT NULL DEFAULT 'PLANNED',
    project_budget NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    lead_department_id INTEGER REFERENCES departments (department_id),
    project_priority INTEGER NOT NULL DEFAULT 3,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

COMMENT ON TABLE projects IS 'Stores information about corporate projects and their associated departments.';

-- ------------------------------------------------------------
-- SECTION 7: CREATE TABLE - project_milestones
-- ------------------------------------------------------------

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects (project_id) ON DELETE CASCADE,
    milestone_name VARCHAR(200) NOT NULL,
    milestone_description TEXT,
    due_date DATE NOT NULL,
    completed_date DATE,
    milestone_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

COMMENT ON TABLE project_milestones IS 'Stores milestone checkpoints associated with individual projects.';

-- ------------------------------------------------------------
-- SECTION 8: CREATE TABLE - employee_projects (many-to-many)
-- ------------------------------------------------------------

CREATE TABLE employee_projects (
    employee_project_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees (employee_id) ON DELETE CASCADE,
    project_id INTEGER NOT NULL REFERENCES projects (project_id) ON DELETE CASCADE,
    role_on_project VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
    unassigned_date DATE,
    hours_allocated NUMERIC(6,2) NOT NULL DEFAULT 0,
    UNIQUE (employee_id, project_id)
);

COMMENT ON TABLE employee_projects IS 'Bridge table linking employees to the projects they are assigned to.';

-- ------------------------------------------------------------
-- SECTION 9: CREATE TABLE - audit_log
-- ------------------------------------------------------------

CREATE TABLE audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_identifier VARCHAR(100),
    changed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);

COMMENT ON TABLE audit_log IS 'Generic audit log table capturing changes across various application tables.';

-- ------------------------------------------------------------
-- SECTION 10: SCHEMA-LEVEL PERMISSIONS
-- ------------------------------------------------------------

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_readwrite;
GRANT USAGE ON SCHEMA public TO app_service_user;
GRANT USAGE ON SCHEMA public TO app_auditor;

-- ------------------------------------------------------------
-- SECTION 11: TABLE-LEVEL PERMISSIONS
-- ------------------------------------------------------------

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_readwrite;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite;

GRANT SELECT, INSERT, UPDATE ON departments TO app_service_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_service_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_service_user;
GRANT SELECT, INSERT, UPDATE ON employee_projects TO app_service_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO app_service_user;
GRANT SELECT, INSERT ON employee_salaries_history TO app_service_user;
GRANT SELECT ON audit_log TO app_service_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_service_user;

GRANT SELECT ON audit_log TO app_auditor;
GRANT SELECT ON employee_salaries_history TO app_auditor;
GRANT SELECT ON employees TO app_auditor;
GRANT SELECT ON departments TO app_auditor;

-- ------------------------------------------------------------
-- SECTION 12: REVOKE DEFAULT PUBLIC ACCESS
-- ------------------------------------------------------------

REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON employee_salaries_history FROM PUBLIC;
REVOKE ALL ON projects FROM PUBLIC;
REVOKE ALL ON project_milestones FROM PUBLIC;
REVOKE ALL ON employee_projects FROM PUBLIC;
REVOKE ALL ON audit_log FROM PUBLIC;