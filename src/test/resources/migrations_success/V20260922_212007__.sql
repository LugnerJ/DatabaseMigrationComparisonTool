-- ============================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates a corporate management schema including departments,
-- employees, roles, permissions, projects, tasks and audit log.
-- Also creates application users and configures their privileges.
-- ============================================================

-- ------------------------------------------------------------
-- 1. Clean up existing tables (in dependency-safe order)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS role_permissions;
DROP TABLE IF EXISTS permissions;
DROP TABLE IF EXISTS roles;
DROP TABLE IF EXISTS departments;

-- ------------------------------------------------------------
-- 2. Core organizational tables
-- ------------------------------------------------------------
CREATE TABLE departments (
    department_id       SERIAL PRIMARY KEY,
    department_name     VARCHAR(150) NOT NULL,
    department_code     VARCHAR(20) NOT NULL,
    location_city        VARCHAR(100),
    location_country     VARCHAR(100),
    created_at           TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at           TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE roles (
    role_id              SERIAL PRIMARY KEY,
    role_name            VARCHAR(100) NOT NULL,
    role_description     VARCHAR(500),
    is_system_role       BOOLEAN NOT NULL DEFAULT FALSE,
    created_at           TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE permissions (
    permission_id        SERIAL PRIMARY KEY,
    permission_key        VARCHAR(150) NOT NULL,
    permission_description VARCHAR(500),
    created_at            TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE role_permissions (
    role_permission_id    SERIAL PRIMARY KEY,
    role_id                INTEGER NOT NULL,
    permission_id          INTEGER NOT NULL,
    granted_at             TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE employees (
    employee_id           SERIAL PRIMARY KEY,
    first_name            VARCHAR(100) NOT NULL,
    last_name             VARCHAR(100) NOT NULL,
    email_address         VARCHAR(200) NOT NULL,
    hire_date             DATE NOT NULL DEFAULT CURRENT_DATE,
    salary_amount         NUMERIC(12,2) NOT NULL DEFAULT 0,
    department_id         INTEGER,
    role_id                INTEGER,
    manager_employee_id    INTEGER,
    is_active              BOOLEAN NOT NULL DEFAULT TRUE,
    created_at             TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at             TIMESTAMP NOT NULL DEFAULT NOW()
);

-- ------------------------------------------------------------
-- 3. Project management tables
-- ------------------------------------------------------------
CREATE TABLE projects (
    project_id             SERIAL PRIMARY KEY,
    project_name           VARCHAR(200) NOT NULL,
    project_description    VARCHAR(1000),
    start_date             DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date               DATE,
    budget_amount          NUMERIC(14,2) NOT NULL DEFAULT 0,
    department_id          INTEGER,
    created_at              TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at              TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE project_members (
    project_member_id      SERIAL PRIMARY KEY,
    project_id              INTEGER NOT NULL,
    employee_id             INTEGER NOT NULL,
    member_role             VARCHAR(100) NOT NULL DEFAULT 'contributor',
    joined_at               TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE tasks (
    task_id                 SERIAL PRIMARY KEY,
    project_id               INTEGER NOT NULL,
    task_title               VARCHAR(250) NOT NULL,
    task_description         VARCHAR(2000),
    task_status               VARCHAR(50) NOT NULL DEFAULT 'open',
    priority_level            INTEGER NOT NULL DEFAULT 3,
    due_date                  DATE,
    created_at                TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at                TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE task_assignments (
    task_assignment_id        SERIAL PRIMARY KEY,
    task_id                    INTEGER NOT NULL,
    employee_id                INTEGER NOT NULL,
    assigned_at                 TIMESTAMP NOT NULL DEFAULT NOW(),
    completion_percentage       INTEGER NOT NULL DEFAULT 0
);

-- ------------------------------------------------------------
-- 4. Audit table
-- ------------------------------------------------------------
CREATE TABLE audit_log (
    audit_log_id                SERIAL PRIMARY KEY,
    table_name_reference          VARCHAR(150) NOT NULL,
    record_reference_id            INTEGER,
    action_performed                VARCHAR(50) NOT NULL,
    performed_by_employee_id         INTEGER,
    action_details                    VARCHAR(2000),
    performed_at                       TIMESTAMP NOT NULL DEFAULT NOW()
);

-- ------------------------------------------------------------
-- 5. Foreign key constraints (added after table creation)
-- ------------------------------------------------------------
ALTER TABLE role_permissions
    ADD CONSTRAINT fk_role_permissions_role
    FOREIGN KEY (role_id) REFERENCES roles(role_id);

ALTER TABLE role_permissions
    ADD CONSTRAINT fk_role_permissions_permission
    FOREIGN KEY (permission_id) REFERENCES permissions(permission_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments(department_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_role
    FOREIGN KEY (role_id) REFERENCES roles(role_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_employee_id) REFERENCES employees(employee_id);

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES departments(department_id);

ALTER TABLE project_members
    ADD CONSTRAINT fk_project_members_project
    FOREIGN KEY (project_id) REFERENCES projects(project_id);

ALTER TABLE project_members
    ADD CONSTRAINT fk_project_members_employee
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id);

ALTER TABLE tasks
    ADD CONSTRAINT fk_tasks_project
    FOREIGN KEY (project_id) REFERENCES projects(project_id);

ALTER TABLE task_assignments
    ADD CONSTRAINT fk_task_assignments_task
    FOREIGN KEY (task_id) REFERENCES tasks(task_id);

ALTER TABLE task_assignments
    ADD CONSTRAINT fk_task_assignments_employee
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id);

ALTER TABLE audit_log
    ADD CONSTRAINT fk_audit_log_employee
    FOREIGN KEY (performed_by_employee_id) REFERENCES employees(employee_id);

-- ------------------------------------------------------------
-- 6. Application roles / users
-- ------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin_user;
CREATE ROLE hr_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS project_manager_user;
CREATE ROLE project_manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS reporting_readonly_user;
CREATE ROLE reporting_readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS audit_service_user;
CREATE ROLE audit_service_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- 7. Grant privileges to hr_admin_user (full access to HR tables)
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON roles TO hr_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON permissions TO hr_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON role_permissions TO hr_admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_admin_user;

-- ------------------------------------------------------------
-- 8. Grant privileges to project_manager_user (project related tables)
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_assignments TO project_manager_user;
GRANT SELECT ON employees TO project_manager_user;
GRANT SELECT ON departments TO project_manager_user;

-- ------------------------------------------------------------
-- 9. Grant privileges to reporting_readonly_user (read only access)
-- ------------------------------------------------------------
GRANT SELECT ON departments TO reporting_readonly_user;
GRANT SELECT ON employees TO reporting_readonly_user;
GRANT SELECT ON roles TO reporting_readonly_user;
GRANT SELECT ON permissions TO reporting_readonly_user;
GRANT SELECT ON role_permissions TO reporting_readonly_user;
GRANT SELECT ON projects TO reporting_readonly_user;
GRANT SELECT ON project_members TO reporting_readonly_user;
GRANT SELECT ON tasks TO reporting_readonly_user;
GRANT SELECT ON task_assignments TO reporting_readonly_user;
GRANT SELECT ON audit_log TO reporting_readonly_user;

-- ------------------------------------------------------------
-- 10. Grant privileges to audit_service_user (audit table access)
-- ------------------------------------------------------------
GRANT SELECT, INSERT ON audit_log TO audit_service_user;
GRANT SELECT ON employees TO audit_service_user;
GRANT SELECT ON projects TO audit_service_user;
GRANT SELECT ON tasks TO audit_service_user;

-- ------------------------------------------------------------
-- 11. Revoke public default privileges to enforce least privilege
-- ------------------------------------------------------------
REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON roles FROM PUBLIC;
REVOKE ALL ON permissions FROM PUBLIC;
REVOKE ALL ON role_permissions FROM PUBLIC;
REVOKE ALL ON projects FROM PUBLIC;
REVOKE ALL ON project_members FROM PUBLIC;
REVOKE ALL ON tasks FROM PUBLIC;
REVOKE ALL ON task_assignments FROM PUBLIC;
REVOKE ALL ON audit_log FROM PUBLIC;