-- ============================================================================
-- COMPLEX MIGRATION SCRIPT: CORPORATE MANAGEMENT SYSTEM
-- Creates tables, roles, users and configures permissions
-- Target: PostgreSQL 16
-- ============================================================================

-- ----------------------------------------------------------------------------
-- SECTION 1: CLEAN UP EXISTING TABLES (in dependency-safe order)
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS clients;
DROP TABLE IF EXISTS departments;

-- ----------------------------------------------------------------------------
-- SECTION 2: TABLE CREATION
-- ----------------------------------------------------------------------------

CREATE TABLE departments (
    department_id      SERIAL PRIMARY KEY,
    department_name     VARCHAR(120) NOT NULL,
    location            VARCHAR(200),
    cost_center_code    VARCHAR(30),
    created_at           TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at           TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE clients (
    client_id            SERIAL PRIMARY KEY,
    client_name           VARCHAR(150) NOT NULL,
    contact_email          VARCHAR(150),
    contact_phone          VARCHAR(40),
    address                 TEXT,
    industry_segment       VARCHAR(100),
    created_at              TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE employees (
    employee_id          SERIAL PRIMARY KEY,
    first_name             VARCHAR(80) NOT NULL,
    last_name              VARCHAR(80) NOT NULL,
    email                   VARCHAR(150) NOT NULL UNIQUE,
    hire_date               DATE NOT NULL DEFAULT CURRENT_DATE,
    salary                  NUMERIC(12,2) NOT NULL DEFAULT 0,
    job_title               VARCHAR(100),
    department_id           INTEGER,
    manager_id              INTEGER,
    is_active               BOOLEAN NOT NULL DEFAULT TRUE,
    created_at              TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE projects (
    project_id           SERIAL PRIMARY KEY,
    project_name           VARCHAR(200) NOT NULL,
    client_id              INTEGER,
    start_date              DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date                DATE,
    budget                   NUMERIC(14,2) DEFAULT 0,
    status                    VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    created_at                TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE project_assignments (
    assignment_id         SERIAL PRIMARY KEY,
    project_id              INTEGER NOT NULL,
    employee_id              INTEGER NOT NULL,
    role_on_project           VARCHAR(80) NOT NULL DEFAULT 'CONTRIBUTOR',
    assigned_date              DATE NOT NULL DEFAULT CURRENT_DATE,
    allocation_percentage        NUMERIC(5,2) NOT NULL DEFAULT 100.00
);

CREATE TABLE tasks (
    task_id                SERIAL PRIMARY KEY,
    project_id               INTEGER NOT NULL,
    assigned_to               INTEGER,
    task_name                  VARCHAR(200) NOT NULL,
    description                  TEXT,
    status                        VARCHAR(30) NOT NULL DEFAULT 'OPEN',
    priority                       VARCHAR(20) NOT NULL DEFAULT 'MEDIUM',
    due_date                        DATE,
    created_at                        TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE invoices (
    invoice_id              SERIAL PRIMARY KEY,
    client_id                 INTEGER NOT NULL,
    project_id                  INTEGER,
    invoice_date                  DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date                        DATE,
    amount                            NUMERIC(14,2) NOT NULL DEFAULT 0,
    paid                                BOOLEAN NOT NULL DEFAULT FALSE,
    created_at                          TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE audit_logs (
    log_id                   SERIAL PRIMARY KEY,
    table_name                 VARCHAR(100) NOT NULL,
    operation                    VARCHAR(20) NOT NULL,
    changed_by                    VARCHAR(150),
    changed_at                      TIMESTAMP NOT NULL DEFAULT NOW(),
    old_data_snapshot                 TEXT,
    new_data_snapshot                    TEXT
);

-- ----------------------------------------------------------------------------
-- SECTION 3: FOREIGN KEY CONSTRAINTS (added via autocommit ALTER TABLE)
-- ----------------------------------------------------------------------------

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES employees (employee_id);

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_client
    FOREIGN KEY (client_id) REFERENCES clients (client_id);

ALTER TABLE project_assignments
    ADD CONSTRAINT fk_assignments_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

ALTER TABLE project_assignments
    ADD CONSTRAINT fk_assignments_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE tasks
    ADD CONSTRAINT fk_tasks_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

ALTER TABLE tasks
    ADD CONSTRAINT fk_tasks_employee
    FOREIGN KEY (assigned_to) REFERENCES employees (employee_id);

ALTER TABLE invoices
    ADD CONSTRAINT fk_invoices_client
    FOREIGN KEY (client_id) REFERENCES clients (client_id);

ALTER TABLE invoices
    ADD CONSTRAINT fk_invoices_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

-- ----------------------------------------------------------------------------
-- SECTION 4: ROLE / USER MANAGEMENT
-- ----------------------------------------------------------------------------

DROP ROLE IF EXISTS app_readonly_role;
CREATE ROLE app_readonly_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readwrite_role;
CREATE ROLE app_readwrite_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_manager_role;
CREATE ROLE hr_manager_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS finance_user_role;
CREATE ROLE finance_user_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS audit_inspector_role;
CREATE ROLE audit_inspector_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ----------------------------------------------------------------------------
-- SECTION 5: PERMISSION GRANTS AND REVOCATIONS
-- ----------------------------------------------------------------------------

REVOKE ALL ON departments, employees, clients, projects, project_assignments, tasks, invoices, audit_logs
FROM app_readonly_role, app_readwrite_role, hr_manager_role, finance_user_role, audit_inspector_role;

GRANT SELECT ON departments, employees, clients, projects, project_assignments, tasks, invoices
TO app_readonly_role;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments, employees, clients, projects, project_assignments, tasks, invoices
TO app_readwrite_role;

GRANT SELECT, INSERT, UPDATE, DELETE ON employees, departments
TO hr_manager_role;

GRANT SELECT ON projects, clients
TO hr_manager_role;

GRANT SELECT, INSERT, UPDATE, DELETE ON invoices, clients
TO finance_user_role;

GRANT SELECT ON projects, employees
TO finance_user_role;

GRANT SELECT ON audit_logs
TO audit_inspector_role;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public
TO app_readwrite_role, hr_manager_role, finance_user_role;

GRANT SELECT ON audit_logs TO app_readonly_role;