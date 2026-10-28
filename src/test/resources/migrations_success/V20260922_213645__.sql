-- ============================================================
-- COMPLEX MIGRATION SCRIPT: CORPORATE MANAGEMENT SYSTEM
-- ============================================================

-- ------------------------------------------------------------
-- STEP 1: DROP EXISTING TABLES (IN DEPENDENCY-SAFE ORDER)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- ------------------------------------------------------------
-- STEP 2: CREATE CORE TABLE - DEPARTMENTS
-- ------------------------------------------------------------
CREATE TABLE departments (
    department_id       SERIAL PRIMARY KEY,
    department_name     VARCHAR(150) NOT NULL UNIQUE,
    location            VARCHAR(200),
    cost_center_code    VARCHAR(50),
    created_at          TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at          TIMESTAMP NOT NULL DEFAULT NOW()
);

-- ------------------------------------------------------------
-- STEP 3: CREATE CORE TABLE - EMPLOYEES
-- ------------------------------------------------------------
CREATE TABLE employees (
    employee_id         SERIAL PRIMARY KEY,
    first_name          VARCHAR(100) NOT NULL,
    last_name           VARCHAR(100) NOT NULL,
    email               VARCHAR(150) NOT NULL UNIQUE,
    phone_number        VARCHAR(30),
    hire_date           DATE NOT NULL DEFAULT CURRENT_DATE,
    department_id       INTEGER,
    manager_id          INTEGER,
    job_title           VARCHAR(100),
    employment_status   VARCHAR(30) NOT NULL DEFAULT 'active',
    is_active           BOOLEAN NOT NULL DEFAULT TRUE,
    created_at          TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at          TIMESTAMP NOT NULL DEFAULT NOW()
);

-- ------------------------------------------------------------
-- STEP 4: CREATE TABLE - SALARIES
-- ------------------------------------------------------------
CREATE TABLE salaries (
    salary_id           SERIAL PRIMARY KEY,
    employee_id         INTEGER NOT NULL,
    base_salary         NUMERIC(12,2) NOT NULL,
    bonus               NUMERIC(12,2) NOT NULL DEFAULT 0,
    currency            VARCHAR(10) NOT NULL DEFAULT 'USD',
    effective_date      DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date            DATE,
    created_at          TIMESTAMP NOT NULL DEFAULT NOW()
);

-- ------------------------------------------------------------
-- STEP 5: CREATE TABLE - PROJECTS
-- ------------------------------------------------------------
CREATE TABLE projects (
    project_id          SERIAL PRIMARY KEY,
    project_name        VARCHAR(200) NOT NULL,
    department_id       INTEGER,
    start_date          DATE,
    end_date            DATE,
    budget              NUMERIC(14,2) DEFAULT 0,
    status              VARCHAR(50) NOT NULL DEFAULT 'planned',
    created_at          TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at          TIMESTAMP NOT NULL DEFAULT NOW()
);

-- ------------------------------------------------------------
-- STEP 6: CREATE TABLE - EMPLOYEE_PROJECTS (MANY-TO-MANY)
-- ------------------------------------------------------------
CREATE TABLE employee_projects (
    assignment_id        SERIAL PRIMARY KEY,
    employee_id          INTEGER NOT NULL,
    project_id           INTEGER NOT NULL,
    role_in_project       VARCHAR(100),
    allocation_percentage NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    assigned_at           TIMESTAMP NOT NULL DEFAULT NOW(),
    removed_at            TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 7: CREATE TABLE - TASKS
-- ------------------------------------------------------------
CREATE TABLE tasks (
    task_id             SERIAL PRIMARY KEY,
    project_id          INTEGER NOT NULL,
    assigned_to         INTEGER,
    task_title          VARCHAR(200) NOT NULL,
    task_description    TEXT,
    priority            VARCHAR(20) NOT NULL DEFAULT 'medium',
    status              VARCHAR(30) NOT NULL DEFAULT 'open',
    due_date            DATE,
    created_at          TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at          TIMESTAMP NOT NULL DEFAULT NOW()
);

-- ------------------------------------------------------------
-- STEP 8: CREATE TABLE - AUDIT_LOGS
-- ------------------------------------------------------------
CREATE TABLE audit_logs (
    log_id              BIGSERIAL PRIMARY KEY,
    table_name          VARCHAR(100) NOT NULL,
    operation           VARCHAR(20) NOT NULL,
    changed_by           VARCHAR(100),
    changed_at            TIMESTAMP NOT NULL DEFAULT NOW(),
    old_data              TEXT,
    new_data              TEXT
);

-- ------------------------------------------------------------
-- STEP 9: ADD FOREIGN KEY CONSTRAINTS (AUTOCOMMIT ALTER TABLE)
-- ------------------------------------------------------------
ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES employees (employee_id);

ALTER TABLE salaries
    ADD CONSTRAINT fk_salaries_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_empproj_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_empproj_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

ALTER TABLE tasks
    ADD CONSTRAINT fk_tasks_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

ALTER TABLE tasks
    ADD CONSTRAINT fk_tasks_employee
    FOREIGN KEY (assigned_to) REFERENCES employees (employee_id);

-- ------------------------------------------------------------
-- STEP 10: DROP EXISTING ROLES IF THEY ALREADY EXIST
-- ------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin;
DROP ROLE IF EXISTS project_manager;
DROP ROLE IF EXISTS read_only_user;
DROP ROLE IF EXISTS app_service;

-- ------------------------------------------------------------
-- STEP 11: CREATE ROLES / USERS WITH SPECIFIED PASSWORD
-- ------------------------------------------------------------
CREATE ROLE hr_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE project_manager LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE read_only_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_service LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- STEP 12: GRANT SCHEMA-LEVEL USAGE PERMISSIONS
-- ------------------------------------------------------------
GRANT USAGE ON SCHEMA public TO hr_admin;
GRANT USAGE ON SCHEMA public TO project_manager;
GRANT USAGE ON SCHEMA public TO read_only_user;
GRANT USAGE ON SCHEMA public TO app_service;

-- ------------------------------------------------------------
-- STEP 13: GRANT TABLE-LEVEL PERMISSIONS - HR_ADMIN
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON salaries TO hr_admin;
GRANT SELECT ON projects TO hr_admin;
GRANT SELECT ON audit_logs TO hr_admin;

-- ------------------------------------------------------------
-- STEP 14: GRANT TABLE-LEVEL PERMISSIONS - PROJECT_MANAGER
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT ON employees TO project_manager;
GRANT SELECT ON departments TO project_manager;

-- ------------------------------------------------------------
-- STEP 15: GRANT TABLE-LEVEL PERMISSIONS - READ_ONLY_USER
-- ------------------------------------------------------------
GRANT SELECT ON departments TO read_only_user;
GRANT SELECT ON employees TO read_only_user;
GRANT SELECT ON salaries TO read_only_user;
GRANT SELECT ON projects TO read_only_user;
GRANT SELECT ON employee_projects TO read_only_user;
GRANT SELECT ON tasks TO read_only_user;
GRANT SELECT ON audit_logs TO read_only_user;

-- ------------------------------------------------------------
-- STEP 16: GRANT TABLE-LEVEL PERMISSIONS - APP_SERVICE
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON salaries TO app_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO app_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_service;
GRANT SELECT, INSERT ON audit_logs TO app_service;

-- ------------------------------------------------------------
-- STEP 17: RESTRICT SENSITIVE DELETE ACCESS FOR APP_SERVICE
-- ------------------------------------------------------------
REVOKE DELETE ON salaries FROM app_service;

-- ------------------------------------------------------------
-- STEP 18: GRANT SEQUENCE PERMISSIONS FOR SERIAL COLUMNS
-- ------------------------------------------------------------
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO project_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_service;

-- ------------------------------------------------------------
-- STEP 19: FINAL VERIFICATION-ORIENTED GRANTS FOR READ_ONLY_USER
-- ------------------------------------------------------------
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO read_only_user;