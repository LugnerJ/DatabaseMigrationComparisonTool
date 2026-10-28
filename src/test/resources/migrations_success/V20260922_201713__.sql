-- ============================================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates schema objects (departments, employees, projects, roles, audit log)
-- Creates application users and configures fine-grained permissions
-- Fully idempotent: existing objects are dropped before being recreated
-- ============================================================================

-- ----------------------------------------------------------------------------
-- SECTION 1: CLEAN UP EXISTING TABLES (IN DEPENDENCY ORDER)
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS employee_roles CASCADE;
DROP TABLE IF EXISTS employee_projects CASCADE;
DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS roles CASCADE;

-- ----------------------------------------------------------------------------
-- SECTION 2: CREATE CORE TABLES
-- ----------------------------------------------------------------------------

CREATE TABLE departments (
    department_id       SERIAL PRIMARY KEY,
    department_name     VARCHAR(150) NOT NULL UNIQUE,
    department_location VARCHAR(200),
    created_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE roles (
    role_id          SERIAL PRIMARY KEY,
    role_name        VARCHAR(100) NOT NULL UNIQUE,
    role_description TEXT,
    created_at       TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id     SERIAL PRIMARY KEY,
    first_name      VARCHAR(100) NOT NULL,
    last_name       VARCHAR(100) NOT NULL,
    email           VARCHAR(255) NOT NULL UNIQUE,
    phone_number    VARCHAR(30),
    hire_date       DATE NOT NULL DEFAULT CURRENT_DATE,
    salary          NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    department_id   INTEGER,
    manager_id      INTEGER,
    is_active       BOOLEAN NOT NULL DEFAULT TRUE,
    created_at      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id      SERIAL PRIMARY KEY,
    project_name    VARCHAR(200) NOT NULL,
    project_summary TEXT,
    start_date      DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date        DATE,
    budget          NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    department_id   INTEGER,
    created_at      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_id  INTEGER NOT NULL,
    project_id   INTEGER NOT NULL,
    project_role VARCHAR(100) NOT NULL DEFAULT 'Contributor',
    assigned_at  TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE employee_roles (
    employee_id INTEGER NOT NULL,
    role_id     INTEGER NOT NULL,
    assigned_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, role_id)
);

CREATE TABLE audit_log (
    audit_id     BIGSERIAL PRIMARY KEY,
    table_name   VARCHAR(100) NOT NULL,
    operation    VARCHAR(20) NOT NULL,
    changed_by   VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at   TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data     TEXT,
    new_data     TEXT
);

-- ----------------------------------------------------------------------------
-- SECTION 3: ADD FOREIGN KEY CONSTRAINTS (AUTOCOMMIT ALTER TABLE STATEMENTS)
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
    ADD CONSTRAINT fk_empproj_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_empproj_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

ALTER TABLE employee_roles
    ADD CONSTRAINT fk_emprole_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE employee_roles
    ADD CONSTRAINT fk_emprole_role
    FOREIGN KEY (role_id) REFERENCES roles (role_id);

-- ----------------------------------------------------------------------------
-- SECTION 4: SEED BASIC ROLE DATA
-- ----------------------------------------------------------------------------

INSERT INTO roles (role_name, role_description)
VALUES
    ('Administrator', 'Full administrative access to the organization system'),
    ('Manager', 'Manages departments, employees and projects'),
    ('Contributor', 'Regular employee contributing to assigned projects'),
    ('Auditor', 'Read only access for compliance and auditing purposes');

INSERT INTO departments (department_name, department_location)
VALUES
    ('Engineering', 'Building A, Floor 3'),
    ('Human Resources', 'Building B, Floor 1'),
    ('Finance', 'Building B, Floor 2'),
    ('Sales', 'Building C, Floor 1');

-- ----------------------------------------------------------------------------
-- SECTION 5: DROP EXISTING APPLICATION USERS (IDEMPOTENT RECREATION)
-- All objects and privileges belonging to these users were already removed
-- when their dependent tables were dropped in SECTION 1, so it is now safe
-- to drop the roles themselves without requiring a prior existence check.
-- ----------------------------------------------------------------------------

DROP USER IF EXISTS hr_admin_user;
DROP USER IF EXISTS hr_writer_user;
DROP USER IF EXISTS hr_readonly_user;

-- ----------------------------------------------------------------------------
-- SECTION 6: CREATE APPLICATION USERS
-- ----------------------------------------------------------------------------

CREATE USER hr_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;
CREATE USER hr_writer_user WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;
CREATE USER hr_readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;

-- ----------------------------------------------------------------------------
-- SECTION 7: REVOKE DEFAULT PUBLIC PRIVILEGES ON NEW TABLES
-- ----------------------------------------------------------------------------

REVOKE ALL PRIVILEGES ON departments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON employees FROM PUBLIC;
REVOKE ALL PRIVILEGES ON projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON employee_projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON employee_roles FROM PUBLIC;
REVOKE ALL PRIVILEGES ON roles FROM PUBLIC;
REVOKE ALL PRIVILEGES ON audit_log FROM PUBLIC;

-- ----------------------------------------------------------------------------
-- SECTION 8: GRANT PERMISSIONS TO ADMIN USER (FULL ACCESS)
-- ----------------------------------------------------------------------------

GRANT ALL PRIVILEGES ON departments TO hr_admin_user;
GRANT ALL PRIVILEGES ON employees TO hr_admin_user;
GRANT ALL PRIVILEGES ON projects TO hr_admin_user;
GRANT ALL PRIVILEGES ON employee_projects TO hr_admin_user;
GRANT ALL PRIVILEGES ON employee_roles TO hr_admin_user;
GRANT ALL PRIVILEGES ON roles TO hr_admin_user;
GRANT ALL PRIVILEGES ON audit_log TO hr_admin_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_admin_user;

-- ----------------------------------------------------------------------------
-- SECTION 9: GRANT PERMISSIONS TO WRITER USER (READ + WRITE, NO DELETE ON AUDIT)
-- ----------------------------------------------------------------------------

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_writer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_writer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO hr_writer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO hr_writer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_roles TO hr_writer_user;
GRANT SELECT, INSERT, UPDATE ON roles TO hr_writer_user;
GRANT SELECT, INSERT ON audit_log TO hr_writer_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_writer_user;

-- ----------------------------------------------------------------------------
-- SECTION 10: GRANT PERMISSIONS TO READONLY USER (SELECT ONLY)
-- ----------------------------------------------------------------------------

GRANT SELECT ON departments TO hr_readonly_user;
GRANT SELECT ON employees TO hr_readonly_user;
GRANT SELECT ON projects TO hr_readonly_user;
GRANT SELECT ON employee_projects TO hr_readonly_user;
GRANT SELECT ON employee_roles TO hr_readonly_user;
GRANT SELECT ON roles TO hr_readonly_user;
GRANT SELECT ON audit_log TO hr_readonly_user;

-- ----------------------------------------------------------------------------
-- SECTION 11: CREATE INDEXES TO SUPPORT COMMON QUERIES
-- ----------------------------------------------------------------------------

DROP INDEX IF EXISTS idx_employees_department_id;
DROP INDEX IF EXISTS idx_employees_manager_id;
DROP INDEX IF EXISTS idx_projects_department_id;
DROP INDEX IF EXISTS idx_employee_projects_project_id;
DROP INDEX IF EXISTS idx_audit_log_table_name;

CREATE INDEX idx_employees_department_id ON employees (department_id);
CREATE INDEX idx_employees_manager_id ON employees (manager_id);
CREATE INDEX idx_projects_department_id ON projects (department_id);
CREATE INDEX idx_employee_projects_project_id ON employee_projects (project_id);
CREATE INDEX idx_audit_log_table_name ON audit_log (table_name);