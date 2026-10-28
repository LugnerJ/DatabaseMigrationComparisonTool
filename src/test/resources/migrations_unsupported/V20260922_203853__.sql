-- ============================================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates roles, tables, relationships, and permission structures
-- Target: PostgreSQL 16
-- ============================================================================

-- ----------------------------------------------------------------------------
-- SECTION 1: ROLE / USER MANAGEMENT
-- Drop existing roles if they exist, then recreate them with fresh privileges
-- ----------------------------------------------------------------------------

DROP ROLE IF EXISTS app_admin_role;
CREATE ROLE app_admin_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER CREATEDB CREATEROLE;

DROP ROLE IF EXISTS app_readwrite_role;
CREATE ROLE app_readwrite_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

DROP ROLE IF EXISTS app_readonly_role;
CREATE ROLE app_readonly_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

DROP ROLE IF EXISTS app_analyst_role;
CREATE ROLE app_analyst_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

DROP ROLE IF EXISTS app_integration_role;
CREATE ROLE app_integration_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE CONNECTION LIMIT 20;

-- ----------------------------------------------------------------------------
-- SECTION 2: SCHEMA-LEVEL TABLE DEFINITIONS
-- Drop tables if they exist (in dependency-safe order) and recreate them
-- ----------------------------------------------------------------------------

DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    department_id           BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    department_name         VARCHAR(120) NOT NULL,
    department_code         VARCHAR(20) NOT NULL,
    department_description  TEXT,
    is_active_department    BOOLEAN NOT NULL DEFAULT TRUE,
    created_at_timestamp     TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at_timestamp     TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_department_code UNIQUE (department_code)
);

CREATE TABLE employees (
    employee_id              BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name               VARCHAR(80) NOT NULL,
    last_name                VARCHAR(80) NOT NULL,
    email_address             VARCHAR(255) NOT NULL,
    hire_date_value           DATE NOT NULL DEFAULT CURRENT_DATE,
    department_id             BIGINT,
    manager_employee_id       BIGINT,
    employment_status         VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',
    created_at_timestamp      TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at_timestamp      TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_employee_email UNIQUE (email_address)
);

CREATE TABLE projects (
    project_id                BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    project_name               VARCHAR(150) NOT NULL,
    project_budget_amount      NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    project_start_date         DATE NOT NULL DEFAULT CURRENT_DATE,
    project_end_date           DATE,
    responsible_department_id  BIGINT,
    project_status_description VARCHAR(50) NOT NULL DEFAULT 'PLANNED',
    created_at_timestamp        TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at_timestamp        TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_project_id        BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    employee_id                 BIGINT NOT NULL,
    project_id                  BIGINT NOT NULL,
    assigned_role_description   VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    allocation_percentage_value NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    assigned_on_date             DATE NOT NULL DEFAULT CURRENT_DATE,
    CONSTRAINT uq_employee_project_pair UNIQUE (employee_id, project_id)
);

CREATE TABLE salaries (
    salary_id                  BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    employee_id                 BIGINT NOT NULL,
    base_salary_amount           NUMERIC(14,2) NOT NULL,
    bonus_amount_value            NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    currency_code_value           VARCHAR(10) NOT NULL DEFAULT 'USD',
    effective_from_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    effective_to_date              DATE,
    created_at_timestamp             TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_log (
    audit_log_id                BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    affected_table_name          VARCHAR(100) NOT NULL,
    affected_row_identifier       BIGINT,
    performed_operation_type      VARCHAR(20) NOT NULL,
    performed_by_user_name         VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    change_description_text         TEXT,
    performed_at_timestamp           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ----------------------------------------------------------------------------
-- SECTION 3: FOREIGN KEY RELATIONSHIPS
-- Added via ALTER TABLE on newly created tables (auto-commit safe)
-- ----------------------------------------------------------------------------

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
        FOREIGN KEY (department_id) REFERENCES departments (department_id) ON DELETE CASCADE;

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
        FOREIGN KEY (manager_employee_id) REFERENCES employees (employee_id) ON DELETE CASCADE;

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department
        FOREIGN KEY (responsible_department_id) REFERENCES departments (department_id) ON DELETE CASCADE;

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_employee_projects_employee
        FOREIGN KEY (employee_id) REFERENCES employees (employee_id) ON DELETE CASCADE;

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_employee_projects_project
        FOREIGN KEY (project_id) REFERENCES projects (project_id) ON DELETE CASCADE;

ALTER TABLE salaries
    ADD CONSTRAINT fk_salaries_employee
        FOREIGN KEY (employee_id) REFERENCES employees (employee_id) ON DELETE CASCADE;

-- ----------------------------------------------------------------------------
-- SECTION 4: PERMISSION GRANTS
-- Assign granular privileges to each role based on responsibility
-- ----------------------------------------------------------------------------

GRANT CONNECT ON DATABASE postgres TO app_admin_role, app_readwrite_role, app_readonly_role, app_analyst_role, app_integration_role;

GRANT USAGE ON SCHEMA public TO app_admin_role, app_readwrite_role, app_readonly_role, app_analyst_role, app_integration_role;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin_role;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin_role;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments, employees, projects, employee_projects, salaries TO app_readwrite_role;
GRANT SELECT, INSERT ON audit_log TO app_readwrite_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite_role;

GRANT SELECT ON departments, employees, projects, employee_projects, salaries, audit_log TO app_readonly_role;

GRANT SELECT ON departments, employees, projects, employee_projects TO app_analyst_role;
GRANT SELECT ON salaries TO app_analyst_role;

GRANT SELECT, INSERT, UPDATE ON employee_projects TO app_integration_role;
GRANT SELECT ON employees, projects, departments TO app_integration_role;

REVOKE DELETE ON employees FROM app_integration_role;
REVOKE ALL PRIVILEGES ON salaries FROM app_readonly_role;
GRANT SELECT (employee_id, base_salary_amount, currency_code_value, effective_from_date) ON salaries TO app_readonly_role;

-- ----------------------------------------------------------------------------
-- SECTION 5: SUPPORTING INDEXES FOR PERFORMANCE
-- ----------------------------------------------------------------------------

CREATE INDEX idx_employees_department_id ON employees (department_id);
CREATE INDEX idx_employees_manager_employee_id ON employees (manager_employee_id);
CREATE INDEX idx_projects_responsible_department_id ON projects (responsible_department_id);
CREATE INDEX idx_employee_projects_employee_id ON employee_projects (employee_id);
CREATE INDEX idx_employee_projects_project_id ON employee_projects (project_id);
CREATE INDEX idx_salaries_employee_id ON salaries (employee_id);
CREATE INDEX idx_audit_log_affected_table_name ON audit_log (affected_table_name);

-- ----------------------------------------------------------------------------
-- SECTION 6: SEED DATA FOR INITIAL VALIDATION
-- ----------------------------------------------------------------------------

INSERT INTO departments (department_name, department_code, department_description, is_active_department)
VALUES
    ('Human Resources', 'HR001', 'Handles employee relations and hiring processes', TRUE),
    ('Engineering', 'ENG001', 'Responsible for product development and technical infrastructure', TRUE),
    ('Finance', 'FIN001', 'Manages budgets, payroll, and financial reporting', TRUE),
    ('Marketing', 'MKT001', 'Oversees branding, campaigns, and customer outreach', TRUE);

INSERT INTO employees (first_name, last_name, email_address, department_id, employment_status)
VALUES
    ('Alice', 'Johnson', 'alice.johnson@example.com', 2, 'ACTIVE'),
    ('Bob', 'Smith', 'bob.smith@example.com', 2, 'ACTIVE'),
    ('Carol', 'Williams', 'carol.williams@example.com', 1, 'ACTIVE'),
    ('David', 'Brown', 'david.brown@example.com', 3, 'ACTIVE');

INSERT INTO projects (project_name, project_budget_amount, responsible_department_id, project_status_description)
VALUES
    ('Internal Platform Revamp', 250000.00, 2, 'IN_PROGRESS'),
    ('Quarterly Financial Audit', 75000.00, 3, 'PLANNED');

INSERT INTO employee_projects (employee_id, project_id, assigned_role_description, allocation_percentage_value)
VALUES
    (1, 1, 'LEAD_DEVELOPER', 80.00),
    (2, 1, 'CONTRIBUTOR', 50.00),
    (4, 2, 'AUDITOR', 100.00);

INSERT INTO salaries (employee_id, base_salary_amount, bonus_amount_value, currency_code_value)
VALUES
    (1, 95000.00, 5000.00, 'USD'),
    (2, 87000.00, 3000.00, 'USD'),
    (3, 62000.00, 1500.00, 'USD'),
    (4, 71000.00, 2000.00, 'USD');

-- ----------------------------------------------------------------------------
-- END OF MIGRATION SCRIPT
-- ----------------------------------------------------------------------------