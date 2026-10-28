-- ============================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates a Human Resources / Project Management schema
-- Includes tables, users, roles and permission grants
-- ============================================================

-- ------------------------------------------------------------
-- SECTION 1: DROP EXISTING TABLES (in dependency-safe order)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS employee_roles;
DROP TABLE IF EXISTS role_permissions;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS permissions;
DROP TABLE IF EXISTS roles;
DROP TABLE IF EXISTS departments;

-- ------------------------------------------------------------
-- SECTION 2: DROP EXISTING ROLES / USERS
-- ------------------------------------------------------------
DROP ROLE IF EXISTS app_admin_user;
DROP ROLE IF EXISTS app_writer_user;
DROP ROLE IF EXISTS app_readonly_user;
DROP ROLE IF EXISTS app_auditor_user;

-- ------------------------------------------------------------
-- SECTION 3: CREATE CORE TABLES
-- ------------------------------------------------------------

CREATE TABLE departments (
    department_id           BIGSERIAL PRIMARY KEY,
    department_name         VARCHAR(150) NOT NULL,
    department_code         VARCHAR(20) NOT NULL UNIQUE,
    department_description  TEXT,
    is_active_department    BOOLEAN NOT NULL DEFAULT TRUE,
    created_at_timestamp     TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at_timestamp     TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE roles (
    role_id                 BIGSERIAL PRIMARY KEY,
    role_name               VARCHAR(100) NOT NULL UNIQUE,
    role_description        TEXT,
    created_at_timestamp     TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE permissions (
    permission_id           BIGSERIAL PRIMARY KEY,
    permission_name         VARCHAR(150) NOT NULL UNIQUE,
    permission_description  TEXT,
    created_at_timestamp     TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id             BIGSERIAL PRIMARY KEY,
    first_name              VARCHAR(100) NOT NULL,
    last_name               VARCHAR(100) NOT NULL,
    email_address            VARCHAR(255) NOT NULL UNIQUE,
    hire_date_value           DATE NOT NULL,
    salary_amount             NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    department_id            BIGINT,
    manager_employee_id      BIGINT,
    is_currently_employed     BOOLEAN NOT NULL DEFAULT TRUE,
    created_at_timestamp      TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at_timestamp      TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id               BIGSERIAL PRIMARY KEY,
    project_name              VARCHAR(200) NOT NULL,
    project_code               VARCHAR(30) NOT NULL UNIQUE,
    department_id             BIGINT,
    project_start_date         DATE NOT NULL,
    project_end_date           DATE,
    project_budget_amount       NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    project_status_label        VARCHAR(50) NOT NULL DEFAULT 'PLANNED',
    created_at_timestamp        TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_project_id        BIGSERIAL PRIMARY KEY,
    employee_id                 BIGINT NOT NULL,
    project_id                  BIGINT NOT NULL,
    role_on_project_label        VARCHAR(100),
    allocation_percentage_value   NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    assigned_at_timestamp        TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_employee_project UNIQUE (employee_id, project_id)
);

CREATE TABLE role_permissions (
    role_permission_id          BIGSERIAL PRIMARY KEY,
    role_id                      BIGINT NOT NULL,
    permission_id                BIGINT NOT NULL,
    granted_at_timestamp         TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_role_permission UNIQUE (role_id, permission_id)
);

CREATE TABLE employee_roles (
    employee_role_id             BIGSERIAL PRIMARY KEY,
    employee_id                   BIGINT NOT NULL,
    role_id                       BIGINT NOT NULL,
    assigned_at_timestamp          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_employee_role UNIQUE (employee_id, role_id)
);

CREATE TABLE audit_log (
    audit_log_id                  BIGSERIAL PRIMARY KEY,
    performed_by_employee_id        BIGINT,
    action_performed_label           VARCHAR(255) NOT NULL,
    action_details_text               TEXT,
    performed_at_timestamp            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- SECTION 4: ADD FOREIGN KEY CONSTRAINTS (AUTOCOMMIT ALTERS)
-- ------------------------------------------------------------

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_employee_id) REFERENCES employees (employee_id);

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_employee_projects_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_employee_projects_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

ALTER TABLE role_permissions
    ADD CONSTRAINT fk_role_permissions_role
    FOREIGN KEY (role_id) REFERENCES roles (role_id);

ALTER TABLE role_permissions
    ADD CONSTRAINT fk_role_permissions_permission
    FOREIGN KEY (permission_id) REFERENCES permissions (permission_id);

ALTER TABLE employee_roles
    ADD CONSTRAINT fk_employee_roles_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE employee_roles
    ADD CONSTRAINT fk_employee_roles_role
    FOREIGN KEY (role_id) REFERENCES roles (role_id);

ALTER TABLE audit_log
    ADD CONSTRAINT fk_audit_log_employee
    FOREIGN KEY (performed_by_employee_id) REFERENCES employees (employee_id);

-- ------------------------------------------------------------
-- SECTION 5: SEED BASE DATA
-- ------------------------------------------------------------

INSERT INTO departments (department_name, department_code, department_description)
VALUES
    ('Human Resources', 'HR', 'Handles employee relations and hiring'),
    ('Engineering', 'ENG', 'Software and systems development'),
    ('Finance', 'FIN', 'Budgeting and financial planning'),
    ('Marketing', 'MKT', 'Brand and product marketing');

INSERT INTO roles (role_name, role_description)
VALUES
    ('ADMINISTRATOR', 'Full administrative access to all systems'),
    ('PROJECT_MANAGER', 'Manages projects and resource allocation'),
    ('STANDARD_EMPLOYEE', 'Basic employee access level'),
    ('AUDITOR', 'Read-only access for compliance auditing');

INSERT INTO permissions (permission_name, permission_description)
VALUES
    ('CREATE_EMPLOYEE', 'Permission to create new employee records'),
    ('UPDATE_EMPLOYEE', 'Permission to update employee records'),
    ('DELETE_EMPLOYEE', 'Permission to delete employee records'),
    ('VIEW_REPORTS', 'Permission to view financial and HR reports'),
    ('MANAGE_PROJECTS', 'Permission to create and modify projects');

-- ------------------------------------------------------------
-- SECTION 6: CREATE APPLICATION ROLES / USERS
-- ------------------------------------------------------------

CREATE ROLE app_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;
CREATE ROLE app_writer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_auditor_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- SECTION 7: GRANT PERMISSIONS ON TABLES
-- ------------------------------------------------------------

GRANT ALL PRIVILEGES ON TABLE departments TO app_admin_user;
GRANT ALL PRIVILEGES ON TABLE roles TO app_admin_user;
GRANT ALL PRIVILEGES ON TABLE permissions TO app_admin_user;
GRANT ALL PRIVILEGES ON TABLE employees TO app_admin_user;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin_user;
GRANT ALL PRIVILEGES ON TABLE employee_projects TO app_admin_user;
GRANT ALL PRIVILEGES ON TABLE role_permissions TO app_admin_user;
GRANT ALL PRIVILEGES ON TABLE employee_roles TO app_admin_user;
GRANT ALL PRIVILEGES ON TABLE audit_log TO app_admin_user;

GRANT SELECT, INSERT, UPDATE ON TABLE departments TO app_writer_user;
GRANT SELECT, INSERT, UPDATE ON TABLE employees TO app_writer_user;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO app_writer_user;
GRANT SELECT, INSERT, UPDATE ON TABLE employee_projects TO app_writer_user;
GRANT SELECT, INSERT, UPDATE ON TABLE employee_roles TO app_writer_user;
GRANT SELECT ON TABLE roles TO app_writer_user;
GRANT SELECT ON TABLE permissions TO app_writer_user;
GRANT INSERT ON TABLE audit_log TO app_writer_user;

GRANT SELECT ON TABLE departments TO app_readonly_user;
GRANT SELECT ON TABLE roles TO app_readonly_user;
GRANT SELECT ON TABLE permissions TO app_readonly_user;
GRANT SELECT ON TABLE employees TO app_readonly_user;
GRANT SELECT ON TABLE projects TO app_readonly_user;
GRANT SELECT ON TABLE employee_projects TO app_readonly_user;
GRANT SELECT ON TABLE role_permissions TO app_readonly_user;
GRANT SELECT ON TABLE employee_roles TO app_readonly_user;

GRANT SELECT ON TABLE audit_log TO app_auditor_user;
GRANT SELECT ON TABLE employees TO app_auditor_user;
GRANT SELECT ON TABLE employee_roles TO app_auditor_user;
GRANT SELECT ON TABLE role_permissions TO app_auditor_user;

-- ------------------------------------------------------------
-- SECTION 8: REVOKE UNSAFE DEFAULT PUBLIC ACCESS
-- ------------------------------------------------------------

REVOKE ALL PRIVILEGES ON TABLE departments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE roles FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE permissions FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE employees FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE employee_projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE role_permissions FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE employee_roles FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE audit_log FROM PUBLIC;