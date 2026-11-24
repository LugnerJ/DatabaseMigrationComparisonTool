-- ============================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates schema, tables, users and manages permissions
-- Compatible with PostgreSQL 16
-- ============================================================

-- ------------------------------------------------------------
-- STEP 1: Clean up existing objects (tables) to allow re-run
-- ------------------------------------------------------------
DROP TABLE IF EXISTS employee_projects CASCADE;
DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS company_settings CASCADE;

-- ------------------------------------------------------------
-- STEP 2: Clean up existing roles/users to allow re-run
-- NOTE: DROP OWNED BY was removed because it errors out when
-- the role does not yet exist (first run scenario). DROP ROLE
-- IF EXISTS is sufficient for a clean re-run since the tables
-- these roles could have owned were already dropped above.
-- ------------------------------------------------------------
DROP ROLE IF EXISTS app_admin_user;
DROP ROLE IF EXISTS app_readwrite_user;
DROP ROLE IF EXISTS app_readonly_user;

-- ------------------------------------------------------------
-- STEP 3: Create roles/users with specified secure password
-- ------------------------------------------------------------
CREATE ROLE app_admin_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER CREATEDB CREATEROLE;

CREATE ROLE app_readwrite_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

CREATE ROLE app_readonly_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

-- ------------------------------------------------------------
-- STEP 4: Create core business tables
-- ------------------------------------------------------------

CREATE TABLE departments (
    department_id            BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    department_name          VARCHAR(150) NOT NULL,
    department_code          VARCHAR(20) NOT NULL UNIQUE,
    department_budget        NUMERIC(14,2) DEFAULT 0.00,
    department_created_at    TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    department_updated_at    TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    department_is_active     BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id              BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    employee_first_name      VARCHAR(100) NOT NULL,
    employee_last_name       VARCHAR(100) NOT NULL,
    employee_email           VARCHAR(255) NOT NULL UNIQUE,
    employee_phone_number    VARCHAR(30),
    employee_hire_date       DATE NOT NULL DEFAULT CURRENT_DATE,
    employee_salary          NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    employee_department_id   BIGINT,
    employee_manager_id      BIGINT,
    employee_is_active       BOOLEAN DEFAULT TRUE,
    employee_created_at      TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id               BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    project_name             VARCHAR(200) NOT NULL,
    project_description      TEXT,
    project_start_date       DATE NOT NULL DEFAULT CURRENT_DATE,
    project_end_date         DATE,
    project_budget           NUMERIC(14,2) DEFAULT 0.00,
    project_department_id    BIGINT,
    project_status           VARCHAR(50) DEFAULT 'PLANNED',
    project_created_at       TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_project_id      BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    employee_project_employee_id BIGINT NOT NULL,
    employee_project_project_id  BIGINT NOT NULL,
    employee_project_role_name   VARCHAR(100) DEFAULT 'CONTRIBUTOR',
    employee_project_hours_logged NUMERIC(8,2) DEFAULT 0.00,
    employee_project_assigned_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_log (
    audit_log_id              BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    audit_log_table_name      VARCHAR(100) NOT NULL,
    audit_log_operation       VARCHAR(20) NOT NULL,
    audit_log_record_id       BIGINT,
    audit_log_changed_by      VARCHAR(150),
    audit_log_changed_at      TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    audit_log_old_value       TEXT,
    audit_log_new_value       TEXT
);

CREATE TABLE company_settings (
    company_setting_id        BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    company_setting_key       VARCHAR(150) NOT NULL UNIQUE,
    company_setting_value     TEXT,
    company_setting_updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 5: Add foreign key relationships via ALTER TABLE
-- ------------------------------------------------------------

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (employee_department_id)
    REFERENCES departments (department_id)
    ON DELETE CASCADE;

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (employee_manager_id)
    REFERENCES employees (employee_id)
    ON DELETE CASCADE;

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (project_department_id)
    REFERENCES departments (department_id)
    ON DELETE CASCADE;

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_employee_projects_employee
    FOREIGN KEY (employee_project_employee_id)
    REFERENCES employees (employee_id)
    ON DELETE CASCADE;

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_employee_projects_project
    FOREIGN KEY (employee_project_project_id)
    REFERENCES projects (project_id)
    ON DELETE CASCADE;

ALTER TABLE employee_projects
    ADD CONSTRAINT uq_employee_project_pair
    UNIQUE (employee_project_employee_id, employee_project_project_id);

-- ------------------------------------------------------------
-- STEP 6: Grant schema-level privileges
-- ------------------------------------------------------------

GRANT ALL PRIVILEGES ON SCHEMA public TO app_admin_user;
GRANT USAGE ON SCHEMA public TO app_readwrite_user;
GRANT USAGE ON SCHEMA public TO app_readonly_user;

-- ------------------------------------------------------------
-- STEP 7: Grant table-level privileges
-- ------------------------------------------------------------

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO app_readwrite_user;
GRANT SELECT, INSERT ON audit_log TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE ON company_settings TO app_readwrite_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite_user;

GRANT SELECT ON departments TO app_readonly_user;
GRANT SELECT ON employees TO app_readonly_user;
GRANT SELECT ON projects TO app_readonly_user;
GRANT SELECT ON employee_projects TO app_readonly_user;
GRANT SELECT ON audit_log TO app_readonly_user;
GRANT SELECT ON company_settings TO app_readonly_user;

-- ------------------------------------------------------------
-- STEP 8: Revoke unnecessary public privileges for hardening
-- ------------------------------------------------------------

REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON projects FROM PUBLIC;
REVOKE ALL ON employee_projects FROM PUBLIC;
REVOKE ALL ON audit_log FROM PUBLIC;
REVOKE ALL ON company_settings FROM PUBLIC;

-- ------------------------------------------------------------
-- STEP 9: Seed baseline configuration data
-- ------------------------------------------------------------

INSERT INTO company_settings (company_setting_key, company_setting_value)
VALUES
    ('default_currency', 'USD'),
    ('fiscal_year_start', '01-01'),
    ('max_project_budget', '1000000.00'),
    ('company_timezone', 'UTC');

INSERT INTO departments (department_name, department_code, department_budget)
VALUES
    ('Engineering', 'ENG-001', 500000.00),
    ('Human Resources', 'HR-001', 150000.00),
    ('Finance', 'FIN-001', 250000.00),
    ('Marketing', 'MKT-001', 200000.00);