-- ============================================================
-- Complex Migration Script: Corporate Management System
-- Creates database roles, tables, constraints, and permissions
-- ============================================================

-- ------------------------------------------------------------
-- SECTION 1: DROP EXISTING ROLES (IF EXISTS) AND RECREATE THEM
-- ------------------------------------------------------------

DROP ROLE IF EXISTS app_admin_user;
CREATE ROLE app_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER CREATEDB CREATEROLE;

DROP ROLE IF EXISTS app_readonly_user;
CREATE ROLE app_readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readwrite_user;
CREATE ROLE app_readwrite_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_reporting_user;
CREATE ROLE app_reporting_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_hr_manager_user;
CREATE ROLE app_hr_manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- SECTION 2: DROP EXISTING TABLES (IF EXISTS), RESPECTING FK ORDER
-- ------------------------------------------------------------

DROP TABLE IF EXISTS task_assignments CASCADE;
DROP TABLE IF EXISTS project_tasks CASCADE;
DROP TABLE IF EXISTS project_members CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS employee_salaries CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS company_locations CASCADE;

-- ------------------------------------------------------------
-- SECTION 3: CREATE TABLE - departments
-- ------------------------------------------------------------

CREATE TABLE departments (
    department_id            BIGSERIAL PRIMARY KEY,
    department_name          VARCHAR(150) NOT NULL UNIQUE,
    department_code          VARCHAR(20) NOT NULL UNIQUE,
    department_description   TEXT,
    is_active_department     BOOLEAN NOT NULL DEFAULT TRUE,
    created_at_timestamp      TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at_timestamp      TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- SECTION 4: CREATE TABLE - company_locations
-- ------------------------------------------------------------

CREATE TABLE company_locations (
    location_id              BIGSERIAL PRIMARY KEY,
    location_name             VARCHAR(150) NOT NULL,
    street_address_line_one   VARCHAR(255) NOT NULL,
    street_address_line_two   VARCHAR(255),
    city_name                 VARCHAR(100) NOT NULL,
    state_or_province_name    VARCHAR(100),
    postal_code                VARCHAR(20),
    country_name               VARCHAR(100) NOT NULL,
    is_headquarters_location   BOOLEAN NOT NULL DEFAULT FALSE,
    created_at_timestamp        TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- SECTION 5: CREATE TABLE - employees
-- ------------------------------------------------------------

CREATE TABLE employees (
    employee_id                  BIGSERIAL PRIMARY KEY,
    employee_first_name          VARCHAR(100) NOT NULL,
    employee_last_name           VARCHAR(100) NOT NULL,
    employee_email_address       VARCHAR(255) NOT NULL UNIQUE,
    employee_phone_number         VARCHAR(30),
    department_id                 BIGINT REFERENCES departments(department_id) ON DELETE RESTRICT,
    location_id                    BIGINT REFERENCES company_locations(location_id) ON DELETE RESTRICT,
    manager_employee_id            BIGINT REFERENCES employees(employee_id) ON DELETE RESTRICT,
    hire_date_value                 DATE NOT NULL DEFAULT CURRENT_DATE,
    employment_status_description   VARCHAR(50) NOT NULL DEFAULT 'ACTIVE',
    created_at_timestamp              TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at_timestamp              TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_employment_status_valid_values CHECK (employment_status_description IN ('ACTIVE', 'INACTIVE', 'TERMINATED', 'ON_LEAVE'))
);

-- ------------------------------------------------------------
-- SECTION 6: CREATE TABLE - employee_salaries
-- ------------------------------------------------------------

CREATE TABLE employee_salaries (
    salary_record_id              BIGSERIAL PRIMARY KEY,
    employee_id                    BIGINT NOT NULL REFERENCES employees(employee_id) ON DELETE CASCADE,
    base_salary_amount              NUMERIC(14, 2) NOT NULL CHECK (base_salary_amount >= 0),
    bonus_amount_value                NUMERIC(14, 2) NOT NULL DEFAULT 0 CHECK (bonus_amount_value >= 0),
    currency_code_value                VARCHAR(3) NOT NULL DEFAULT 'USD',
    effective_start_date                DATE NOT NULL,
    effective_end_date                  DATE,
    created_at_timestamp                  TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_salary_date_range_valid CHECK (effective_end_date IS NULL OR effective_end_date > effective_start_date)
);

-- ------------------------------------------------------------
-- SECTION 7: CREATE TABLE - projects
-- ------------------------------------------------------------

CREATE TABLE projects (
    project_id                     BIGSERIAL PRIMARY KEY,
    project_name                    VARCHAR(200) NOT NULL,
    project_description_text         TEXT,
    project_owner_employee_id         BIGINT REFERENCES employees(employee_id) ON DELETE RESTRICT,
    project_start_date                 DATE NOT NULL,
    project_end_date                   DATE,
    project_status_description          VARCHAR(50) NOT NULL DEFAULT 'PLANNED',
    project_budget_amount                NUMERIC(16, 2) DEFAULT 0,
    created_at_timestamp                   TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at_timestamp                   TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_project_status_valid_values CHECK (project_status_description IN ('PLANNED', 'IN_PROGRESS', 'COMPLETED', 'CANCELLED', 'ON_HOLD'))
);

-- ------------------------------------------------------------
-- SECTION 8: CREATE TABLE - project_members
-- ------------------------------------------------------------

CREATE TABLE project_members (
    project_member_id                BIGSERIAL PRIMARY KEY,
    project_id                        BIGINT NOT NULL REFERENCES projects(project_id) ON DELETE CASCADE,
    employee_id                        BIGINT NOT NULL REFERENCES employees(employee_id) ON DELETE CASCADE,
    member_role_description             VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    joined_project_at_date               DATE NOT NULL DEFAULT CURRENT_DATE,
    left_project_at_date                 DATE,
    CONSTRAINT uq_project_employee_membership UNIQUE (project_id, employee_id)
);

-- ------------------------------------------------------------
-- SECTION 9: CREATE TABLE - project_tasks
-- ------------------------------------------------------------

CREATE TABLE project_tasks (
    task_id                          BIGSERIAL PRIMARY KEY,
    project_id                        BIGINT NOT NULL REFERENCES projects(project_id) ON DELETE CASCADE,
    task_title_value                   VARCHAR(255) NOT NULL,
    task_description_text               TEXT,
    task_priority_level                  SMALLINT NOT NULL DEFAULT 3 CHECK (task_priority_level BETWEEN 1 AND 5),
    task_status_description               VARCHAR(50) NOT NULL DEFAULT 'OPEN',
    due_date_value                         DATE,
    created_at_timestamp                    TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at_timestamp                    TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_task_status_valid_values CHECK (task_status_description IN ('OPEN', 'IN_PROGRESS', 'BLOCKED', 'COMPLETED', 'CANCELLED'))
);

-- ------------------------------------------------------------
-- SECTION 10: CREATE TABLE - task_assignments
-- ------------------------------------------------------------

CREATE TABLE task_assignments (
    task_assignment_id                BIGSERIAL PRIMARY KEY,
    task_id                             BIGINT NOT NULL REFERENCES project_tasks(task_id) ON DELETE CASCADE,
    employee_id                          BIGINT NOT NULL REFERENCES employees(employee_id) ON DELETE CASCADE,
    assigned_at_timestamp                  TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    completed_at_timestamp                  TIMESTAMP WITHOUT TIME ZONE,
    CONSTRAINT uq_task_employee_assignment UNIQUE (task_id, employee_id)
);

-- ------------------------------------------------------------
-- SECTION 11: CREATE TABLE - audit_log
-- ------------------------------------------------------------

CREATE TABLE audit_log (
    audit_log_id                       BIGSERIAL PRIMARY KEY,
    affected_table_name                  VARCHAR(150) NOT NULL,
    affected_record_id_value               BIGINT,
    performed_action_description            VARCHAR(50) NOT NULL,
    performed_by_username                    VARCHAR(150),
    action_details_text                        TEXT,
    action_performed_at_timestamp               TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- SECTION 12: CREATE INDEXES FOR PERFORMANCE OPTIMIZATION
-- ------------------------------------------------------------

CREATE INDEX idx_employees_department_id_column ON employees (department_id);
CREATE INDEX idx_employees_location_id_column ON employees (location_id);
CREATE INDEX idx_employees_manager_employee_id_column ON employees (manager_employee_id);
CREATE INDEX idx_projects_owner_employee_id_column ON projects (project_owner_employee_id);
CREATE INDEX idx_project_tasks_project_id_column ON project_tasks (project_id);
CREATE INDEX idx_task_assignments_task_id_column ON task_assignments (task_id);
CREATE INDEX idx_task_assignments_employee_id_column ON task_assignments (employee_id);
CREATE INDEX idx_audit_log_affected_table_name_column ON audit_log (affected_table_name);

-- ------------------------------------------------------------
-- SECTION 13: ADD EXTRA COLUMNS VIA ALTER TABLE (AUTO COMMIT)
-- ------------------------------------------------------------

ALTER TABLE employees ADD COLUMN IF NOT EXISTS employee_notes_text TEXT;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_risk_level_description VARCHAR(50) DEFAULT 'LOW';

ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_estimated_hours_value NUMERIC(8,2) DEFAULT 0;

-- ------------------------------------------------------------
-- SECTION 14: GRANT SCHEMA USAGE PERMISSIONS TO ALL ROLES
-- ------------------------------------------------------------

GRANT USAGE ON SCHEMA public TO app_readonly_user;
GRANT USAGE ON SCHEMA public TO app_readwrite_user;
GRANT USAGE ON SCHEMA public TO app_reporting_user;
GRANT USAGE ON SCHEMA public TO app_hr_manager_user;

-- ------------------------------------------------------------
-- SECTION 15: GRANT READ-ONLY PERMISSIONS TO REPORTING/READONLY ROLES
-- ------------------------------------------------------------

GRANT SELECT ON departments, company_locations, employees, employee_salaries, projects, project_members, project_tasks, task_assignments, audit_log TO app_readonly_user;

GRANT SELECT ON departments, company_locations, employees, projects, project_members, project_tasks, task_assignments TO app_reporting_user;

-- ------------------------------------------------------------
-- SECTION 16: GRANT READ-WRITE PERMISSIONS TO READWRITE ROLE
-- ------------------------------------------------------------

GRANT SELECT, INSERT, UPDATE, DELETE ON departments, company_locations, employees, projects, project_members, project_tasks, task_assignments TO app_readwrite_user;

GRANT SELECT, INSERT ON audit_log TO app_readwrite_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite_user;

-- ------------------------------------------------------------
-- SECTION 17: GRANT SPECIALIZED PERMISSIONS TO HR MANAGER ROLE
-- ------------------------------------------------------------

GRANT SELECT, INSERT, UPDATE, DELETE ON employees, employee_salaries, departments TO app_hr_manager_user;

GRANT SELECT ON company_locations, projects, project_members TO app_hr_manager_user;

GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO app_hr_manager_user;
GRANT USAGE, SELECT ON SEQUENCE employee_salaries_salary_record_id_seq TO app_hr_manager_user;
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO app_hr_manager_user;

-- ------------------------------------------------------------
-- SECTION 18: REVOKE UNWANTED PUBLIC PERMISSIONS FOR SECURITY
-- ------------------------------------------------------------

REVOKE ALL ON departments, company_locations, employees, employee_salaries, projects, project_members, project_tasks, task_assignments, audit_log FROM PUBLIC;

-- ------------------------------------------------------------
-- SECTION 19: FINAL COMMENTS FOR DOCUMENTATION PURPOSES
-- ------------------------------------------------------------

COMMENT ON TABLE departments IS 'Stores organizational department information';
COMMENT ON TABLE employees IS 'Stores employee master data records';
COMMENT ON TABLE projects IS 'Stores project management data records';
COMMENT ON TABLE audit_log IS 'Stores audit trail for all critical data changes';