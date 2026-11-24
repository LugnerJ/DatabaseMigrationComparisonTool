-- ============================================================================
-- COMPLEX POSTGRESQL 16 MIGRATION SCRIPT
-- Creates roles, users, tables, foreign keys, indexes and permissions
-- ============================================================================

-- ----------------------------------------------------------------------------
-- SECTION 1: ROLES AND USERS
-- Drop existing roles/users first to make script idempotent
-- ----------------------------------------------------------------------------

DROP ROLE IF EXISTS hr_admin_role;
DROP ROLE IF EXISTS hr_readonly_role;
DROP ROLE IF EXISTS hr_app_user;
DROP ROLE IF EXISTS hr_audit_user;
DROP ROLE IF EXISTS hr_reporting_user;

CREATE ROLE hr_admin_role WITH NOLOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE INHERIT;
CREATE ROLE hr_readonly_role WITH NOLOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE INHERIT;

CREATE ROLE hr_app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE INHERIT;
CREATE ROLE hr_audit_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE INHERIT;
CREATE ROLE hr_reporting_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE INHERIT;

GRANT hr_admin_role TO hr_app_user;
GRANT hr_readonly_role TO hr_reporting_user;
GRANT hr_readonly_role TO hr_audit_user;

-- ----------------------------------------------------------------------------
-- SECTION 2: DROP EXISTING TABLES (child tables first to respect dependencies)
-- ----------------------------------------------------------------------------

DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;

-- ----------------------------------------------------------------------------
-- SECTION 3: CREATE TABLES
-- ----------------------------------------------------------------------------

CREATE TABLE departments (
    department_id          BIGSERIAL PRIMARY KEY,
    department_name        VARCHAR(150) NOT NULL,
    department_code        VARCHAR(20) NOT NULL UNIQUE,
    location                VARCHAR(200),
    established_on          DATE NOT NULL DEFAULT CURRENT_DATE,
    is_active                BOOLEAN NOT NULL DEFAULT TRUE,
    annual_budget            NUMERIC(15,2) NOT NULL DEFAULT 0.00,
    created_at               TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at               TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE projects (
    project_id               BIGSERIAL PRIMARY KEY,
    project_name             VARCHAR(200) NOT NULL,
    project_code             VARCHAR(30) NOT NULL UNIQUE,
    description               TEXT,
    start_date                DATE NOT NULL,
    end_date                  DATE,
    budget_allocated          NUMERIC(15,2) NOT NULL DEFAULT 0.00,
    priority_level            SMALLINT NOT NULL DEFAULT 1,
    status                    VARCHAR(50) NOT NULL DEFAULT 'PLANNED',
    created_at                TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at                TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE employees (
    employee_id               BIGSERIAL PRIMARY KEY,
    first_name                 VARCHAR(100) NOT NULL,
    last_name                  VARCHAR(100) NOT NULL,
    email                       VARCHAR(255) NOT NULL UNIQUE,
    phone_number                VARCHAR(30),
    hire_date                    DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title                    VARCHAR(150) NOT NULL,
    department_id                BIGINT,
    manager_id                   BIGINT,
    employment_status             VARCHAR(50) NOT NULL DEFAULT 'ACTIVE',
    date_of_birth                 DATE,
    created_at                    TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at                    TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE salaries (
    salary_id                     BIGSERIAL PRIMARY KEY,
    employee_id                    BIGINT NOT NULL,
    base_salary                     NUMERIC(12,2) NOT NULL,
    bonus_amount                     NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    currency_code                     VARCHAR(10) NOT NULL DEFAULT 'USD',
    effective_from                     DATE NOT NULL DEFAULT CURRENT_DATE,
    effective_to                        DATE,
    created_at                           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE employee_projects (
    employee_project_id                   BIGSERIAL PRIMARY KEY,
    employee_id                             BIGINT NOT NULL,
    project_id                               BIGINT NOT NULL,
    role_in_project                           VARCHAR(150) NOT NULL DEFAULT 'CONTRIBUTOR',
    allocation_percentage                      NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    assigned_on                                 DATE NOT NULL DEFAULT CURRENT_DATE,
    released_on                                  DATE
);

CREATE TABLE audit_log (
    audit_id                                     BIGSERIAL PRIMARY KEY,
    table_name                                     VARCHAR(100) NOT NULL,
    operation_type                                  VARCHAR(20) NOT NULL,
    changed_by                                       VARCHAR(150) NOT NULL,
    change_timestamp                                  TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    old_data                                           TEXT,
    new_data                                            TEXT
);

-- ----------------------------------------------------------------------------
-- SECTION 4: ADD FOREIGN KEY CONSTRAINTS (AUTOCOMMIT ALTER TABLE ON TABLES ONLY)
-- ----------------------------------------------------------------------------

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES employees (employee_id);

ALTER TABLE salaries
    ADD CONSTRAINT fk_salaries_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_employee_projects_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_employee_projects_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

-- ----------------------------------------------------------------------------
-- SECTION 5: INDEXES FOR PERFORMANCE OPTIMIZATION
-- ----------------------------------------------------------------------------

CREATE INDEX idx_employees_department_id ON employees (department_id);
CREATE INDEX idx_employees_manager_id ON employees (manager_id);
CREATE INDEX idx_employees_employment_status ON employees (employment_status);
CREATE INDEX idx_salaries_employee_id ON salaries (employee_id);
CREATE INDEX idx_employee_projects_employee_id ON employee_projects (employee_id);
CREATE INDEX idx_employee_projects_project_id ON employee_projects (project_id);
CREATE INDEX idx_projects_status ON projects (status);
CREATE INDEX idx_audit_log_table_name ON audit_log (table_name);
CREATE INDEX idx_audit_log_change_timestamp ON audit_log (change_timestamp);

-- ----------------------------------------------------------------------------
-- SECTION 6: PERMISSIONS AND GRANTS
-- ----------------------------------------------------------------------------

REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON projects FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON salaries FROM PUBLIC;
REVOKE ALL ON employee_projects FROM PUBLIC;
REVOKE ALL ON audit_log FROM PUBLIC;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO hr_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON salaries TO hr_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO hr_admin_role;
GRANT SELECT, INSERT ON audit_log TO hr_admin_role;

GRANT SELECT ON departments TO hr_readonly_role;
GRANT SELECT ON projects TO hr_readonly_role;
GRANT SELECT ON employees TO hr_readonly_role;
GRANT SELECT ON salaries TO hr_readonly_role;
GRANT SELECT ON employee_projects TO hr_readonly_role;
GRANT SELECT ON audit_log TO hr_readonly_role;

GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO hr_admin_role;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO hr_admin_role;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO hr_admin_role;
GRANT USAGE, SELECT ON SEQUENCE salaries_salary_id_seq TO hr_admin_role;
GRANT USAGE, SELECT ON SEQUENCE employee_projects_employee_project_id_seq TO hr_admin_role;
GRANT USAGE, SELECT ON SEQUENCE audit_log_audit_id_seq TO hr_admin_role;

GRANT INSERT ON audit_log TO hr_audit_user;
GRANT SELECT ON audit_log TO hr_audit_user;

GRANT SELECT ON departments TO hr_reporting_user;
GRANT SELECT ON projects TO hr_reporting_user;
GRANT SELECT ON employees TO hr_reporting_user;
GRANT SELECT ON salaries TO hr_reporting_user;
GRANT SELECT ON employee_projects TO hr_reporting_user;

-- ----------------------------------------------------------------------------
-- SECTION 7: SAMPLE DATA INSERTS FOR INITIAL SETUP
-- ----------------------------------------------------------------------------

INSERT INTO departments (department_name, department_code, location, annual_budget)
VALUES
    ('Human Resources', 'HR001', 'Building A, Floor 2', 250000.00),
    ('Engineering', 'ENG001', 'Building B, Floor 3', 1500000.00),
    ('Finance', 'FIN001', 'Building A, Floor 1', 500000.00),
    ('Marketing', 'MKT001', 'Building C, Floor 1', 350000.00);

INSERT INTO projects (project_name, project_code, description, start_date, end_date, budget_allocated, priority_level, status)
VALUES
    ('Cloud Migration Initiative', 'PRJ001', 'Migrate on-premise infrastructure to cloud', '2024-01-15', '2024-12-31', 750000.00, 1, 'IN_PROGRESS'),
    ('Employee Portal Revamp', 'PRJ002', 'Redesign internal employee self-service portal', '2024-03-01', '2024-09-30', 200000.00, 2, 'PLANNED'),
    ('Financial Reporting Automation', 'PRJ003', 'Automate quarterly financial reports', '2024-02-01', '2024-06-30', 150000.00, 1, 'IN_PROGRESS');

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, job_title, department_id, employment_status, date_of_birth)
VALUES
    ('Alice', 'Johnson', 'alice.johnson@example.com', '+1-555-0101', '2020-06-15', 'HR Manager', 1, 'ACTIVE', '1985-04-12'),
    ('Bob', 'Smith', 'bob.smith@example.com', '+1-555-0102', '2019-03-22', 'Senior Software Engineer', 2, 'ACTIVE', '1990-11-05'),
    ('Carol', 'Williams', 'carol.williams@example.com', '+1-555-0103', '2021-01-10', 'Financial Analyst', 3, 'ACTIVE', '1992-07-19'),
    ('David', 'Brown', 'david.brown@example.com', '+1-555-0104', '2018-09-05', 'Marketing Director', 4, 'ACTIVE', '1983-02-28');

INSERT INTO salaries (employee_id, base_salary, bonus_amount, currency_code, effective_from)
VALUES
    (1, 85000.00, 5000.00, 'USD', '2024-01-01'),
    (2, 120000.00, 10000.00, 'USD', '2024-01-01'),
    (3, 75000.00, 3000.00, 'USD', '2024-01-01'),
    (4, 110000.00, 8000.00, 'USD', '2024-01-01');

INSERT INTO employee_projects (employee_id, project_id, role_in_project, allocation_percentage, assigned_on)
VALUES
    (2, 1, 'Lead Engineer', 80.00, '2024-01-15'),
    (2, 2, 'Contributor', 20.00, '2024-03-01'),
    (3, 3, 'Financial Lead', 100.00, '2024-02-01'),
    (4, 2, 'Stakeholder', 30.00, '2024-03-01');