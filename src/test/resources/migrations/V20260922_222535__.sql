-- ============================================================
-- COMPLEX MIGRATION SCRIPT: HR / PROJECT MANAGEMENT PLATFORM
-- PostgreSQL 16 compatible
-- ============================================================

-- ------------------------------------------------------------
-- SECTION 1: ROLE / USER MANAGEMENT
-- ------------------------------------------------------------

DROP ROLE IF EXISTS hr_admin_role;
CREATE ROLE hr_admin_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_readonly_role;
CREATE ROLE hr_readonly_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_service_role;
CREATE ROLE app_service_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS audit_service_role;
CREATE ROLE audit_service_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- SECTION 2: DROP EXISTING TABLES (IN DEPENDENCY-SAFE ORDER)
-- ------------------------------------------------------------

DROP TABLE IF EXISTS salary_history;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;

-- ------------------------------------------------------------
-- SECTION 3: TABLE CREATION
-- ------------------------------------------------------------

CREATE TABLE departments (
    id                  SERIAL PRIMARY KEY,
    department_name     VARCHAR(150) NOT NULL UNIQUE,
    location            VARCHAR(200),
    cost_center_code    VARCHAR(50),
    created_at          TIMESTAMP DEFAULT NOW(),
    updated_at          TIMESTAMP DEFAULT NOW()
);

CREATE TABLE employees (
    id                  SERIAL PRIMARY KEY,
    first_name          VARCHAR(100) NOT NULL,
    last_name           VARCHAR(100) NOT NULL,
    email               VARCHAR(255) NOT NULL UNIQUE,
    phone_number        VARCHAR(30),
    hire_date           DATE NOT NULL DEFAULT CURRENT_DATE,
    department_id       INTEGER,
    manager_id          INTEGER,
    salary              NUMERIC(12,2),
    employment_status   VARCHAR(20) DEFAULT 'ACTIVE',
    created_at          TIMESTAMP DEFAULT NOW(),
    updated_at          TIMESTAMP DEFAULT NOW()
);

CREATE TABLE projects (
    id                  SERIAL PRIMARY KEY,
    project_name        VARCHAR(200) NOT NULL,
    project_code        VARCHAR(50) UNIQUE,
    start_date          DATE,
    end_date            DATE,
    budget              NUMERIC(14,2),
    department_id       INTEGER,
    project_status      VARCHAR(30) DEFAULT 'PLANNED',
    created_at          TIMESTAMP DEFAULT NOW()
);

CREATE TABLE employee_projects (
    id                  SERIAL PRIMARY KEY,
    employee_id         INTEGER NOT NULL,
    project_id          INTEGER NOT NULL,
    role_in_project     VARCHAR(100),
    assigned_date       DATE DEFAULT CURRENT_DATE,
    hours_allocated     NUMERIC(6,2),
    unassigned_date     DATE
);

CREATE TABLE tasks (
    id                  SERIAL PRIMARY KEY,
    project_id          INTEGER NOT NULL,
    task_name           VARCHAR(255) NOT NULL,
    task_description    TEXT,
    priority_level      VARCHAR(20) DEFAULT 'MEDIUM',
    task_status         VARCHAR(30) DEFAULT 'OPEN',
    due_date            DATE,
    assigned_to         INTEGER,
    created_at          TIMESTAMP DEFAULT NOW(),
    completed_at        TIMESTAMP
);

CREATE TABLE salary_history (
    id                  BIGSERIAL PRIMARY KEY,
    employee_id         INTEGER NOT NULL,
    old_salary          NUMERIC(12,2),
    new_salary          NUMERIC(12,2),
    change_reason       VARCHAR(255),
    approved_by         VARCHAR(150),
    changed_at          TIMESTAMP DEFAULT NOW()
);

CREATE TABLE audit_logs (
    id                  BIGSERIAL PRIMARY KEY,
    table_name          VARCHAR(100) NOT NULL,
    operation_type      VARCHAR(20) NOT NULL,
    changed_by          VARCHAR(100),
    changed_at          TIMESTAMP DEFAULT NOW(),
    old_data            TEXT,
    new_data            TEXT
);

-- ------------------------------------------------------------
-- SECTION 4: FOREIGN KEY CONSTRAINTS (AUTOCOMMIT ALTER TABLE)
-- ------------------------------------------------------------

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments (id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES employees (id);

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES departments (id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_empproj_employee
    FOREIGN KEY (employee_id) REFERENCES employees (id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_empproj_project
    FOREIGN KEY (project_id) REFERENCES projects (id);

ALTER TABLE tasks
    ADD CONSTRAINT fk_tasks_project
    FOREIGN KEY (project_id) REFERENCES projects (id);

ALTER TABLE tasks
    ADD CONSTRAINT fk_tasks_assigned_employee
    FOREIGN KEY (assigned_to) REFERENCES employees (id);

ALTER TABLE salary_history
    ADD CONSTRAINT fk_salaryhist_employee
    FOREIGN KEY (employee_id) REFERENCES employees (id);

-- ------------------------------------------------------------
-- SECTION 5: PERMISSION MANAGEMENT
-- ------------------------------------------------------------

GRANT CONNECT ON DATABASE postgres TO hr_admin_role, hr_readonly_role, app_service_role, audit_service_role;

GRANT ALL PRIVILEGES ON TABLE departments TO hr_admin_role;
GRANT ALL PRIVILEGES ON TABLE employees TO hr_admin_role;
GRANT ALL PRIVILEGES ON TABLE projects TO hr_admin_role;
GRANT ALL PRIVILEGES ON TABLE employee_projects TO hr_admin_role;
GRANT ALL PRIVILEGES ON TABLE tasks TO hr_admin_role;
GRANT ALL PRIVILEGES ON TABLE salary_history TO hr_admin_role;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO hr_admin_role;

GRANT SELECT ON TABLE departments TO hr_readonly_role;
GRANT SELECT ON TABLE employees TO hr_readonly_role;
GRANT SELECT ON TABLE projects TO hr_readonly_role;
GRANT SELECT ON TABLE employee_projects TO hr_readonly_role;
GRANT SELECT ON TABLE tasks TO hr_readonly_role;
GRANT SELECT ON TABLE salary_history TO hr_readonly_role;

GRANT SELECT, INSERT, UPDATE ON TABLE employees TO app_service_role;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO app_service_role;
GRANT SELECT, INSERT, UPDATE ON TABLE employee_projects TO app_service_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO app_service_role;
GRANT SELECT ON TABLE departments TO app_service_role;

GRANT SELECT, INSERT ON TABLE audit_logs TO audit_service_role;
GRANT SELECT ON TABLE employees TO audit_service_role;
GRANT SELECT ON TABLE projects TO audit_service_role;
GRANT SELECT ON TABLE salary_history TO audit_service_role;

GRANT USAGE, SELECT ON SEQUENCE departments_id_seq TO hr_admin_role, app_service_role;
GRANT USAGE, SELECT ON SEQUENCE employees_id_seq TO hr_admin_role, app_service_role;
GRANT USAGE, SELECT ON SEQUENCE projects_id_seq TO hr_admin_role, app_service_role;
GRANT USAGE, SELECT ON SEQUENCE employee_projects_id_seq TO hr_admin_role, app_service_role;
GRANT USAGE, SELECT ON SEQUENCE tasks_id_seq TO hr_admin_role, app_service_role;
GRANT USAGE, SELECT ON SEQUENCE salary_history_id_seq TO hr_admin_role, audit_service_role;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_id_seq TO hr_admin_role, audit_service_role;

REVOKE ALL PRIVILEGES ON TABLE salary_history FROM app_service_role;
REVOKE ALL PRIVILEGES ON TABLE audit_logs FROM hr_readonly_role;