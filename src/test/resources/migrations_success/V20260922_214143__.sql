-- ============================================================================
-- COMPLEX MIGRATION SCRIPT
-- Purpose: Create core HR/Project schema tables, application roles, and
--          configure fine-grained permissions for each role.
-- Target : PostgreSQL 16
-- ============================================================================

-- ----------------------------------------------------------------------------
-- SECTION 1: CLEAN UP EXISTING OBJECTS (IDEMPOTENT RE-RUN SUPPORT)
-- ----------------------------------------------------------------------------

DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;

DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_readwrite;
DROP ROLE IF EXISTS app_auditor;

-- ----------------------------------------------------------------------------
-- SECTION 2: CREATE APPLICATION ROLES (USERS)
-- ----------------------------------------------------------------------------

CREATE ROLE app_admin WITH
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    CREATEDB
    NOSUPERUSER;

CREATE ROLE app_readonly WITH
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB;

CREATE ROLE app_readwrite WITH
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB;

CREATE ROLE app_auditor WITH
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB;

-- ----------------------------------------------------------------------------
-- SECTION 3: CREATE CORE TABLES
-- ----------------------------------------------------------------------------

-- Table: departments
CREATE TABLE departments (
    department_id       SERIAL PRIMARY KEY,
    department_name     VARCHAR(100) NOT NULL UNIQUE,
    location             VARCHAR(150),
    cost_center_code     VARCHAR(30),
    is_active            BOOLEAN NOT NULL DEFAULT TRUE,
    created_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Table: employees
CREATE TABLE employees (
    employee_id          SERIAL PRIMARY KEY,
    first_name            VARCHAR(80)  NOT NULL,
    last_name             VARCHAR(80)  NOT NULL,
    email                 VARCHAR(150) NOT NULL UNIQUE,
    phone_number           VARCHAR(30),
    hire_date              DATE NOT NULL DEFAULT CURRENT_DATE,
    salary                  NUMERIC(12,2) NOT NULL DEFAULT 0,
    department_id           INTEGER REFERENCES departments(department_id),
    manager_id               INTEGER REFERENCES employees(employee_id),
    employment_status         VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',
    created_at                 TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                  TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Table: projects
CREATE TABLE projects (
    project_id            SERIAL PRIMARY KEY,
    project_name           VARCHAR(150) NOT NULL,
    project_description      TEXT,
    start_date                DATE NOT NULL,
    end_date                   DATE,
    budget                       NUMERIC(14,2) NOT NULL DEFAULT 0,
    status                        VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    lead_department_id             INTEGER REFERENCES departments(department_id),
    created_at                       TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                        TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Table: employee_projects (many-to-many association)
CREATE TABLE employee_projects (
    employee_id            INTEGER NOT NULL REFERENCES employees(employee_id),
    project_id              INTEGER NOT NULL REFERENCES projects(project_id),
    role_in_project           VARCHAR(80) NOT NULL DEFAULT 'CONTRIBUTOR',
    allocation_percentage       NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    assigned_at                   TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    unassigned_at                  TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

-- Table: audit_log
CREATE TABLE audit_log (
    audit_id                BIGSERIAL PRIMARY KEY,
    table_name                VARCHAR(100) NOT NULL,
    operation                   VARCHAR(20)  NOT NULL,
    changed_by                    VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at                      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data                          TEXT,
    new_data                            TEXT
);

-- ----------------------------------------------------------------------------
-- SECTION 4: INDEXES FOR PERFORMANCE
-- ----------------------------------------------------------------------------

CREATE INDEX idx_employees_department_id ON employees (department_id);
CREATE INDEX idx_employees_manager_id ON employees (manager_id);
CREATE INDEX idx_projects_lead_department_id ON projects (lead_department_id);
CREATE INDEX idx_employee_projects_project_id ON employee_projects (project_id);
CREATE INDEX idx_audit_log_table_name ON audit_log (table_name);
CREATE INDEX idx_audit_log_changed_at ON audit_log (changed_at);

-- ----------------------------------------------------------------------------
-- SECTION 5: GRANT SCHEMA-LEVEL USAGE
-- ----------------------------------------------------------------------------

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_readwrite;
GRANT USAGE ON SCHEMA public TO app_auditor;

-- ----------------------------------------------------------------------------
-- SECTION 6: GRANT PERMISSIONS - APP_ADMIN (FULL CONTROL)
-- ----------------------------------------------------------------------------

GRANT ALL PRIVILEGES ON TABLE departments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE employee_projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE audit_log TO app_admin;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;

-- ----------------------------------------------------------------------------
-- SECTION 7: GRANT PERMISSIONS - APP_READONLY (SELECT ONLY)
-- ----------------------------------------------------------------------------

GRANT SELECT ON TABLE departments TO app_readonly;
GRANT SELECT ON TABLE employees TO app_readonly;
GRANT SELECT ON TABLE projects TO app_readonly;
GRANT SELECT ON TABLE employee_projects TO app_readonly;
GRANT SELECT ON TABLE audit_log TO app_readonly;

-- ----------------------------------------------------------------------------
-- SECTION 8: GRANT PERMISSIONS - APP_READWRITE (SELECT, INSERT, UPDATE, DELETE)
-- ----------------------------------------------------------------------------

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_projects TO app_readwrite;
GRANT SELECT, INSERT ON TABLE audit_log TO app_readwrite;

GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO app_readwrite;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO app_readwrite;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO app_readwrite;
GRANT USAGE, SELECT ON SEQUENCE audit_log_audit_id_seq TO app_readwrite;

-- ----------------------------------------------------------------------------
-- SECTION 9: GRANT PERMISSIONS - APP_AUDITOR (READ ONLY ON AUDIT DATA)
-- ----------------------------------------------------------------------------

GRANT SELECT ON TABLE audit_log TO app_auditor;
GRANT SELECT ON TABLE employees TO app_auditor;
GRANT SELECT ON TABLE departments TO app_auditor;

-- ----------------------------------------------------------------------------
-- SECTION 10: REVOKE DEFAULT PUBLIC ACCESS FOR SECURITY HARDENING
-- ----------------------------------------------------------------------------

REVOKE ALL ON TABLE departments FROM PUBLIC;
REVOKE ALL ON TABLE employees FROM PUBLIC;
REVOKE ALL ON TABLE projects FROM PUBLIC;
REVOKE ALL ON TABLE employee_projects FROM PUBLIC;
REVOKE ALL ON TABLE audit_log FROM PUBLIC;