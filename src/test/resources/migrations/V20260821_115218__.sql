-- =====================================================================
-- COMPLEX MIGRATION SCRIPT
-- Target: PostgreSQL 16
-- Purpose: Create a new database, provision roles, build a relational
--          schema for a corporate management system, and configure
--          granular permissions for each role.
-- =====================================================================

-- ---------------------------------------------------------------------
-- SECTION 1: DATABASE PROVISIONING
-- ---------------------------------------------------------------------
DROP DATABASE IF EXISTS corporate_management_db;

CREATE DATABASE corporate_management_db;

-- ---------------------------------------------------------------------
-- SECTION 2: ROLE / USER PROVISIONING
-- ---------------------------------------------------------------------
DROP USER IF EXISTS app_admin;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;

DROP USER IF EXISTS app_writer;
CREATE USER app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;

DROP USER IF EXISTS app_reader;
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;

DROP USER IF EXISTS app_auditor;
CREATE USER app_auditor WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;

-- ---------------------------------------------------------------------
-- SECTION 3: CLEAN-UP OF EXISTING OBJECTS (REVERSE DEPENDENCY ORDER)
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- ---------------------------------------------------------------------
-- SECTION 4: CORE TABLE DEFINITIONS
-- ---------------------------------------------------------------------

CREATE TABLE departments (
    department_id       SERIAL PRIMARY KEY,
    department_name     VARCHAR(120) NOT NULL,
    department_budget   NUMERIC(14,2) DEFAULT 0.00,
    department_location VARCHAR(200),
    established_date    DATE DEFAULT CURRENT_DATE,
    is_active_flag      BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id          SERIAL PRIMARY KEY,
    first_name           VARCHAR(80)  NOT NULL,
    last_name            VARCHAR(80)  NOT NULL,
    email_address        VARCHAR(160) NOT NULL UNIQUE,
    hire_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    annual_salary         NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    department_id        INTEGER,
    manager_employee_id  INTEGER,
    employment_status    VARCHAR(30) DEFAULT 'ACTIVE',
    CONSTRAINT fk_employees_department
        FOREIGN KEY (department_id)
        REFERENCES departments (department_id)
);

CREATE TABLE projects (
    project_id         SERIAL PRIMARY KEY,
    project_name       VARCHAR(160) NOT NULL,
    project_description TEXT,
    start_date         DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date           DATE,
    project_budget     NUMERIC(14,2) DEFAULT 0.00,
    department_id      INTEGER,
    CONSTRAINT fk_projects_department
        FOREIGN KEY (department_id)
        REFERENCES departments (department_id)
);

CREATE TABLE employee_projects (
    employee_id      INTEGER NOT NULL,
    project_id       INTEGER NOT NULL,
    project_role     VARCHAR(80) DEFAULT 'CONTRIBUTOR',
    hours_allocated  NUMERIC(8,2) DEFAULT 0.00,
    assignment_date  DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (employee_id, project_id),
    CONSTRAINT fk_ep_employee
        FOREIGN KEY (employee_id)
        REFERENCES employees (employee_id),
    CONSTRAINT fk_ep_project
        FOREIGN KEY (project_id)
        REFERENCES projects (project_id)
);

CREATE TABLE tasks (
    task_id          SERIAL PRIMARY KEY,
    project_id       INTEGER NOT NULL,
    task_name        VARCHAR(200) NOT NULL,
    task_description TEXT,
    task_status      VARCHAR(40) DEFAULT 'PENDING',
    due_date         DATE,
    assigned_to      INTEGER,
    created_at       TIMESTAMP DEFAULT NOW(),
    CONSTRAINT fk_tasks_project
        FOREIGN KEY (project_id)
        REFERENCES projects (project_id),
    CONSTRAINT fk_tasks_assigned_employee
        FOREIGN KEY (assigned_to)
        REFERENCES employees (employee_id)
);

CREATE TABLE audit_log (
    log_id       BIGSERIAL PRIMARY KEY,
    table_name   VARCHAR(100) NOT NULL,
    operation    VARCHAR(20)  NOT NULL,
    changed_by   VARCHAR(100) DEFAULT CURRENT_USER,
    changed_at   TIMESTAMP DEFAULT NOW(),
    old_data     TEXT,
    new_data     TEXT
);

-- ---------------------------------------------------------------------
-- SECTION 5: SELF-REFERENCING CONSTRAINT (AUTO COMMIT ALTER TABLE)
-- ---------------------------------------------------------------------
ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_employee_id)
    REFERENCES employees (employee_id);

-- ---------------------------------------------------------------------
-- SECTION 6: ADDITIONAL COLUMN EVOLUTION (AUTO COMMIT ALTER TABLE)
-- ---------------------------------------------------------------------
ALTER TABLE employees
    ADD COLUMN middle_name VARCHAR(80);

ALTER TABLE employees
    ADD COLUMN work_phone_number VARCHAR(30);

ALTER TABLE projects
    ADD COLUMN project_notes TEXT;

ALTER TABLE departments
    ADD COLUMN cost_center_code VARCHAR(40);

ALTER TABLE tasks
    ADD COLUMN priority_level VARCHAR(20) DEFAULT 'MEDIUM';

-- ---------------------------------------------------------------------
-- SECTION 7: INDEX PROVISIONING
-- ---------------------------------------------------------------------
DROP INDEX IF EXISTS idx_employees_department_id;
CREATE INDEX idx_employees_department_id ON employees (department_id);

DROP INDEX IF EXISTS idx_projects_department_id;
CREATE INDEX idx_projects_department_id ON projects (department_id);

DROP INDEX IF EXISTS idx_tasks_project_id;
CREATE INDEX idx_tasks_project_id ON tasks (project_id);

DROP INDEX IF EXISTS idx_tasks_assigned_to;
CREATE INDEX idx_tasks_assigned_to ON tasks (assigned_to);

DROP INDEX IF EXISTS idx_employee_projects_project_id;
CREATE INDEX idx_employee_projects_project_id ON employee_projects (project_id);

-- ---------------------------------------------------------------------
-- SECTION 8: SEED DATA (COMMITTED IN SMALL BATCHES)
-- ---------------------------------------------------------------------
INSERT INTO departments (department_name, department_budget, department_location, established_date)
VALUES
    ('Engineering', 2500000.00, 'Berlin, Germany', '2010-01-15'),
    ('Human Resources', 450000.00, 'Vienna, Austria', '2011-03-22'),
    ('Sales and Marketing', 1200000.00, 'Zurich, Switzerland', '2012-07-09');

INSERT INTO employees (first_name, last_name, email_address, hire_date, annual_salary, department_id)
VALUES
    ('Anna', 'Keller', 'anna.keller@example.com', '2015-06-01', 95000.00, 1),
    ('Lukas', 'Fischer', 'lukas.fischer@example.com', '2017-09-12', 87000.00, 1),
    ('Sophie', 'Wagner', 'sophie.wagner@example.com', '2018-02-20', 76000.00, 2),
    ('Jonas', 'Bauer', 'jonas.bauer@example.com', '2019-11-05', 68000.00, 3);

INSERT INTO projects (project_name, project_description, start_date, end_date, project_budget, department_id)
VALUES
    ('Cloud Migration Initiative', 'Migrate legacy systems to a modern cloud infrastructure.', '2023-01-10', '2023-12-15', 500000.00, 1),
    ('Talent Acquisition Overhaul', 'Redesign hiring pipeline and onboarding process.', '2023-03-01', '2023-08-30', 150000.00, 2),
    ('Global Market Expansion', 'Expand sales operations into new international markets.', '2023-04-15', '2024-04-15', 750000.00, 3);

INSERT INTO employee_projects (employee_id, project_id, project_role, hours_allocated)
VALUES
    (1, 1, 'LEAD_ENGINEER', 400.00),
    (2, 1, 'CONTRIBUTOR', 350.00),
    (3, 2, 'PROJECT_MANAGER', 300.00),
    (4, 3, 'SALES_STRATEGIST', 320.00);

INSERT INTO tasks (project_id, task_name, task_description, task_status, due_date, assigned_to)
VALUES
    (1, 'Provision Cloud Infrastructure', 'Set up virtual networks, compute, and storage resources.', 'IN_PROGRESS', '2023-05-01', 1),
    (1, 'Migrate Legacy Databases', 'Transfer on-premise databases to managed cloud services.', 'PENDING', '2023-07-01', 2),
    (2, 'Redesign Job Application Portal', 'Improve UX for candidate application workflow.', 'PENDING', '2023-05-15', 3),
    (3, 'Market Research for Expansion', 'Analyze target regions for feasibility.', 'IN_PROGRESS', '2023-06-01', 4);

-- ---------------------------------------------------------------------
-- SECTION 9: PERMISSION MANAGEMENT
-- ---------------------------------------------------------------------
GRANT CONNECT ON DATABASE corporate_management_db TO app_admin, app_writer, app_reader, app_auditor;

GRANT USAGE ON SCHEMA public TO app_admin, app_writer, app_reader, app_auditor;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader;

GRANT SELECT ON audit_log TO app_auditor;
GRANT INSERT ON audit_log TO app_writer, app_admin;

REVOKE INSERT, UPDATE, DELETE ON departments FROM app_writer;
REVOKE ALL PRIVILEGES ON employees FROM app_auditor;

GRANT SELECT (employee_id, first_name, last_name, department_id) ON employees TO app_auditor;