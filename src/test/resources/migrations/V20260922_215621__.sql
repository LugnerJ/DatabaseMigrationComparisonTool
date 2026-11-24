-- ============================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates roles, tables, relationships, and permission grants
-- Idempotent: drops existing entities before creating them again
-- ============================================================

-- ------------------------------------------------------------
-- 1. DROP EXISTING ROLES IF THEY EXIST (idempotency)
-- ------------------------------------------------------------
DROP ROLE IF EXISTS app_admin_role;
DROP ROLE IF EXISTS app_readwrite_role;
DROP ROLE IF EXISTS app_readonly_role;
DROP ROLE IF EXISTS app_service_role;

-- ------------------------------------------------------------
-- 2. CREATE ROLES WITH SPECIFIED PASSWORD
-- ------------------------------------------------------------
CREATE ROLE app_admin_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;
CREATE ROLE app_readwrite_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readonly_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_service_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- 3. DROP EXISTING TABLES IF THEY EXIST (in dependency order)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS task_comments CASCADE;
DROP TABLE IF EXISTS tasks CASCADE;
DROP TABLE IF EXISTS employee_projects CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS employee_audit_log CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS company_locations CASCADE;

-- ------------------------------------------------------------
-- 4. CREATE TABLE: company_locations
-- ------------------------------------------------------------
CREATE TABLE company_locations (
    location_id            BIGSERIAL PRIMARY KEY,
    location_name          VARCHAR(150) NOT NULL,
    address_line_one        VARCHAR(255) NOT NULL,
    address_line_two        VARCHAR(255),
    city_name               VARCHAR(100) NOT NULL,
    state_or_province       VARCHAR(100),
    postal_code              VARCHAR(20),
    country_name            VARCHAR(100) NOT NULL,
    is_headquarters          BOOLEAN NOT NULL DEFAULT FALSE,
    created_at_timestamp      TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at_timestamp      TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- 5. CREATE TABLE: departments
-- ------------------------------------------------------------
CREATE TABLE departments (
    department_id            BIGSERIAL PRIMARY KEY,
    department_name           VARCHAR(150) NOT NULL UNIQUE,
    department_description     TEXT,
    location_id               BIGINT,
    annual_budget_amount        NUMERIC(16, 2) NOT NULL DEFAULT 0.00,
    is_active_department        BOOLEAN NOT NULL DEFAULT TRUE,
    created_at_timestamp        TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at_timestamp        TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- 6. CREATE TABLE: employees
-- ------------------------------------------------------------
CREATE TABLE employees (
    employee_id                BIGSERIAL PRIMARY KEY,
    first_name_value             VARCHAR(100) NOT NULL,
    last_name_value              VARCHAR(100) NOT NULL,
    email_address_value           VARCHAR(255) NOT NULL UNIQUE,
    phone_number_value            VARCHAR(30),
    hire_date_value               DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title_value               VARCHAR(150) NOT NULL,
    department_id                BIGINT,
    manager_employee_id            BIGINT,
    annual_salary_amount            NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    employment_status_value          VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',
    created_at_timestamp             TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at_timestamp             TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- 7. CREATE TABLE: employee_audit_log
-- ------------------------------------------------------------
CREATE TABLE employee_audit_log (
    audit_log_id                BIGSERIAL PRIMARY KEY,
    employee_id                 BIGINT NOT NULL,
    changed_field_name             VARCHAR(150) NOT NULL,
    old_value_text                TEXT,
    new_value_text                TEXT,
    changed_by_user_name            VARCHAR(150) NOT NULL DEFAULT CURRENT_USER,
    changed_at_timestamp             TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- 8. CREATE TABLE: projects
-- ------------------------------------------------------------
CREATE TABLE projects (
    project_id                  BIGSERIAL PRIMARY KEY,
    project_name_value             VARCHAR(200) NOT NULL,
    project_description_value        TEXT,
    department_id                  BIGINT,
    project_start_date               DATE NOT NULL DEFAULT CURRENT_DATE,
    project_end_date                 DATE,
    project_budget_amount             NUMERIC(16, 2) NOT NULL DEFAULT 0.00,
    project_status_value              VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    created_at_timestamp                TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at_timestamp                TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- 9. CREATE TABLE: employee_projects (many-to-many)
-- ------------------------------------------------------------
CREATE TABLE employee_projects (
    employee_project_id           BIGSERIAL PRIMARY KEY,
    employee_id                   BIGINT NOT NULL,
    project_id                    BIGINT NOT NULL,
    role_on_project_value            VARCHAR(150) NOT NULL DEFAULT 'CONTRIBUTOR',
    allocation_percentage_value        NUMERIC(5, 2) NOT NULL DEFAULT 100.00,
    assigned_at_timestamp             TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (employee_id, project_id)
);

-- ------------------------------------------------------------
-- 10. CREATE TABLE: tasks
-- ------------------------------------------------------------
CREATE TABLE tasks (
    task_id                       BIGSERIAL PRIMARY KEY,
    project_id                    BIGINT NOT NULL,
    task_title_value                 VARCHAR(255) NOT NULL,
    task_description_value             TEXT,
    assigned_employee_id               BIGINT,
    task_priority_value                VARCHAR(20) NOT NULL DEFAULT 'MEDIUM',
    task_status_value                  VARCHAR(30) NOT NULL DEFAULT 'OPEN',
    due_date_value                     DATE,
    created_at_timestamp                 TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at_timestamp                 TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- 11. CREATE TABLE: task_comments
-- ------------------------------------------------------------
CREATE TABLE task_comments (
    task_comment_id                 BIGSERIAL PRIMARY KEY,
    task_id                         BIGINT NOT NULL,
    commenting_employee_id             BIGINT,
    comment_body_text                  TEXT NOT NULL,
    created_at_timestamp                 TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- 12. ADD FOREIGN KEY CONSTRAINTS (AUTOCOMMIT ALTER TABLE)
-- ------------------------------------------------------------
ALTER TABLE departments
    ADD CONSTRAINT fk_departments_location
    FOREIGN KEY (location_id) REFERENCES company_locations (location_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_employee_id) REFERENCES employees (employee_id);

ALTER TABLE employee_audit_log
    ADD CONSTRAINT fk_audit_log_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_employee_projects_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_employee_projects_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

ALTER TABLE tasks
    ADD CONSTRAINT fk_tasks_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

ALTER TABLE tasks
    ADD CONSTRAINT fk_tasks_assigned_employee
    FOREIGN KEY (assigned_employee_id) REFERENCES employees (employee_id);

ALTER TABLE task_comments
    ADD CONSTRAINT fk_task_comments_task
    FOREIGN KEY (task_id) REFERENCES tasks (task_id);

ALTER TABLE task_comments
    ADD CONSTRAINT fk_task_comments_employee
    FOREIGN KEY (commenting_employee_id) REFERENCES employees (employee_id);

-- ------------------------------------------------------------
-- 13. REVOKE DEFAULT PUBLIC PRIVILEGES
-- ------------------------------------------------------------
REVOKE ALL ON company_locations FROM PUBLIC;
REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON employee_audit_log FROM PUBLIC;
REVOKE ALL ON projects FROM PUBLIC;
REVOKE ALL ON employee_projects FROM PUBLIC;
REVOKE ALL ON tasks FROM PUBLIC;
REVOKE ALL ON task_comments FROM PUBLIC;

-- ------------------------------------------------------------
-- 14. GRANT PERMISSIONS TO ADMIN ROLE (FULL ACCESS)
-- ------------------------------------------------------------
GRANT ALL PRIVILEGES ON company_locations TO app_admin_role;
GRANT ALL PRIVILEGES ON departments TO app_admin_role;
GRANT ALL PRIVILEGES ON employees TO app_admin_role;
GRANT ALL PRIVILEGES ON employee_audit_log TO app_admin_role;
GRANT ALL PRIVILEGES ON projects TO app_admin_role;
GRANT ALL PRIVILEGES ON employee_projects TO app_admin_role;
GRANT ALL PRIVILEGES ON tasks TO app_admin_role;
GRANT ALL PRIVILEGES ON task_comments TO app_admin_role;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin_role;

-- ------------------------------------------------------------
-- 15. GRANT PERMISSIONS TO READWRITE ROLE
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON company_locations TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_readwrite_role;
GRANT SELECT, INSERT ON employee_audit_log TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_readwrite_role;

GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_readwrite_role;

-- ------------------------------------------------------------
-- 16. GRANT PERMISSIONS TO READONLY ROLE
-- ------------------------------------------------------------
GRANT SELECT ON company_locations TO app_readonly_role;
GRANT SELECT ON departments TO app_readonly_role;
GRANT SELECT ON employees TO app_readonly_role;
GRANT SELECT ON employee_audit_log TO app_readonly_role;
GRANT SELECT ON projects TO app_readonly_role;
GRANT SELECT ON employee_projects TO app_readonly_role;
GRANT SELECT ON tasks TO app_readonly_role;
GRANT SELECT ON task_comments TO app_readonly_role;

-- ------------------------------------------------------------
-- 17. GRANT LIMITED PERMISSIONS TO SERVICE ROLE
-- ------------------------------------------------------------
GRANT SELECT, INSERT ON tasks TO app_service_role;
GRANT SELECT, INSERT ON task_comments TO app_service_role;
GRANT SELECT ON employees TO app_service_role;
GRANT SELECT ON projects TO app_service_role;

-- ------------------------------------------------------------
-- 18. CREATE HELPFUL INDEXES FOR PERFORMANCE
-- ------------------------------------------------------------
CREATE INDEX idx_employees_department_id ON employees (department_id);
CREATE INDEX idx_employees_manager_employee_id ON employees (manager_employee_id);
CREATE INDEX idx_projects_department_id ON projects (department_id);
CREATE INDEX idx_tasks_project_id ON tasks (project_id);
CREATE INDEX idx_tasks_assigned_employee_id ON tasks (assigned_employee_id);
CREATE INDEX idx_employee_projects_employee_id ON employee_projects (employee_id);
CREATE INDEX idx_employee_projects_project_id ON employee_projects (project_id);
CREATE INDEX idx_task_comments_task_id ON task_comments (task_id);
CREATE INDEX idx_audit_log_employee_id ON employee_audit_log (employee_id);