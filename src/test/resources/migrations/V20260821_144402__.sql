-- ============================================================
-- COMPLEX MULTI-TABLE MIGRATION WITH USERS AND PERMISSIONS
-- Target: PostgreSQL 16
-- ============================================================

-- ------------------------------------------------------------
-- STEP 1: CREATE A NEW DEDICATED DATABASE FOR ANALYTICS
-- ------------------------------------------------------------
DROP DATABASE IF EXISTS corporate_analytics_db;
CREATE DATABASE corporate_analytics_db;

-- ------------------------------------------------------------
-- STEP 2: DROP AND RECREATE APPLICATION ROLES / USERS
-- ------------------------------------------------------------
DROP ROLE IF EXISTS app_super_admin;
CREATE ROLE app_super_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_hr_manager;
CREATE ROLE app_hr_manager LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_project_lead;
CREATE ROLE app_project_lead LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readonly_analyst;
CREATE ROLE app_readonly_analyst LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_audit_service;
CREATE ROLE app_audit_service LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- STEP 3: DROP EXISTING TABLES (IN REVERSE DEPENDENCY ORDER)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS role_permissions;
DROP TABLE IF EXISTS permissions;
DROP TABLE IF EXISTS user_roles;
DROP TABLE IF EXISTS roles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS job_titles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS user_accounts;

-- ------------------------------------------------------------
-- STEP 4: CREATE CORE ORGANIZATIONAL TABLES
-- ------------------------------------------------------------
CREATE TABLE departments (
    department_id       SERIAL PRIMARY KEY,
    department_name      VARCHAR(120) NOT NULL,
    department_code      VARCHAR(20)  NOT NULL UNIQUE,
    location_city         VARCHAR(100),
    location_country      VARCHAR(100),
    established_date      DATE,
    is_active_flag         BOOLEAN DEFAULT TRUE,
    created_at            TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at            TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE job_titles (
    job_title_id          SERIAL PRIMARY KEY,
    title_name            VARCHAR(150) NOT NULL UNIQUE,
    pay_grade             INTEGER NOT NULL,
    minimum_salary         NUMERIC(12,2) NOT NULL,
    maximum_salary         NUMERIC(12,2) NOT NULL,
    description_text        TEXT
);

CREATE TABLE employees (
    employee_id           SERIAL PRIMARY KEY,
    first_name            VARCHAR(80)  NOT NULL,
    last_name             VARCHAR(80)  NOT NULL,
    email_address           VARCHAR(255) NOT NULL UNIQUE,
    phone_number           VARCHAR(30),
    hire_date              DATE NOT NULL,
    department_id         INTEGER,
    job_title_id           INTEGER,
    manager_id             INTEGER,
    salary_amount           NUMERIC(12,2) NOT NULL,
    employment_status        VARCHAR(30) DEFAULT 'ACTIVE',
    created_at             TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at             TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 5: CREATE PROJECT MANAGEMENT TABLES
-- ------------------------------------------------------------
CREATE TABLE projects (
    project_id            SERIAL PRIMARY KEY,
    project_name           VARCHAR(200) NOT NULL,
    project_code           VARCHAR(30) NOT NULL UNIQUE,
    department_id         INTEGER,
    start_date             DATE NOT NULL,
    end_date               DATE,
    budget_amount           NUMERIC(15,2) DEFAULT 0,
    project_status          VARCHAR(30) DEFAULT 'PLANNED',
    created_at             TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id          SERIAL PRIMARY KEY,
    project_id             INTEGER NOT NULL,
    employee_id            INTEGER NOT NULL,
    role_in_project          VARCHAR(100),
    allocation_percentage      NUMERIC(5,2) DEFAULT 100.00,
    assigned_on_date         DATE DEFAULT CURRENT_DATE,
    UNIQUE (project_id, employee_id)
);

CREATE TABLE tasks (
    task_id              SERIAL PRIMARY KEY,
    project_id           INTEGER NOT NULL,
    task_title            VARCHAR(255) NOT NULL,
    task_description         TEXT,
    assigned_to_employee_id     INTEGER,
    priority_level          VARCHAR(20) DEFAULT 'MEDIUM',
    task_status            VARCHAR(30) DEFAULT 'OPEN',
    due_date              DATE,
    created_at            TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id            SERIAL PRIMARY KEY,
    task_id              INTEGER NOT NULL,
    employee_id            INTEGER NOT NULL,
    comment_text            TEXT NOT NULL,
    commented_at            TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 6: CREATE SECURITY / RBAC TABLES
-- ------------------------------------------------------------
CREATE TABLE user_accounts (
    user_account_id         SERIAL PRIMARY KEY,
    username              VARCHAR(100) NOT NULL UNIQUE,
    employee_id            INTEGER,
    password_hash           VARCHAR(255) NOT NULL,
    is_locked_flag           BOOLEAN DEFAULT FALSE,
    last_login_at           TIMESTAMP WITHOUT TIME ZONE,
    created_at             TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE roles (
    role_id              SERIAL PRIMARY KEY,
    role_name             VARCHAR(100) NOT NULL UNIQUE,
    role_description         TEXT
);

CREATE TABLE permissions (
    permission_id           SERIAL PRIMARY KEY,
    permission_name          VARCHAR(120) NOT NULL UNIQUE,
    permission_description      TEXT
);

CREATE TABLE role_permissions (
    role_permission_id        SERIAL PRIMARY KEY,
    role_id               INTEGER NOT NULL,
    permission_id           INTEGER NOT NULL,
    UNIQUE (role_id, permission_id)
);

CREATE TABLE user_roles (
    user_role_id           SERIAL PRIMARY KEY,
    user_account_id          INTEGER NOT NULL,
    role_id               INTEGER NOT NULL,
    granted_at             TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (user_account_id, role_id)
);

-- ------------------------------------------------------------
-- STEP 7: CREATE AUDIT LOG TABLE
-- ------------------------------------------------------------
CREATE TABLE audit_log (
    audit_id              BIGSERIAL PRIMARY KEY,
    table_name             VARCHAR(100) NOT NULL,
    operation_type           VARCHAR(20) NOT NULL,
    changed_by_user          VARCHAR(100),
    old_data_text           TEXT,
    new_data_text           TEXT,
    changed_at             TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 8: ADD FOREIGN KEY CONSTRAINTS (AUTOCOMMIT ALTER TABLE)
-- ------------------------------------------------------------
ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_job_title FOREIGN KEY (job_title_id) REFERENCES job_titles (job_title_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees (employee_id);

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE project_assignments
    ADD CONSTRAINT fk_assignments_project FOREIGN KEY (project_id) REFERENCES projects (project_id);

ALTER TABLE project_assignments
    ADD CONSTRAINT fk_assignments_employee FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE tasks
    ADD CONSTRAINT fk_tasks_project FOREIGN KEY (project_id) REFERENCES projects (project_id);

ALTER TABLE tasks
    ADD CONSTRAINT fk_tasks_assigned_employee FOREIGN KEY (assigned_to_employee_id) REFERENCES employees (employee_id);

ALTER TABLE task_comments
    ADD CONSTRAINT fk_comments_task FOREIGN KEY (task_id) REFERENCES tasks (task_id);

ALTER TABLE task_comments
    ADD CONSTRAINT fk_comments_employee FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE user_accounts
    ADD CONSTRAINT fk_user_accounts_employee FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE role_permissions
    ADD CONSTRAINT fk_role_permissions_role FOREIGN KEY (role_id) REFERENCES roles (role_id);

ALTER TABLE role_permissions
    ADD CONSTRAINT fk_role_permissions_permission FOREIGN KEY (permission_id) REFERENCES permissions (permission_id);

ALTER TABLE user_roles
    ADD CONSTRAINT fk_user_roles_user FOREIGN KEY (user_account_id) REFERENCES user_accounts (user_account_id);

ALTER TABLE user_roles
    ADD CONSTRAINT fk_user_roles_role FOREIGN KEY (role_id) REFERENCES roles (role_id);

-- ------------------------------------------------------------
-- STEP 9: CREATE SUPPORTING INDEXES
-- ------------------------------------------------------------
DROP INDEX IF EXISTS idx_employees_department;
CREATE INDEX idx_employees_department ON employees (department_id);

DROP INDEX IF EXISTS idx_employees_manager;
CREATE INDEX idx_employees_manager ON employees (manager_id);

DROP INDEX IF EXISTS idx_tasks_project;
CREATE INDEX idx_tasks_project ON tasks (project_id);

DROP INDEX IF EXISTS idx_tasks_status;
CREATE INDEX idx_tasks_status ON tasks (task_status);

DROP INDEX IF EXISTS idx_audit_log_table_name;
CREATE INDEX idx_audit_log_table_name ON audit_log (table_name);

-- ------------------------------------------------------------
-- STEP 10: SEED BASE ROLES AND PERMISSIONS
-- ------------------------------------------------------------
INSERT INTO roles (role_name, role_description)
VALUES
    ('SUPER_ADMIN', 'Full unrestricted access to all resources'),
    ('HR_MANAGER', 'Manages employees and department data'),
    ('PROJECT_LEAD', 'Manages projects and tasks'),
    ('READONLY_ANALYST', 'Read only access for reporting purposes'),
    ('AUDIT_SERVICE', 'Automated auditing service account');

INSERT INTO permissions (permission_name, permission_description)
VALUES
    ('CREATE_EMPLOYEE', 'Permission to create new employee records'),
    ('UPDATE_EMPLOYEE', 'Permission to update employee records'),
    ('DELETE_EMPLOYEE', 'Permission to delete employee records'),
    ('MANAGE_PROJECTS', 'Permission to create and manage projects'),
    ('VIEW_REPORTS', 'Permission to view analytical reports'),
    ('WRITE_AUDIT_LOG', 'Permission to write audit log entries');

-- ------------------------------------------------------------
-- STEP 11: GRANT SCHEMA AND TABLE LEVEL PERMISSIONS
-- ------------------------------------------------------------
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_super_admin;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_super_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments, employees, job_titles TO app_hr_manager;
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO app_hr_manager;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO app_hr_manager;

GRANT SELECT, INSERT, UPDATE, DELETE ON projects, project_assignments, tasks, task_comments TO app_project_lead;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO app_project_lead;
GRANT USAGE, SELECT ON SEQUENCE tasks_task_id_seq TO app_project_lead;

GRANT SELECT ON departments, employees, job_titles, projects, project_assignments, tasks, task_comments TO app_readonly_analyst;

GRANT SELECT, INSERT ON audit_log TO app_audit_service;
GRANT USAGE, SELECT ON SEQUENCE audit_log_audit_id_seq TO app_audit_service;

REVOKE ALL PRIVILEGES ON user_accounts, roles, permissions, role_permissions, user_roles FROM app_readonly_analyst;
REVOKE ALL PRIVILEGES ON user_accounts, roles, permissions, role_permissions, user_roles FROM app_project_lead;
REVOKE ALL PRIVILEGES ON user_accounts, roles, permissions, role_permissions, user_roles FROM app_hr_manager;

GRANT SELECT, INSERT, UPDATE, DELETE ON user_accounts, roles, permissions, role_permissions, user_roles TO app_super_admin;