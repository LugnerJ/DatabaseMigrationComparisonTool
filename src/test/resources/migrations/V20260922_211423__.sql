-- ============================================================
-- COMPLEX MIGRATION: Corporate HR & Project Management Schema
-- ============================================================

-- ------------------------------------------------------------
-- 1. CLEAN UP EXISTING OBJECTS (IDEMPOTENT MIGRATION)
-- ------------------------------------------------------------

DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS project_assignments_audit;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS sessions;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_settings;

DROP ROLE IF EXISTS app_admin_user;
DROP ROLE IF EXISTS app_writer_user;
DROP ROLE IF EXISTS app_readonly_user;
DROP ROLE IF EXISTS app_auditor_user;

-- ------------------------------------------------------------
-- 2. CREATE CORE TABLES
-- ------------------------------------------------------------

CREATE TABLE departments (
    department_id       BIGINT PRIMARY KEY,
    department_name     VARCHAR(150) NOT NULL,
    department_code     VARCHAR(20) NOT NULL,
    location_city        VARCHAR(100),
    location_country     VARCHAR(100),
    established_on      DATE,
    is_active            BOOLEAN DEFAULT TRUE,
    created_at           TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at           TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id          BIGINT PRIMARY KEY,
    first_name           VARCHAR(100) NOT NULL,
    last_name            VARCHAR(100) NOT NULL,
    email_address         VARCHAR(255) NOT NULL,
    phone_number          VARCHAR(30),
    hire_date             DATE NOT NULL,
    job_title             VARCHAR(150),
    salary_amount         NUMERIC(12,2),
    department_id         BIGINT,
    manager_id            BIGINT,
    is_active             BOOLEAN DEFAULT TRUE,
    created_at            TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at            TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id            BIGINT PRIMARY KEY,
    project_name          VARCHAR(200) NOT NULL,
    project_code          VARCHAR(30) NOT NULL,
    description_text       TEXT,
    start_date             DATE,
    end_date               DATE,
    budget_amount           NUMERIC(14,2),
    department_id           BIGINT,
    status_label            VARCHAR(50) DEFAULT 'PLANNED',
    created_at              TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at              TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_project_id     BIGINT PRIMARY KEY,
    employee_id              BIGINT NOT NULL,
    project_id               BIGINT NOT NULL,
    role_on_project           VARCHAR(100),
    allocation_percentage      NUMERIC(5,2),
    assigned_on                DATE DEFAULT CURRENT_DATE,
    removed_on                 DATE,
    created_at                 TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_log (
    audit_log_id             BIGINT PRIMARY KEY,
    table_name_ref            VARCHAR(100) NOT NULL,
    record_id_ref             BIGINT,
    action_type                VARCHAR(20) NOT NULL,
    changed_by_user             VARCHAR(150),
    change_description          TEXT,
    changed_at                   TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE sessions (
    session_id                BIGINT PRIMARY KEY,
    employee_id                 BIGINT,
    login_timestamp              TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    logout_timestamp              TIMESTAMP WITHOUT TIME ZONE,
    ip_address_text                VARCHAR(50),
    session_token_value             VARCHAR(255)
);

CREATE TABLE company_settings (
    setting_id                  BIGINT PRIMARY KEY,
    setting_key_name              VARCHAR(150) NOT NULL,
    setting_value_text              TEXT,
    is_encrypted                     BOOLEAN DEFAULT FALSE,
    created_at                        TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- 3. ADD FOREIGN KEY CONSTRAINTS (AUTOCOMMIT, NOT ON VIEWS)
-- ------------------------------------------------------------

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES employees (employee_id);

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_emp_projects_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_emp_projects_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

ALTER TABLE sessions
    ADD CONSTRAINT fk_sessions_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

-- ------------------------------------------------------------
-- 4. CREATE INDEXES FOR PERFORMANCE
-- ------------------------------------------------------------

CREATE INDEX idx_employees_department_id ON employees (department_id);
CREATE INDEX idx_employees_manager_id ON employees (manager_id);
CREATE INDEX idx_projects_department_id ON projects (department_id);
CREATE INDEX idx_employee_projects_employee_id ON employee_projects (employee_id);
CREATE INDEX idx_employee_projects_project_id ON employee_projects (project_id);
CREATE INDEX idx_audit_log_table_name_ref ON audit_log (table_name_ref);
CREATE INDEX idx_sessions_employee_id ON sessions (employee_id);

-- ------------------------------------------------------------
-- 5. CREATE ROLES / USERS WITH DEFINED PASSWORD
-- ------------------------------------------------------------

CREATE ROLE app_admin_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_writer_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readonly_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_auditor_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- 6. GRANT / REVOKE PERMISSIONS FOR EACH ROLE
-- ------------------------------------------------------------

REVOKE ALL ON departments, employees, projects, employee_projects, audit_log, sessions, company_settings
    FROM app_admin_user, app_writer_user, app_readonly_user, app_auditor_user;

GRANT ALL PRIVILEGES ON departments, employees, projects, employee_projects, audit_log, sessions, company_settings
    TO app_admin_user;

GRANT SELECT, INSERT, UPDATE ON departments, employees, projects, employee_projects
    TO app_writer_user;

GRANT SELECT ON departments, employees, projects, employee_projects, company_settings
    TO app_readonly_user;

GRANT SELECT ON audit_log, sessions
    TO app_auditor_user;

GRANT SELECT, INSERT ON audit_log
    TO app_writer_user;

GRANT SELECT, INSERT ON sessions
    TO app_writer_user;

-- ------------------------------------------------------------
-- 7. SEED BASE DATA FOR SETTINGS AND DEPARTMENTS
-- ------------------------------------------------------------

INSERT INTO departments (department_id, department_name, department_code, location_city, location_country, established_on, is_active)
VALUES
    (1, 'Human Resources', 'HR001', 'Berlin', 'Germany', '2005-03-15', TRUE),
    (2, 'Engineering', 'ENG001', 'Munich', 'Germany', '2001-06-01', TRUE),
    (3, 'Finance', 'FIN001', 'Frankfurt', 'Germany', '2003-09-20', TRUE),
    (4, 'Marketing', 'MKT001', 'Hamburg', 'Germany', '2010-01-10', TRUE);

INSERT INTO company_settings (setting_id, setting_key_name, setting_value_text, is_encrypted)
VALUES
    (1, 'DEFAULT_CURRENCY', 'EUR', FALSE),
    (2, 'DEFAULT_TIMEZONE', 'Europe/Berlin', FALSE),
    (3, 'PASSWORD_POLICY_MIN_LENGTH', '12', FALSE),
    (4, 'SESSION_TIMEOUT_MINUTES', '30', FALSE);

-- ------------------------------------------------------------
-- 8. SEED SAMPLE EMPLOYEES AND PROJECTS
-- ------------------------------------------------------------

INSERT INTO employees (employee_id, first_name, last_name, email_address, phone_number, hire_date, job_title, salary_amount, department_id, manager_id, is_active)
VALUES
    (1, 'Anna', 'Schmidt', 'anna.schmidt@example.com', '+49-30-1234567', '2015-04-01', 'HR Director', 85000.00, 1, NULL, TRUE),
    (2, 'Lukas', 'Meyer', 'lukas.meyer@example.com', '+49-89-2345678', '2016-07-15', 'Senior Engineer', 78000.00, 2, NULL, TRUE),
    (3, 'Sophie', 'Wagner', 'sophie.wagner@example.com', '+49-69-3456789', '2018-02-20', 'Financial Analyst', 65000.00, 3, NULL, TRUE),
    (4, 'Felix', 'Becker', 'felix.becker@example.com', '+49-40-4567890', '2019-11-05', 'Marketing Specialist', 58000.00, 4, NULL, TRUE);

INSERT INTO projects (project_id, project_name, project_code, description_text, start_date, end_date, budget_amount, department_id, status_label)
VALUES
    (1, 'Internal HR Platform Upgrade', 'PRJ-HR-001', 'Upgrade of the internal HR management system.', '2023-01-10', '2023-12-31', 150000.00, 1, 'IN_PROGRESS'),
    (2, 'Cloud Infrastructure Migration', 'PRJ-ENG-001', 'Migration of on-prem infrastructure to cloud.', '2022-05-01', '2023-06-30', 500000.00, 2, 'COMPLETED'),
    (3, 'Quarterly Financial Reporting Tool', 'PRJ-FIN-001', 'Automated financial reporting solution.', '2023-03-01', '2023-09-30', 90000.00, 3, 'IN_PROGRESS');

INSERT INTO employee_projects (employee_project_id, employee_id, project_id, role_on_project, allocation_percentage, assigned_on)
VALUES
    (1, 1, 1, 'Project Sponsor', 20.00, '2023-01-10'),
    (2, 2, 2, 'Lead Engineer', 80.00, '2022-05-01'),
    (3, 3, 3, 'Analyst', 60.00, '2023-03-01');