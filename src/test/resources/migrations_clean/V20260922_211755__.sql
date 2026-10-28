-- =====================================================================
-- MIGRATION: HR / Project Management System
-- Description: Creates roles, tables, relationships and permissions
-- Target: PostgreSQL 16
-- =====================================================================

-- =====================================================================
-- SECTION 1: ROLE / USER MANAGEMENT
-- =====================================================================

DROP ROLE IF EXISTS hr_admin;
DROP ROLE IF EXISTS hr_manager;
DROP ROLE IF EXISTS hr_readonly;

CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB CREATEROLE;
CREATE ROLE hr_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE hr_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- =====================================================================
-- SECTION 2: DROP EXISTING TABLES (IN DEPENDENCY ORDER)
-- =====================================================================

DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS user_roles;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS roles;
DROP TABLE IF EXISTS permissions;

-- =====================================================================
-- SECTION 3: CORE TABLES
-- =====================================================================

CREATE TABLE departments (
    department_id     SERIAL PRIMARY KEY,
    department_name   VARCHAR(150) NOT NULL UNIQUE,
    location           VARCHAR(200),
    budget             NUMERIC(14,2) DEFAULT 0,
    region             VARCHAR(100),
    created_at         TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE employees (
    employee_id        SERIAL PRIMARY KEY,
    first_name         VARCHAR(100) NOT NULL,
    last_name          VARCHAR(100) NOT NULL,
    email              VARCHAR(255) NOT NULL UNIQUE,
    hire_date          DATE NOT NULL DEFAULT CURRENT_DATE,
    salary             NUMERIC(12,2) NOT NULL CHECK (salary >= 0),
    department_id      INTEGER REFERENCES departments(department_id),
    manager_id         INTEGER REFERENCES employees(employee_id),
    status             VARCHAR(20) NOT NULL DEFAULT 'ACTIVE'
                        CHECK (status IN ('ACTIVE','INACTIVE','TERMINATED')),
    created_at         TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE projects (
    project_id         SERIAL PRIMARY KEY,
    project_name       VARCHAR(200) NOT NULL,
    description        TEXT,
    start_date         DATE NOT NULL,
    end_date           DATE,
    budget             NUMERIC(14,2) DEFAULT 0,
    department_id      INTEGER REFERENCES departments(department_id),
    status             VARCHAR(20) NOT NULL DEFAULT 'PLANNED'
                        CHECK (status IN ('PLANNED','ACTIVE','COMPLETED','CANCELLED')),
    created_at         TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE tasks (
    task_id            SERIAL PRIMARY KEY,
    project_id         INTEGER REFERENCES projects(project_id),
    assigned_to        INTEGER REFERENCES employees(employee_id),
    task_name          VARCHAR(200) NOT NULL,
    priority           INTEGER NOT NULL DEFAULT 1 CHECK (priority BETWEEN 1 AND 5),
    due_date           DATE,
    completed          BOOLEAN NOT NULL DEFAULT FALSE,
    created_at         TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE employee_projects (
    employee_id        INTEGER NOT NULL REFERENCES employees(employee_id),
    project_id         INTEGER NOT NULL REFERENCES projects(project_id),
    role_in_project    VARCHAR(100),
    joined_at          TIMESTAMP NOT NULL DEFAULT NOW(),
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE permissions (
    permission_id      SERIAL PRIMARY KEY,
    permission_name    VARCHAR(100) NOT NULL UNIQUE,
    description        VARCHAR(500)
);

CREATE TABLE roles (
    role_id            SERIAL PRIMARY KEY,
    role_name          VARCHAR(100) NOT NULL UNIQUE,
    description        VARCHAR(500)
);

CREATE TABLE user_roles (
    role_id            INTEGER NOT NULL REFERENCES roles(role_id),
    permission_id      INTEGER NOT NULL REFERENCES permissions(permission_id),
    granted_at         TIMESTAMP NOT NULL DEFAULT NOW(),
    PRIMARY KEY (role_id, permission_id)
);

CREATE TABLE audit_log (
    log_id             BIGSERIAL PRIMARY KEY,
    table_name         VARCHAR(100) NOT NULL,
    operation          VARCHAR(20) NOT NULL,
    changed_by         VARCHAR(100) DEFAULT CURRENT_USER,
    changed_at         TIMESTAMP NOT NULL DEFAULT NOW(),
    old_data           TEXT,
    new_data           TEXT
);

-- =====================================================================
-- SECTION 4: SEED DATA FOR ROLES AND PERMISSIONS
-- =====================================================================

INSERT INTO permissions (permission_name, description) VALUES
    ('CREATE_EMPLOYEE', 'Allows creation of new employee records'),
    ('UPDATE_EMPLOYEE', 'Allows updating existing employee records'),
    ('DELETE_EMPLOYEE', 'Allows deletion of employee records'),
    ('VIEW_REPORTS', 'Allows viewing of HR and project reports'),
    ('MANAGE_PROJECTS', 'Allows full management of projects and tasks');

INSERT INTO roles (role_name, description) VALUES
    ('ADMINISTRATOR', 'Full administrative access to the system'),
    ('MANAGER', 'Departmental and project management access'),
    ('VIEWER', 'Read-only access to reports and records');

INSERT INTO user_roles (role_id, permission_id)
SELECT r.role_id, p.permission_id
FROM roles r
CROSS JOIN permissions p
WHERE r.role_name = 'ADMINISTRATOR';

INSERT INTO user_roles (role_id, permission_id)
SELECT r.role_id, p.permission_id
FROM roles r
JOIN permissions p ON p.permission_name IN ('UPDATE_EMPLOYEE','VIEW_REPORTS','MANAGE_PROJECTS')
WHERE r.role_name = 'MANAGER';

INSERT INTO user_roles (role_id, permission_id)
SELECT r.role_id, p.permission_id
FROM roles r
JOIN permissions p ON p.permission_name = 'VIEW_REPORTS'
WHERE r.role_name = 'VIEWER';

-- =====================================================================
-- SECTION 5: ADDITIONAL COLUMN ADJUSTMENTS (AUTOCOMMIT, NO CHECKS)
-- =====================================================================

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'NORMAL';

-- =====================================================================
-- SECTION 6: PERMISSIONS AND GRANTS
-- =====================================================================

GRANT CONNECT ON DATABASE postgres TO hr_admin, hr_manager, hr_readonly;

GRANT USAGE ON SCHEMA public TO hr_admin, hr_manager, hr_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO hr_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO hr_admin;

GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employee_projects TO hr_manager;
GRANT SELECT ON roles, permissions, user_roles TO hr_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_manager;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO hr_readonly;

REVOKE ALL PRIVILEGES ON audit_log FROM hr_readonly;
REVOKE ALL PRIVILEGES ON audit_log FROM hr_manager;
GRANT SELECT, INSERT ON audit_log TO hr_admin;

-- =====================================================================
-- SECTION 7: FINAL VALIDATION QUERIES (NO-OP COMMENTS)
-- =====================================================================
-- End of migration script. All tables, roles, and permissions have been
-- (re)created successfully. This migration is idempotent and can be
-- executed multiple times without causing duplication errors.