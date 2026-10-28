-- ==========================================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates a company management schema with multiple related tables,
-- creates role-based users, and configures granular permissions.
-- Safe to re-run: existing entities are dropped before being recreated.
-- ==========================================================================

-- --------------------------------------------------------------------------
-- STEP 1: DROP EXISTING TABLES (in reverse dependency order) IF THEY EXIST
-- --------------------------------------------------------------------------
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- --------------------------------------------------------------------------
-- STEP 2: DROP EXISTING ROLES/USERS IF THEY EXIST
-- --------------------------------------------------------------------------
DROP ROLE IF EXISTS app_admin_user;
DROP ROLE IF EXISTS app_writer_user;
DROP ROLE IF EXISTS app_readonly_user;
DROP ROLE IF EXISTS app_admin_role;
DROP ROLE IF EXISTS app_writer_role;
DROP ROLE IF EXISTS app_readonly_role;

-- --------------------------------------------------------------------------
-- STEP 3: CREATE GROUP ROLES (NO LOGIN) FOR PERMISSION MANAGEMENT
-- --------------------------------------------------------------------------
CREATE ROLE app_admin_role NOLOGIN;
CREATE ROLE app_writer_role NOLOGIN;
CREATE ROLE app_readonly_role NOLOGIN;

-- --------------------------------------------------------------------------
-- STEP 4: CREATE ACTUAL LOGIN USERS AND ASSIGN THEM TO GROUP ROLES
-- --------------------------------------------------------------------------
CREATE ROLE app_admin_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_writer_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readonly_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT app_admin_role TO app_admin_user;
GRANT app_writer_role TO app_writer_user;
GRANT app_readonly_role TO app_readonly_user;

-- --------------------------------------------------------------------------
-- STEP 5: CREATE CORE TABLE - DEPARTMENTS
-- --------------------------------------------------------------------------
CREATE TABLE departments (
    department_id       BIGINT PRIMARY KEY,
    department_name     VARCHAR(150) NOT NULL,
    department_location VARCHAR(200),
    established_date    DATE NOT NULL DEFAULT CURRENT_DATE,
    annual_budget        NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    is_active            BOOLEAN NOT NULL DEFAULT TRUE,
    created_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- --------------------------------------------------------------------------
-- STEP 6: CREATE CORE TABLE - EMPLOYEES
-- --------------------------------------------------------------------------
CREATE TABLE employees (
    employee_id         BIGINT PRIMARY KEY,
    department_id       BIGINT NOT NULL REFERENCES departments (department_id) ON DELETE RESTRICT,
    first_name          VARCHAR(100) NOT NULL,
    last_name           VARCHAR(100) NOT NULL,
    email_address       VARCHAR(255) NOT NULL UNIQUE,
    phone_number         VARCHAR(30),
    hire_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title            VARCHAR(150) NOT NULL,
    monthly_salary       NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    manager_id           BIGINT REFERENCES employees (employee_id) ON DELETE RESTRICT,
    is_terminated        BOOLEAN NOT NULL DEFAULT FALSE,
    created_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- --------------------------------------------------------------------------
-- STEP 7: CREATE CORE TABLE - PROJECTS
-- --------------------------------------------------------------------------
CREATE TABLE projects (
    project_id           BIGINT PRIMARY KEY,
    project_name         VARCHAR(200) NOT NULL,
    department_id        BIGINT NOT NULL REFERENCES departments (department_id) ON DELETE RESTRICT,
    project_description  TEXT,
    start_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date              DATE,
    total_budget          NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    project_status        VARCHAR(50) NOT NULL DEFAULT 'PLANNED',
    created_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- --------------------------------------------------------------------------
-- STEP 8: CREATE CORE TABLE - TASKS
-- --------------------------------------------------------------------------
CREATE TABLE tasks (
    task_id               BIGINT PRIMARY KEY,
    project_id            BIGINT NOT NULL REFERENCES projects (project_id) ON DELETE RESTRICT,
    assigned_employee_id  BIGINT REFERENCES employees (employee_id) ON DELETE RESTRICT,
    task_title            VARCHAR(200) NOT NULL,
    task_description      TEXT,
    priority_level         SMALLINT NOT NULL DEFAULT 3,
    due_date               DATE,
    completion_percentage  NUMERIC(5, 2) NOT NULL DEFAULT 0.00,
    task_status            VARCHAR(50) NOT NULL DEFAULT 'OPEN',
    created_at             TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at             TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- --------------------------------------------------------------------------
-- STEP 9: CREATE JOIN TABLE - EMPLOYEE_PROJECTS (MANY-TO-MANY RELATIONSHIP)
-- --------------------------------------------------------------------------
CREATE TABLE employee_projects (
    employee_project_id    BIGINT PRIMARY KEY,
    employee_id             BIGINT NOT NULL REFERENCES employees (employee_id) ON DELETE RESTRICT,
    project_id              BIGINT NOT NULL REFERENCES projects (project_id) ON DELETE RESTRICT,
    role_on_project          VARCHAR(150) NOT NULL DEFAULT 'CONTRIBUTOR',
    allocation_percentage    NUMERIC(5, 2) NOT NULL DEFAULT 100.00,
    assigned_on               DATE NOT NULL DEFAULT CURRENT_DATE,
    unassigned_on             DATE,
    created_at                TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (employee_id, project_id)
);

-- --------------------------------------------------------------------------
-- STEP 10: CREATE AUDIT TABLE - AUDIT_LOGS
-- --------------------------------------------------------------------------
CREATE TABLE audit_logs (
    audit_log_id          BIGINT PRIMARY KEY,
    table_name             VARCHAR(150) NOT NULL,
    record_id               BIGINT NOT NULL,
    action_performed         VARCHAR(50) NOT NULL,
    performed_by_user        VARCHAR(150) NOT NULL DEFAULT CURRENT_USER,
    action_timestamp          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data_snapshot          TEXT,
    new_data_snapshot          TEXT
);

-- --------------------------------------------------------------------------
-- STEP 11: REVOKE ALL DEFAULT PUBLIC ACCESS ON NEWLY CREATED TABLES
-- --------------------------------------------------------------------------
REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON projects FROM PUBLIC;
REVOKE ALL ON tasks FROM PUBLIC;
REVOKE ALL ON employee_projects FROM PUBLIC;
REVOKE ALL ON audit_logs FROM PUBLIC;

-- --------------------------------------------------------------------------
-- STEP 12: GRANT FULL PRIVILEGES TO ADMIN ROLE ON ALL TABLES
-- --------------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES ON departments TO app_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES ON employees TO app_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES ON projects TO app_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES ON tasks TO app_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES ON employee_projects TO app_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES ON audit_logs TO app_admin_role;

-- --------------------------------------------------------------------------
-- STEP 13: GRANT READ AND WRITE PRIVILEGES TO WRITER ROLE (NO DELETE/TRUNCATE)
-- --------------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE ON departments TO app_writer_role;
GRANT SELECT, INSERT, UPDATE ON employees TO app_writer_role;
GRANT SELECT, INSERT, UPDATE ON projects TO app_writer_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_writer_role;
GRANT SELECT, INSERT, UPDATE ON employee_projects TO app_writer_role;
GRANT SELECT, INSERT ON audit_logs TO app_writer_role;

-- --------------------------------------------------------------------------
-- STEP 14: GRANT READ-ONLY PRIVILEGES TO READONLY ROLE
-- --------------------------------------------------------------------------
GRANT SELECT ON departments TO app_readonly_role;
GRANT SELECT ON employees TO app_readonly_role;
GRANT SELECT ON projects TO app_readonly_role;
GRANT SELECT ON tasks TO app_readonly_role;
GRANT SELECT ON employee_projects TO app_readonly_role;
GRANT SELECT ON audit_logs TO app_readonly_role;

-- --------------------------------------------------------------------------
-- STEP 15: INSERT INITIAL SEED DATA FOR DEPARTMENTS
-- --------------------------------------------------------------------------
INSERT INTO departments (department_id, department_name, department_location, established_date, annual_budget, is_active)
VALUES
    (1, 'Research and Development', 'Building A, Floor 3', '2015-01-15', 2500000.00, TRUE),
    (2, 'Human Resources', 'Building B, Floor 1', '2012-06-01', 750000.00, TRUE),
    (3, 'Finance and Accounting', 'Building B, Floor 2', '2010-03-20', 980000.00, TRUE),
    (4, 'Information Technology', 'Building C, Floor 4', '2016-09-10', 3200000.00, TRUE),
    (5, 'Sales and Marketing', 'Building A, Floor 1', '2011-11-05', 1750000.00, TRUE);

-- --------------------------------------------------------------------------
-- STEP 16: INSERT INITIAL SEED DATA FOR EMPLOYEES
-- --------------------------------------------------------------------------
INSERT INTO employees (employee_id, department_id, first_name, last_name, email_address, phone_number, hire_date, job_title, monthly_salary, manager_id, is_terminated)
VALUES
    (1, 4, 'Alexandra', 'Morrison', 'alexandra.morrison@example.com', '+1-555-0101', '2018-04-12', 'Chief Technology Officer', 15000.00, NULL, FALSE),
    (2, 4, 'Benjamin', 'Carter', 'benjamin.carter@example.com', '+1-555-0102', '2019-07-23', 'Senior Software Engineer', 9800.00, 1, FALSE),
    (3, 3, 'Catherine', 'Nguyen', 'catherine.nguyen@example.com', '+1-555-0103', '2017-02-18', 'Finance Director', 12500.00, NULL, FALSE),
    (4, 2, 'Daniel', 'Wright', 'daniel.wright@example.com', '+1-555-0104', '2020-10-01', 'HR Manager', 8600.00, NULL, FALSE),
    (5, 5, 'Elena', 'Rodriguez', 'elena.rodriguez@example.com', '+1-555-0105', '2016-05-30', 'Marketing Director', 11200.00, NULL, FALSE);

-- --------------------------------------------------------------------------
-- STEP 17: INSERT INITIAL SEED DATA FOR PROJECTS
-- --------------------------------------------------------------------------
INSERT INTO projects (project_id, project_name, department_id, project_description, start_date, end_date, total_budget, project_status)
VALUES
    (1, 'Next Generation Platform Migration', 4, 'Migrate legacy infrastructure to a modern cloud-native architecture.', '2023-01-10', '2024-06-30', 850000.00, 'IN_PROGRESS'),
    (2, 'Global Marketing Campaign Relaunch', 5, 'Redesign and relaunch the global marketing campaign strategy.', '2023-03-01', '2023-12-15', 420000.00, 'IN_PROGRESS'),
    (3, 'Annual Financial Audit Automation', 3, 'Automate recurring financial audit procedures and reporting.', '2023-05-01', NULL, 190000.00, 'PLANNED');

-- --------------------------------------------------------------------------
-- STEP 18: INSERT INITIAL SEED DATA FOR TASKS
-- --------------------------------------------------------------------------
INSERT INTO tasks (task_id, project_id, assigned_employee_id, task_title, task_description, priority_level, due_date, completion_percentage, task_status)
VALUES
    (1, 1, 2, 'Design microservices architecture blueprint', 'Create detailed architecture diagrams and documentation.', 1, '2023-04-15', 65.00, 'IN_PROGRESS'),
    (2, 1, 2, 'Set up CI/CD pipelines', 'Implement automated build and deployment pipelines.', 2, '2023-05-20', 40.00, 'IN_PROGRESS'),
    (3, 2, 5, 'Develop new campaign creative assets', 'Coordinate with design team for new campaign visuals.', 2, '2023-06-10', 80.00, 'IN_PROGRESS');

-- --------------------------------------------------------------------------
-- STEP 19: INSERT INITIAL SEED DATA FOR EMPLOYEE_PROJECTS
-- --------------------------------------------------------------------------
INSERT INTO employee_projects (employee_project_id, employee_id, project_id, role_on_project, allocation_percentage, assigned_on, unassigned_on)
VALUES
    (1, 2, 1, 'LEAD_ENGINEER', 80.00, '2023-01-10', NULL),
    (2, 5, 2, 'CAMPAIGN_LEAD', 100.00, '2023-03-01', NULL),
    (3, 3, 3, 'PROJECT_SPONSOR', 20.00, '2023-05-01', NULL);

-- --------------------------------------------------------------------------
-- STEP 20: FINAL SANITY GRANTS - ALLOW ROLES TO USE SEQUENCES IF PRESENT
-- --------------------------------------------------------------------------
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_admin_role;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_writer_role;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly_role;