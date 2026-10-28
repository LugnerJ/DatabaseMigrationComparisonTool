-- ============================================================================
-- COMPLEX MIGRATION SCRIPT: MULTI-TABLE SCHEMA WITH ROLES AND PERMISSIONS
-- Target: PostgreSQL 16
-- Purpose: Create a comprehensive HR/Project management schema with
--          role-based access control for multiple application users.
-- ============================================================================

-- ----------------------------------------------------------------------------
-- SECTION 1: ROLE / USER MANAGEMENT
-- Drop existing roles if they exist, then recreate them with fresh privileges
-- ----------------------------------------------------------------------------

DROP ROLE IF EXISTS app_admin_role;
CREATE ROLE app_admin_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER CREATEDB CREATEROLE;

DROP ROLE IF EXISTS app_readwrite_role;
CREATE ROLE app_readwrite_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

DROP ROLE IF EXISTS app_readonly_role;
CREATE ROLE app_readonly_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

DROP ROLE IF EXISTS app_auditor_role;
CREATE ROLE app_auditor_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

-- ----------------------------------------------------------------------------
-- SECTION 2: TABLE DEFINITIONS - DEPARTMENTS
-- ----------------------------------------------------------------------------

DROP TABLE IF EXISTS employee_projects CASCADE;
DROP TABLE IF EXISTS salaries CASCADE;
DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS role_permissions CASCADE;
DROP TABLE IF EXISTS permissions CASCADE;
DROP TABLE IF EXISTS roles CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

CREATE TABLE departments (
    department_id           BIGINT NOT NULL,
    department_name         VARCHAR(150) NOT NULL,
    department_code         VARCHAR(20) NOT NULL,
    department_description  TEXT,
    is_active                BOOLEAN NOT NULL DEFAULT TRUE,
    created_at               TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at               TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_departments PRIMARY KEY (department_id),
    CONSTRAINT uq_departments_code UNIQUE (department_code)
);

-- ----------------------------------------------------------------------------
-- SECTION 3: TABLE DEFINITIONS - EMPLOYEES
-- ----------------------------------------------------------------------------

CREATE TABLE employees (
    employee_id             BIGINT NOT NULL,
    first_name               VARCHAR(100) NOT NULL,
    last_name                VARCHAR(100) NOT NULL,
    email_address             VARCHAR(255) NOT NULL,
    phone_number              VARCHAR(30),
    hire_date                 DATE NOT NULL,
    termination_date          DATE,
    department_id             BIGINT,
    manager_id                BIGINT,
    job_title                 VARCHAR(120),
    is_active                  BOOLEAN NOT NULL DEFAULT TRUE,
    created_at                 TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                 TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_employees PRIMARY KEY (employee_id),
    CONSTRAINT uq_employees_email UNIQUE (email_address)
);

-- ----------------------------------------------------------------------------
-- SECTION 4: TABLE DEFINITIONS - PROJECTS
-- ----------------------------------------------------------------------------

CREATE TABLE projects (
    project_id                BIGINT NOT NULL,
    project_name                VARCHAR(200) NOT NULL,
    project_description          TEXT,
    project_start_date            DATE NOT NULL,
    project_end_date               DATE,
    budget_amount                    NUMERIC(14,2) DEFAULT 0.00,
    department_id                     BIGINT,
    project_status                     VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    created_at                          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_projects PRIMARY KEY (project_id)
);

-- ----------------------------------------------------------------------------
-- SECTION 5: TABLE DEFINITIONS - EMPLOYEE_PROJECTS (JOIN TABLE)
-- ----------------------------------------------------------------------------

CREATE TABLE employee_projects (
    employee_project_id          BIGINT NOT NULL,
    employee_id                    BIGINT NOT NULL,
    project_id                       BIGINT NOT NULL,
    role_on_project                    VARCHAR(100),
    allocation_percentage                NUMERIC(5,2) DEFAULT 100.00,
    assigned_at                            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_employee_projects PRIMARY KEY (employee_project_id),
    CONSTRAINT uq_employee_project UNIQUE (employee_id, project_id)
);

-- ----------------------------------------------------------------------------
-- SECTION 6: TABLE DEFINITIONS - SALARIES
-- ----------------------------------------------------------------------------

CREATE TABLE salaries (
    salary_id                  BIGINT NOT NULL,
    employee_id                  BIGINT NOT NULL,
    base_salary_amount             NUMERIC(14,2) NOT NULL,
    bonus_amount                     NUMERIC(14,2) DEFAULT 0.00,
    currency_code                      VARCHAR(10) NOT NULL DEFAULT 'USD',
    effective_from_date                  DATE NOT NULL,
    effective_to_date                      DATE,
    created_at                               TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_salaries PRIMARY KEY (salary_id)
);

-- ----------------------------------------------------------------------------
-- SECTION 7: TABLE DEFINITIONS - AUDIT LOGS
-- ----------------------------------------------------------------------------

CREATE TABLE audit_logs (
    audit_log_id                BIGINT NOT NULL,
    table_name                    VARCHAR(100) NOT NULL,
    operation_type                  VARCHAR(20) NOT NULL,
    changed_by_user                   VARCHAR(150),
    change_description                  TEXT,
    changed_at                            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_audit_logs PRIMARY KEY (audit_log_id)
);

-- ----------------------------------------------------------------------------
-- SECTION 8: TABLE DEFINITIONS - ROLES / PERMISSIONS (APPLICATION LEVEL)
-- ----------------------------------------------------------------------------

CREATE TABLE roles (
    role_id                      BIGINT NOT NULL,
    role_name                      VARCHAR(100) NOT NULL,
    role_description                 TEXT,
    created_at                         TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_roles PRIMARY KEY (role_id),
    CONSTRAINT uq_roles_name UNIQUE (role_name)
);

CREATE TABLE permissions (
    permission_id                 BIGINT NOT NULL,
    permission_name                 VARCHAR(150) NOT NULL,
    permission_description            TEXT,
    created_at                          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_permissions PRIMARY KEY (permission_id),
    CONSTRAINT uq_permissions_name UNIQUE (permission_name)
);

CREATE TABLE role_permissions (
    role_permission_id              BIGINT NOT NULL,
    role_id                            BIGINT NOT NULL,
    permission_id                        BIGINT NOT NULL,
    granted_at                             TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_role_permissions PRIMARY KEY (role_permission_id),
    CONSTRAINT uq_role_permission UNIQUE (role_id, permission_id)
);

-- ----------------------------------------------------------------------------
-- SECTION 9: FOREIGN KEY CONSTRAINTS (ADDED VIA ALTER TABLE, AUTOCOMMIT)
-- ----------------------------------------------------------------------------

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES employees (employee_id);

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_employee_projects_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_employee_projects_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

ALTER TABLE salaries
    ADD CONSTRAINT fk_salaries_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE role_permissions
    ADD CONSTRAINT fk_role_permissions_role
    FOREIGN KEY (role_id) REFERENCES roles (role_id);

ALTER TABLE role_permissions
    ADD CONSTRAINT fk_role_permissions_permission
    FOREIGN KEY (permission_id) REFERENCES permissions (permission_id);

-- ----------------------------------------------------------------------------
-- SECTION 10: SCHEMA-LEVEL PRIVILEGE MANAGEMENT
-- ----------------------------------------------------------------------------

GRANT USAGE ON SCHEMA public TO app_admin_role;
GRANT USAGE ON SCHEMA public TO app_readwrite_role;
GRANT USAGE ON SCHEMA public TO app_readonly_role;
GRANT USAGE ON SCHEMA public TO app_auditor_role;

-- ----------------------------------------------------------------------------
-- SECTION 11: TABLE-LEVEL PRIVILEGE MANAGEMENT FOR ADMIN ROLE
-- ----------------------------------------------------------------------------

GRANT ALL PRIVILEGES ON TABLE departments TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE employees TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE employee_projects TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE salaries TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE roles TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE permissions TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE role_permissions TO app_admin_role;

-- ----------------------------------------------------------------------------
-- SECTION 12: TABLE-LEVEL PRIVILEGE MANAGEMENT FOR READWRITE ROLE
-- ----------------------------------------------------------------------------

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_projects TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE salaries TO app_readwrite_role;
GRANT SELECT, INSERT ON TABLE audit_logs TO app_readwrite_role;

-- ----------------------------------------------------------------------------
-- SECTION 13: TABLE-LEVEL PRIVILEGE MANAGEMENT FOR READONLY ROLE
-- ----------------------------------------------------------------------------

GRANT SELECT ON TABLE departments TO app_readonly_role;
GRANT SELECT ON TABLE employees TO app_readonly_role;
GRANT SELECT ON TABLE projects TO app_readonly_role;
GRANT SELECT ON TABLE employee_projects TO app_readonly_role;
GRANT SELECT ON TABLE salaries TO app_readonly_role;
GRANT SELECT ON TABLE roles TO app_readonly_role;
GRANT SELECT ON TABLE permissions TO app_readonly_role;
GRANT SELECT ON TABLE role_permissions TO app_readonly_role;

-- ----------------------------------------------------------------------------
-- SECTION 14: TABLE-LEVEL PRIVILEGE MANAGEMENT FOR AUDITOR ROLE
-- ----------------------------------------------------------------------------

GRANT SELECT ON TABLE audit_logs TO app_auditor_role;
GRANT SELECT ON TABLE employees TO app_auditor_role;
GRANT SELECT ON TABLE salaries TO app_auditor_role;
GRANT SELECT ON TABLE departments TO app_auditor_role;

-- ----------------------------------------------------------------------------
-- SECTION 15: REVOKE UNWANTED DEFAULT PRIVILEGES FROM PUBLIC ROLE
-- ----------------------------------------------------------------------------

REVOKE ALL PRIVILEGES ON TABLE departments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE employees FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE employee_projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE salaries FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE audit_logs FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE roles FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE permissions FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE role_permissions FROM PUBLIC;

-- ----------------------------------------------------------------------------
-- SECTION 16: SEED DATA FOR ROLES AND PERMISSIONS TABLES
-- ----------------------------------------------------------------------------

INSERT INTO roles (role_id, role_name, role_description) VALUES
    (1, 'ADMINISTRATOR', 'Full access to all system resources and configuration'),
    (2, 'HR_MANAGER', 'Manage employees, salaries and department structures'),
    (3, 'PROJECT_MANAGER', 'Manage projects and employee project assignments'),
    (4, 'VIEWER', 'Read only access to organizational data');

INSERT INTO permissions (permission_id, permission_name, permission_description) VALUES
    (1, 'CREATE_EMPLOYEE', 'Ability to create new employee records'),
    (2, 'UPDATE_SALARY', 'Ability to update employee salary information'),
    (3, 'DELETE_PROJECT', 'Ability to delete project records'),
    (4, 'VIEW_AUDIT_LOG', 'Ability to view audit log entries'),
    (5, 'ASSIGN_EMPLOYEE_TO_PROJECT', 'Ability to assign employees to projects');

INSERT INTO role_permissions (role_permission_id, role_id, permission_id) VALUES
    (1, 1, 1),
    (2, 1, 2),
    (3, 1, 3),
    (4, 1, 4),
    (5, 1, 5),
    (6, 2, 1),
    (7, 2, 2),
    (8, 3, 5),
    (9, 3, 3),
    (10, 4, 4);