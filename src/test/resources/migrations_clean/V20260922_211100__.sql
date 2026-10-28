-- ============================================================
-- MIGRATION: HR & PROJECT MANAGEMENT SCHEMA
-- Creates roles, tables, indexes and grants permissions
-- ============================================================

-- ------------------------------------------------------------
-- 1. ROLES / USERS
-- ------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin;
CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readwrite;
CREATE ROLE app_readwrite WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS auditor;
CREATE ROLE auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- 2. DROP EXISTING TABLES (in dependency order)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS employee_projects CASCADE;
DROP TABLE IF EXISTS salary_history CASCADE;
DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

-- ------------------------------------------------------------
-- 3. TABLE: departments
-- ------------------------------------------------------------
CREATE TABLE departments (
    department_id     SERIAL PRIMARY KEY,
    department_name   VARCHAR(150) NOT NULL UNIQUE,
    location          VARCHAR(255),
    budget_limit      NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (budget_limit >= 0),
    created_at        TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at        TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- 4. TABLE: employees
-- ------------------------------------------------------------
CREATE TABLE employees (
    employee_id       SERIAL PRIMARY KEY,
    first_name        VARCHAR(100) NOT NULL,
    last_name         VARCHAR(100) NOT NULL,
    email             VARCHAR(255) NOT NULL UNIQUE,
    phone_number      VARCHAR(50),
    hire_date         DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title         VARCHAR(150),
    salary            NUMERIC(12,2) NOT NULL DEFAULT 0.00 CHECK (salary >= 0),
    department_id     INTEGER,
    manager_id        INTEGER,
    is_active         BOOLEAN NOT NULL DEFAULT TRUE,
    created_at        TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employees_department FOREIGN KEY (department_id)
        REFERENCES departments (department_id) ON DELETE CASCADE,
    CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id)
        REFERENCES employees (employee_id) ON DELETE CASCADE
);

-- ------------------------------------------------------------
-- 5. TABLE: projects
-- ------------------------------------------------------------
CREATE TABLE projects (
    project_id        SERIAL PRIMARY KEY,
    project_name      VARCHAR(200) NOT NULL,
    description       TEXT,
    start_date        DATE NOT NULL,
    end_date          DATE,
    budget            NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (budget >= 0),
    department_id     INTEGER,
    status            VARCHAR(30) NOT NULL DEFAULT 'planned',
    created_at        TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_projects_department FOREIGN KEY (department_id)
        REFERENCES departments (department_id) ON DELETE CASCADE,
    CONSTRAINT chk_projects_dates CHECK (end_date IS NULL OR end_date >= start_date)
);

-- ------------------------------------------------------------
-- 6. TABLE: employee_projects (many-to-many)
-- ------------------------------------------------------------
CREATE TABLE employee_projects (
    employee_id       INTEGER NOT NULL,
    project_id        INTEGER NOT NULL,
    project_role      VARCHAR(100) NOT NULL DEFAULT 'contributor',
    assigned_date      DATE NOT NULL DEFAULT CURRENT_DATE,
    hours_allocated   NUMERIC(6,2) DEFAULT 0.00 CHECK (hours_allocated >= 0),
    CONSTRAINT pk_employee_projects PRIMARY KEY (employee_id, project_id),
    CONSTRAINT fk_ep_employee FOREIGN KEY (employee_id)
        REFERENCES employees (employee_id) ON DELETE CASCADE,
    CONSTRAINT fk_ep_project FOREIGN KEY (project_id)
        REFERENCES projects (project_id) ON DELETE CASCADE
);

-- ------------------------------------------------------------
-- 7. TABLE: salary_history
-- ------------------------------------------------------------
CREATE TABLE salary_history (
    history_id        BIGSERIAL PRIMARY KEY,
    employee_id        INTEGER NOT NULL,
    old_salary        NUMERIC(12,2) NOT NULL,
    new_salary        NUMERIC(12,2) NOT NULL,
    changed_at        TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    changed_by        VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    CONSTRAINT fk_salary_history_employee FOREIGN KEY (employee_id)
        REFERENCES employees (employee_id) ON DELETE CASCADE
);

-- ------------------------------------------------------------
-- 8. TABLE: audit_log
-- ------------------------------------------------------------
CREATE TABLE audit_log (
    log_id            BIGSERIAL PRIMARY KEY,
    table_name        VARCHAR(100) NOT NULL,
    operation         VARCHAR(20) NOT NULL,
    changed_by        VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at        TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data          TEXT,
    new_data          TEXT
);

-- ------------------------------------------------------------
-- 9. INDEXES
-- ------------------------------------------------------------
CREATE INDEX idx_employees_department_id ON employees (department_id);
CREATE INDEX idx_employees_manager_id ON employees (manager_id);
CREATE INDEX idx_employees_email ON employees (email);
CREATE INDEX idx_projects_department_id ON projects (department_id);
CREATE INDEX idx_projects_status ON projects (status);
CREATE INDEX idx_employee_projects_project_id ON employee_projects (project_id);
CREATE INDEX idx_employee_projects_employee_id ON employee_projects (employee_id);
CREATE INDEX idx_salary_history_employee_id ON salary_history (employee_id);
CREATE INDEX idx_audit_log_table_name ON audit_log (table_name);
CREATE INDEX idx_audit_log_changed_at ON audit_log (changed_at);

-- ------------------------------------------------------------
-- 10. PERMISSIONS
-- ------------------------------------------------------------
GRANT USAGE ON SCHEMA public TO hr_admin, app_readonly, app_readwrite, auditor;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO hr_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO hr_admin;

GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON employee_projects TO app_readonly;
GRANT SELECT ON salary_history TO app_readonly;
GRANT SELECT ON audit_log TO app_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON salary_history TO app_readwrite;
GRANT SELECT, INSERT ON audit_log TO app_readwrite;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite;

REVOKE ALL PRIVILEGES ON audit_log FROM auditor;
GRANT SELECT ON audit_log TO auditor;
GRANT SELECT ON salary_history TO auditor;
GRANT SELECT ON employees TO auditor;

REVOKE ALL PRIVILEGES ON departments FROM auditor;
REVOKE ALL PRIVILEGES ON projects FROM auditor;
REVOKE ALL PRIVILEGES ON employee_projects FROM auditor;