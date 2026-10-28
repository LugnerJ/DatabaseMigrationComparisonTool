-- =========================================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates roles, tables, indexes and configures permissions
-- Idempotent: existing objects are dropped before creation
-- =========================================================================

-- -------------------------------------------------------------------------
-- 1. CLEAN UP EXISTING OBJECTS (in dependency-safe order)
-- -------------------------------------------------------------------------
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP INDEX IF EXISTS idx_employees_department_id;
DROP INDEX IF EXISTS idx_employees_email;
DROP INDEX IF EXISTS idx_projects_department_id;
DROP INDEX IF EXISTS idx_employee_projects_employee_id;
DROP INDEX IF EXISTS idx_employee_projects_project_id;
DROP INDEX IF EXISTS idx_audit_log_created_at;

DROP ROLE IF EXISTS app_admin_role;
DROP ROLE IF EXISTS app_writer_role;
DROP ROLE IF EXISTS app_readonly_role;
DROP ROLE IF EXISTS app_service_account;

-- -------------------------------------------------------------------------
-- 2. CREATE ROLES / USERS
-- -------------------------------------------------------------------------
CREATE ROLE app_admin_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;
CREATE ROLE app_writer_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readonly_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_service_account WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- -------------------------------------------------------------------------
-- 3. CREATE CORE BUSINESS TABLES
-- -------------------------------------------------------------------------

-- Departments table: represents organizational units within the company
CREATE TABLE departments (
    department_id       BIGINT NOT NULL PRIMARY KEY,
    department_name     VARCHAR(150) NOT NULL,
    department_code     VARCHAR(20) NOT NULL,
    is_active            BOOLEAN NOT NULL DEFAULT TRUE,
    created_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    department_budget    NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    department_location  VARCHAR(200)
);

-- Employees table: stores information about every staff member in the company
CREATE TABLE employees (
    employee_id          BIGINT NOT NULL PRIMARY KEY,
    first_name           VARCHAR(100) NOT NULL,
    last_name            VARCHAR(100) NOT NULL,
    email                VARCHAR(255) NOT NULL,
    phone_number         VARCHAR(30),
    hire_date            DATE NOT NULL,
    job_title            VARCHAR(150),
    salary               NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    department_id        BIGINT,
    manager_id           BIGINT,
    is_active            BOOLEAN NOT NULL DEFAULT TRUE,
    created_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES departments (department_id),
    CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees (employee_id)
);

-- Projects table: stores information about ongoing and completed projects
CREATE TABLE projects (
    project_id           BIGINT NOT NULL PRIMARY KEY,
    project_name         VARCHAR(200) NOT NULL,
    project_description  TEXT,
    department_id        BIGINT,
    start_date           DATE NOT NULL,
    end_date             DATE,
    project_status        VARCHAR(50) NOT NULL DEFAULT 'PLANNED',
    total_budget          NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    created_at            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_projects_department FOREIGN KEY (department_id) REFERENCES departments (department_id)
);

-- Junction table representing many-to-many relationship between employees and projects
CREATE TABLE employee_projects (
    employee_project_id   BIGINT NOT NULL PRIMARY KEY,
    employee_id            BIGINT NOT NULL,
    project_id             BIGINT NOT NULL,
    role_on_project        VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    allocation_percentage  NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    assigned_at             TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employee_projects_employee FOREIGN KEY (employee_id) REFERENCES employees (employee_id),
    CONSTRAINT fk_employee_projects_project FOREIGN KEY (project_id) REFERENCES projects (project_id),
    CONSTRAINT uq_employee_project UNIQUE (employee_id, project_id)
);

-- Audit log table: tracks changes and important events across the system
CREATE TABLE audit_log (
    audit_id              BIGINT NOT NULL PRIMARY KEY,
    table_name             VARCHAR(150) NOT NULL,
    record_id               BIGINT NOT NULL,
    action_performed        VARCHAR(50) NOT NULL,
    performed_by             VARCHAR(150) NOT NULL,
    performed_at             TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_value_summary        TEXT,
    new_value_summary        TEXT
);

-- -------------------------------------------------------------------------
-- 4. CREATE SUPPORTING INDEXES FOR PERFORMANCE
-- -------------------------------------------------------------------------
CREATE INDEX idx_employees_department_id ON employees (department_id);
CREATE INDEX idx_employees_email ON employees (email);
CREATE INDEX idx_projects_department_id ON projects (department_id);
CREATE INDEX idx_employee_projects_employee_id ON employee_projects (employee_id);
CREATE INDEX idx_employee_projects_project_id ON employee_projects (project_id);
CREATE INDEX idx_audit_log_created_at ON audit_log (performed_at);

-- -------------------------------------------------------------------------
-- 5. GRANT SCHEMA-LEVEL USAGE PERMISSIONS TO ROLES
-- -------------------------------------------------------------------------
GRANT USAGE ON SCHEMA public TO app_admin_role;
GRANT USAGE ON SCHEMA public TO app_writer_role;
GRANT USAGE ON SCHEMA public TO app_readonly_role;
GRANT USAGE ON SCHEMA public TO app_service_account;

-- -------------------------------------------------------------------------
-- 6. GRANT TABLE-LEVEL PERMISSIONS FOR ADMIN ROLE (FULL ACCESS)
-- -------------------------------------------------------------------------
GRANT ALL PRIVILEGES ON TABLE departments TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE employees TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE employee_projects TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE audit_log TO app_admin_role;

-- -------------------------------------------------------------------------
-- 7. GRANT TABLE-LEVEL PERMISSIONS FOR WRITER ROLE (READ / WRITE, NO DELETE)
-- -------------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE ON TABLE departments TO app_writer_role;
GRANT SELECT, INSERT, UPDATE ON TABLE employees TO app_writer_role;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO app_writer_role;
GRANT SELECT, INSERT, UPDATE ON TABLE employee_projects TO app_writer_role;
GRANT SELECT, INSERT ON TABLE audit_log TO app_writer_role;

-- -------------------------------------------------------------------------
-- 8. GRANT TABLE-LEVEL PERMISSIONS FOR READONLY ROLE
-- -------------------------------------------------------------------------
GRANT SELECT ON TABLE departments TO app_readonly_role;
GRANT SELECT ON TABLE employees TO app_readonly_role;
GRANT SELECT ON TABLE projects TO app_readonly_role;
GRANT SELECT ON TABLE employee_projects TO app_readonly_role;
GRANT SELECT ON TABLE audit_log TO app_readonly_role;

-- -------------------------------------------------------------------------
-- 9. GRANT LIMITED PERMISSIONS FOR SERVICE ACCOUNT (AUDIT WRITES ONLY)
-- -------------------------------------------------------------------------
GRANT SELECT ON TABLE departments TO app_service_account;
GRANT SELECT ON TABLE employees TO app_service_account;
GRANT SELECT ON TABLE projects TO app_service_account;
GRANT SELECT ON TABLE employee_projects TO app_service_account;
GRANT INSERT ON TABLE audit_log TO app_service_account;

-- -------------------------------------------------------------------------
-- 10. REVOKE DANGEROUS PUBLIC PRIVILEGES TO ENFORCE PRINCIPLE OF LEAST PRIVILEGE
-- -------------------------------------------------------------------------
REVOKE ALL PRIVILEGES ON TABLE departments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE employees FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE employee_projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE audit_log FROM PUBLIC;

-- -------------------------------------------------------------------------
-- 11. ALTER TABLE OPERATIONS (ALLOWED USAGE ONLY, NOT ON VIEWS, NO NEW CHECKS)
-- -------------------------------------------------------------------------
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN external_reference_code VARCHAR(100);
ALTER TABLE audit_log ADD COLUMN client_ip_address VARCHAR(50);

-- -------------------------------------------------------------------------
-- 12. FINAL SANITY GRANTS ENSURING SEQUENCE USAGE FOR FUTURE INSERTS
-- -------------------------------------------------------------------------
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_service_account;