-- ============================================================================
-- COMPLEX MIGRATION SCRIPT: HR & PROJECT MANAGEMENT SYSTEM
-- PostgreSQL 16 compatible
-- ============================================================================

-- ----------------------------------------------------------------------------
-- SECTION 1: CLEAN UP EXISTING OBJECTS (IDEMPOTENT DROPS)
-- ----------------------------------------------------------------------------

DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP ROLE IF EXISTS hr_admin_user;
DROP ROLE IF EXISTS hr_readwrite_user;
DROP ROLE IF EXISTS hr_readonly_user;
DROP ROLE IF EXISTS hr_admin_role;
DROP ROLE IF EXISTS hr_readwrite_role;
DROP ROLE IF EXISTS hr_readonly_role;

-- ----------------------------------------------------------------------------
-- SECTION 2: CREATE GROUP ROLES
-- ----------------------------------------------------------------------------

CREATE ROLE hr_admin_role WITH NOLOGIN;
CREATE ROLE hr_readwrite_role WITH NOLOGIN;
CREATE ROLE hr_readonly_role WITH NOLOGIN;

-- ----------------------------------------------------------------------------
-- SECTION 3: CREATE LOGIN USERS AND ASSIGN TO GROUP ROLES
-- ----------------------------------------------------------------------------

CREATE ROLE hr_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' VALID UNTIL 'infinity';
CREATE ROLE hr_readwrite_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' VALID UNTIL 'infinity';
CREATE ROLE hr_readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' VALID UNTIL 'infinity';

GRANT hr_admin_role TO hr_admin_user;
GRANT hr_readwrite_role TO hr_readwrite_user;
GRANT hr_readonly_role TO hr_readonly_user;

-- ----------------------------------------------------------------------------
-- SECTION 4: CREATE TABLE - departments
-- ----------------------------------------------------------------------------

CREATE TABLE departments (
    department_id       BIGSERIAL PRIMARY KEY,
    department_name     VARCHAR(150) NOT NULL,
    location             VARCHAR(200),
    budget                NUMERIC(14,2) DEFAULT 0.00,
    is_active            BOOLEAN NOT NULL DEFAULT TRUE,
    created_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_department_name UNIQUE (department_name)
);

-- ----------------------------------------------------------------------------
-- SECTION 5: CREATE TABLE - employees
-- ----------------------------------------------------------------------------

CREATE TABLE employees (
    employee_id          BIGSERIAL PRIMARY KEY,
    first_name           VARCHAR(100) NOT NULL,
    last_name            VARCHAR(100) NOT NULL,
    email                VARCHAR(255) NOT NULL,
    phone_number          VARCHAR(30),
    hire_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    salary                NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    department_id        BIGINT,
    manager_id           BIGINT,
    is_active            BOOLEAN NOT NULL DEFAULT TRUE,
    created_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_employee_email UNIQUE (email),
    CONSTRAINT chk_employee_salary_positive CHECK (salary >= 0)
);

-- ----------------------------------------------------------------------------
-- SECTION 6: CREATE TABLE - projects
-- ----------------------------------------------------------------------------

CREATE TABLE projects (
    project_id           BIGSERIAL PRIMARY KEY,
    project_name          VARCHAR(200) NOT NULL,
    description           TEXT,
    start_date           DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date              DATE,
    budget                NUMERIC(14,2) DEFAULT 0.00,
    department_id        BIGINT,
    status                VARCHAR(50) NOT NULL DEFAULT 'PLANNED',
    created_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_project_status CHECK (status IN ('PLANNED', 'ACTIVE', 'ON_HOLD', 'COMPLETED', 'CANCELLED'))
);

-- ----------------------------------------------------------------------------
-- SECTION 7: CREATE TABLE - tasks
-- ----------------------------------------------------------------------------

CREATE TABLE tasks (
    task_id               BIGSERIAL PRIMARY KEY,
    project_id            BIGINT NOT NULL,
    task_name             VARCHAR(200) NOT NULL,
    description           TEXT,
    assigned_to           BIGINT,
    status                VARCHAR(50) NOT NULL DEFAULT 'OPEN',
    priority              VARCHAR(20) NOT NULL DEFAULT 'MEDIUM',
    due_date              DATE,
    created_at            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_task_status CHECK (status IN ('OPEN', 'IN_PROGRESS', 'BLOCKED', 'DONE', 'CANCELLED')),
    CONSTRAINT chk_task_priority CHECK (priority IN ('LOW', 'MEDIUM', 'HIGH', 'CRITICAL'))
);

-- ----------------------------------------------------------------------------
-- SECTION 8: CREATE TABLE - employee_projects (junction table)
-- ----------------------------------------------------------------------------

CREATE TABLE employee_projects (
    employee_id            BIGINT NOT NULL,
    project_id             BIGINT NOT NULL,
    role_on_project        VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    allocation_percentage  NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    joined_at              TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    left_at                TIMESTAMP WITHOUT TIME ZONE,
    CONSTRAINT pk_employee_projects PRIMARY KEY (employee_id, project_id),
    CONSTRAINT chk_allocation_range CHECK (allocation_percentage >= 0 AND allocation_percentage <= 100)
);

-- ----------------------------------------------------------------------------
-- SECTION 9: CREATE TABLE - audit_log
-- ----------------------------------------------------------------------------

CREATE TABLE audit_log (
    log_id                BIGSERIAL PRIMARY KEY,
    table_name            VARCHAR(100) NOT NULL,
    operation             VARCHAR(20) NOT NULL,
    changed_by            VARCHAR(150),
    changed_at            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data              TEXT,
    new_data              TEXT,
    CONSTRAINT chk_operation_type CHECK (operation IN ('INSERT', 'UPDATE', 'DELETE'))
);

-- ----------------------------------------------------------------------------
-- SECTION 10: ADD FOREIGN KEY CONSTRAINTS (AUTOCOMMIT ALTER TABLE STATEMENTS)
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

ALTER TABLE tasks
    ADD CONSTRAINT fk_tasks_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

ALTER TABLE tasks
    ADD CONSTRAINT fk_tasks_assigned_employee
    FOREIGN KEY (assigned_to) REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_ep_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_ep_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

-- ----------------------------------------------------------------------------
-- SECTION 11: CREATE SUPPORTING INDEXES
-- ----------------------------------------------------------------------------

CREATE INDEX idx_employees_department_id ON employees (department_id);
CREATE INDEX idx_employees_manager_id ON employees (manager_id);
CREATE INDEX idx_employees_last_name ON employees (last_name);
CREATE INDEX idx_projects_department_id ON projects (department_id);
CREATE INDEX idx_projects_status ON projects (status);
CREATE INDEX idx_tasks_project_id ON tasks (project_id);
CREATE INDEX idx_tasks_assigned_to ON tasks (assigned_to);
CREATE INDEX idx_tasks_status ON tasks (status);
CREATE INDEX idx_audit_log_table_name ON audit_log (table_name);
CREATE INDEX idx_audit_log_changed_at ON audit_log (changed_at);

-- ----------------------------------------------------------------------------
-- SECTION 12: GRANT SCHEMA USAGE TO ALL ROLES
-- ----------------------------------------------------------------------------

GRANT USAGE ON SCHEMA public TO hr_admin_role;
GRANT USAGE ON SCHEMA public TO hr_readwrite_role;
GRANT USAGE ON SCHEMA public TO hr_readonly_role;

-- ----------------------------------------------------------------------------
-- SECTION 13: GRANT PRIVILEGES - ADMIN ROLE (FULL ACCESS)
-- ----------------------------------------------------------------------------

GRANT ALL PRIVILEGES ON TABLE departments TO hr_admin_role;
GRANT ALL PRIVILEGES ON TABLE employees TO hr_admin_role;
GRANT ALL PRIVILEGES ON TABLE projects TO hr_admin_role;
GRANT ALL PRIVILEGES ON TABLE tasks TO hr_admin_role;
GRANT ALL PRIVILEGES ON TABLE employee_projects TO hr_admin_role;
GRANT ALL PRIVILEGES ON TABLE audit_log TO hr_admin_role;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_admin_role;

-- ----------------------------------------------------------------------------
-- SECTION 14: GRANT PRIVILEGES - READWRITE ROLE (DML ONLY)
-- ----------------------------------------------------------------------------

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO hr_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO hr_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO hr_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO hr_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_projects TO hr_readwrite_role;
GRANT SELECT, INSERT ON TABLE audit_log TO hr_readwrite_role;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_readwrite_role;

-- ----------------------------------------------------------------------------
-- SECTION 15: GRANT PRIVILEGES - READONLY ROLE (SELECT ONLY)
-- ----------------------------------------------------------------------------

GRANT SELECT ON TABLE departments TO hr_readonly_role;
GRANT SELECT ON TABLE employees TO hr_readonly_role;
GRANT SELECT ON TABLE projects TO hr_readonly_role;
GRANT SELECT ON TABLE tasks TO hr_readonly_role;
GRANT SELECT ON TABLE employee_projects TO hr_readonly_role;
GRANT SELECT ON TABLE audit_log TO hr_readonly_role;

-- ----------------------------------------------------------------------------
-- SECTION 16: REVOKE UNSAFE DEFAULT PUBLIC ACCESS
-- ----------------------------------------------------------------------------

REVOKE ALL PRIVILEGES ON TABLE departments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE employees FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE tasks FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE employee_projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE audit_log FROM PUBLIC;

-- ----------------------------------------------------------------------------
-- SECTION 17: SEED BASE DEPARTMENT DATA
-- ----------------------------------------------------------------------------

INSERT INTO departments (department_name, location, budget) VALUES
    ('Human Resources', 'Building A, Floor 1', 250000.00),
    ('Engineering', 'Building B, Floor 3', 1500000.00),
    ('Sales', 'Building A, Floor 2', 800000.00),
    ('Finance', 'Building C, Floor 1', 400000.00);