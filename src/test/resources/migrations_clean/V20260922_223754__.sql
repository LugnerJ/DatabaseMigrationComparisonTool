-- ============================================================================
-- COMPLEX MIGRATION: Human Resources & Project Management Schema
-- Includes: Role/User provisioning, Table creation, Constraints, Permissions
-- ============================================================================

-- ----------------------------------------------------------------------------
-- SECTION 1: ROLE / USER PROVISIONING
-- ----------------------------------------------------------------------------

DROP ROLE IF EXISTS hr_admin;
CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_writer;
CREATE ROLE hr_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_readonly;
CREATE ROLE hr_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS audit_service;
CREATE ROLE audit_service WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ----------------------------------------------------------------------------
-- SECTION 2: DROP EXISTING TABLES (CHILD -> PARENT ORDER, NO CASCADE)
-- ----------------------------------------------------------------------------

DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;

-- ----------------------------------------------------------------------------
-- SECTION 3: TABLE CREATION
-- ----------------------------------------------------------------------------

CREATE TABLE departments (
    department_id       SERIAL PRIMARY KEY,
    department_name     VARCHAR(150) NOT NULL UNIQUE,
    department_code     VARCHAR(10)  NOT NULL UNIQUE,
    budget               NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (budget >= 0.00),
    location             VARCHAR(200),
    is_active            BOOLEAN NOT NULL DEFAULT TRUE,
    created_at           TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at           TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE employees (
    employee_id          SERIAL PRIMARY KEY,
    first_name           VARCHAR(100) NOT NULL,
    last_name            VARCHAR(100) NOT NULL,
    email                VARCHAR(255) NOT NULL UNIQUE,
    phone_number         VARCHAR(20),
    hire_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    salary               NUMERIC(12,2) NOT NULL CHECK (salary > 0.00),
    department_id        INTEGER,
    manager_id           INTEGER,
    employment_status    VARCHAR(20) NOT NULL DEFAULT 'ACTIVE'
                             CHECK (employment_status IN ('ACTIVE','ON_LEAVE','TERMINATED','SUSPENDED')),
    created_at           TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at           TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE projects (
    project_id           SERIAL PRIMARY KEY,
    project_name         VARCHAR(200) NOT NULL,
    project_code         VARCHAR(20)  NOT NULL UNIQUE,
    department_id        INTEGER,
    start_date           DATE NOT NULL,
    end_date             DATE,
    project_budget       NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (project_budget >= 0.00),
    project_status       VARCHAR(20) NOT NULL DEFAULT 'PLANNED'
                             CHECK (project_status IN ('PLANNED','IN_PROGRESS','ON_HOLD','COMPLETED','CANCELLED')),
    created_at           TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at           TIMESTAMPTZ NOT NULL DEFAULT now(),
    CHECK (end_date IS NULL OR end_date >= start_date)
);

CREATE TABLE tasks (
    task_id              SERIAL PRIMARY KEY,
    project_id           INTEGER NOT NULL,
    task_title           VARCHAR(255) NOT NULL,
    task_description     TEXT,
    priority             VARCHAR(10) NOT NULL DEFAULT 'MEDIUM'
                             CHECK (priority IN ('LOW','MEDIUM','HIGH','CRITICAL')),
    estimated_hours      NUMERIC(6,2) NOT NULL DEFAULT 0.00 CHECK (estimated_hours >= 0.00),
    actual_hours         NUMERIC(6,2) DEFAULT 0.00 CHECK (actual_hours >= 0.00),
    task_status          VARCHAR(20) NOT NULL DEFAULT 'OPEN'
                             CHECK (task_status IN ('OPEN','IN_PROGRESS','BLOCKED','DONE','CANCELLED')),
    due_date             DATE,
    created_at           TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at           TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE task_assignments (
    assignment_id        SERIAL PRIMARY KEY,
    task_id              INTEGER NOT NULL,
    employee_id          INTEGER NOT NULL,
    assigned_date        DATE NOT NULL DEFAULT CURRENT_DATE,
    role_in_task         VARCHAR(50) NOT NULL DEFAULT 'CONTRIBUTOR',
    hours_logged         NUMERIC(6,2) NOT NULL DEFAULT 0.00 CHECK (hours_logged >= 0.00),
    created_at           TIMESTAMPTZ NOT NULL DEFAULT now(),
    UNIQUE (task_id, employee_id)
);

CREATE TABLE audit_logs (
    log_id               BIGSERIAL PRIMARY KEY,
    table_name           VARCHAR(100) NOT NULL,
    operation_type       VARCHAR(20)  NOT NULL CHECK (operation_type IN ('INSERT','UPDATE','DELETE')),
    changed_by           VARCHAR(100) NOT NULL DEFAULT current_user,
    change_timestamp     TIMESTAMPTZ NOT NULL DEFAULT now(),
    old_data             TEXT,
    new_data             TEXT
);

-- ----------------------------------------------------------------------------
-- SECTION 4: FOREIGN KEY CONSTRAINTS (AUTO COMMIT ALTER TABLE)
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

ALTER TABLE task_assignments
    ADD CONSTRAINT fk_task_assignments_task
        FOREIGN KEY (task_id) REFERENCES tasks (task_id);

ALTER TABLE task_assignments
    ADD CONSTRAINT fk_task_assignments_employee
        FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

-- ----------------------------------------------------------------------------
-- SECTION 5: SCHEMA & TABLE PERMISSIONS
-- ----------------------------------------------------------------------------

GRANT USAGE ON SCHEMA public TO hr_admin;
GRANT USAGE ON SCHEMA public TO hr_writer;
GRANT USAGE ON SCHEMA public TO hr_readonly;
GRANT USAGE ON SCHEMA public TO audit_service;

GRANT ALL PRIVILEGES ON departments        TO hr_admin;
GRANT ALL PRIVILEGES ON employees          TO hr_admin;
GRANT ALL PRIVILEGES ON projects           TO hr_admin;
GRANT ALL PRIVILEGES ON tasks              TO hr_admin;
GRANT ALL PRIVILEGES ON task_assignments   TO hr_admin;
GRANT ALL PRIVILEGES ON audit_logs         TO hr_admin;

GRANT SELECT, INSERT, UPDATE ON departments        TO hr_writer;
GRANT SELECT, INSERT, UPDATE ON employees          TO hr_writer;
GRANT SELECT, INSERT, UPDATE ON projects           TO hr_writer;
GRANT SELECT, INSERT, UPDATE ON tasks              TO hr_writer;
GRANT SELECT, INSERT, UPDATE ON task_assignments   TO hr_writer;
REVOKE DELETE ON employees                          FROM hr_writer;

GRANT SELECT ON departments        TO hr_readonly;
GRANT SELECT ON employees          TO hr_readonly;
GRANT SELECT ON projects           TO hr_readonly;
GRANT SELECT ON tasks              TO hr_readonly;
GRANT SELECT ON task_assignments   TO hr_readonly;
REVOKE ALL ON audit_logs           FROM hr_readonly;

GRANT SELECT, INSERT ON audit_logs TO audit_service;
REVOKE UPDATE, DELETE ON audit_logs FROM audit_service;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_writer;

REVOKE ALL PRIVILEGES ON departments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON employees FROM PUBLIC;
REVOKE ALL PRIVILEGES ON projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON tasks FROM PUBLIC;
REVOKE ALL PRIVILEGES ON task_assignments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON audit_logs FROM PUBLIC;