-- ============================================================================
-- COMPLEX MIGRATION SCRIPT
-- Purpose: Create roles/users, schema, multiple related tables, indexes and
--          configure fine grained permissions for a company management system
-- Target : PostgreSQL 16
-- ============================================================================

-- ----------------------------------------------------------------------------
-- STEP 1: Clean up any pre-existing tables (drop children before parents)
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS company_schema.audit_log;
DROP TABLE IF EXISTS company_schema.employee_projects;
DROP TABLE IF EXISTS company_schema.projects;
DROP TABLE IF EXISTS company_schema.employees;
DROP TABLE IF EXISTS company_schema.departments;

-- ----------------------------------------------------------------------------
-- STEP 2: Clean up any pre-existing schema and recreate it fresh
-- ----------------------------------------------------------------------------
DROP SCHEMA IF EXISTS company_schema;
CREATE SCHEMA company_schema;

-- ----------------------------------------------------------------------------
-- STEP 3: Clean up pre-existing roles/users and recreate them
-- ----------------------------------------------------------------------------
DROP ROLE IF EXISTS app_admin_role;
DROP ROLE IF EXISTS app_writer_role;
DROP ROLE IF EXISTS app_readonly_role;
DROP ROLE IF EXISTS app_auditor_role;

CREATE ROLE app_admin_role
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    CREATEDB
    CREATEROLE;

CREATE ROLE app_writer_role
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE app_readonly_role
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE app_auditor_role
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

-- ----------------------------------------------------------------------------
-- STEP 4: Create the "departments" table
-- ----------------------------------------------------------------------------
CREATE TABLE company_schema.departments (
    department_id           BIGSERIAL PRIMARY KEY,
    department_name         VARCHAR(150) NOT NULL,
    department_code         VARCHAR(20)  NOT NULL,
    department_budget       NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    department_description  TEXT,
    is_active               BOOLEAN NOT NULL DEFAULT TRUE,
    created_at               TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at               TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_department_code UNIQUE (department_code)
);

-- ----------------------------------------------------------------------------
-- STEP 5: Create the "employees" table
-- ----------------------------------------------------------------------------
CREATE TABLE company_schema.employees (
    employee_id             BIGSERIAL PRIMARY KEY,
    first_name              VARCHAR(100) NOT NULL,
    last_name               VARCHAR(100) NOT NULL,
    email_address           VARCHAR(255) NOT NULL,
    phone_number             VARCHAR(30),
    hire_date                DATE NOT NULL DEFAULT CURRENT_DATE,
    salary                   NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    department_id            BIGINT,
    manager_id                BIGINT,
    employment_status         VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    created_at                TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_employee_email UNIQUE (email_address)
);

ALTER TABLE company_schema.employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id)
    REFERENCES company_schema.departments (department_id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE;

ALTER TABLE company_schema.employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id)
    REFERENCES company_schema.employees (employee_id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE;

-- ----------------------------------------------------------------------------
-- STEP 6: Create the "projects" table
-- ----------------------------------------------------------------------------
CREATE TABLE company_schema.projects (
    project_id                BIGSERIAL PRIMARY KEY,
    project_name               VARCHAR(200) NOT NULL,
    project_code                VARCHAR(30) NOT NULL,
    start_date                   DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date                      DATE,
    project_budget                 NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    lead_department_id              BIGINT,
    project_status                    VARCHAR(20) NOT NULL DEFAULT 'PLANNED',
    created_at                          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_project_code UNIQUE (project_code)
);

ALTER TABLE company_schema.projects
    ADD CONSTRAINT fk_projects_lead_department
    FOREIGN KEY (lead_department_id)
    REFERENCES company_schema.departments (department_id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE;

-- ----------------------------------------------------------------------------
-- STEP 7: Create the "employee_projects" junction table (many-to-many)
-- ----------------------------------------------------------------------------
CREATE TABLE company_schema.employee_projects (
    employee_project_id          BIGSERIAL PRIMARY KEY,
    employee_id                    BIGINT NOT NULL,
    project_id                       BIGINT NOT NULL,
    role_on_project                    VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    hours_allocated                       NUMERIC(6, 2) NOT NULL DEFAULT 0.00,
    assigned_at                              TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_employee_project UNIQUE (employee_id, project_id)
);

ALTER TABLE company_schema.employee_projects
    ADD CONSTRAINT fk_ep_employee
    FOREIGN KEY (employee_id)
    REFERENCES company_schema.employees (employee_id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE;

ALTER TABLE company_schema.employee_projects
    ADD CONSTRAINT fk_ep_project
    FOREIGN KEY (project_id)
    REFERENCES company_schema.projects (project_id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE;

-- ----------------------------------------------------------------------------
-- STEP 8: Create the "audit_log" table for tracking changes
-- ----------------------------------------------------------------------------
CREATE TABLE company_schema.audit_log (
    audit_id                  BIGSERIAL PRIMARY KEY,
    table_name                  VARCHAR(100) NOT NULL,
    record_id                     BIGINT NOT NULL,
    action_type                     VARCHAR(20) NOT NULL,
    changed_by                        VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    change_description                   TEXT,
    changed_at                              TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ----------------------------------------------------------------------------
-- STEP 9: Create supporting indexes for performance
-- ----------------------------------------------------------------------------
CREATE INDEX idx_employees_department_id ON company_schema.employees (department_id);
CREATE INDEX idx_employees_manager_id ON company_schema.employees (manager_id);
CREATE INDEX idx_projects_lead_department_id ON company_schema.projects (lead_department_id);
CREATE INDEX idx_employee_projects_employee_id ON company_schema.employee_projects (employee_id);
CREATE INDEX idx_employee_projects_project_id ON company_schema.employee_projects (project_id);
CREATE INDEX idx_audit_log_table_record ON company_schema.audit_log (table_name, record_id);

-- ----------------------------------------------------------------------------
-- STEP 10: Configure schema level permissions
-- ----------------------------------------------------------------------------
GRANT USAGE ON SCHEMA company_schema TO app_admin_role;
GRANT USAGE ON SCHEMA company_schema TO app_writer_role;
GRANT USAGE ON SCHEMA company_schema TO app_readonly_role;
GRANT USAGE ON SCHEMA company_schema TO app_auditor_role;

-- ----------------------------------------------------------------------------
-- STEP 11: Revoke default public privileges for safety
-- ----------------------------------------------------------------------------
REVOKE ALL ON ALL TABLES IN SCHEMA company_schema FROM PUBLIC;

-- ----------------------------------------------------------------------------
-- STEP 12: Grant full privileges to the admin role
-- ----------------------------------------------------------------------------
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA company_schema TO app_admin_role;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA company_schema TO app_admin_role;

-- ----------------------------------------------------------------------------
-- STEP 13: Grant read/write privileges to the writer role
-- ----------------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON company_schema.departments TO app_writer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_schema.employees TO app_writer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_schema.projects TO app_writer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_schema.employee_projects TO app_writer_role;
GRANT SELECT, INSERT ON company_schema.audit_log TO app_writer_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA company_schema TO app_writer_role;

-- ----------------------------------------------------------------------------
-- STEP 14: Grant read only privileges to the readonly role
-- ----------------------------------------------------------------------------
GRANT SELECT ON company_schema.departments TO app_readonly_role;
GRANT SELECT ON company_schema.employees TO app_readonly_role;
GRANT SELECT ON company_schema.projects TO app_readonly_role;
GRANT SELECT ON company_schema.employee_projects TO app_readonly_role;

-- ----------------------------------------------------------------------------
-- STEP 15: Grant audit-only privileges to the auditor role
-- ----------------------------------------------------------------------------
GRANT SELECT ON company_schema.audit_log TO app_auditor_role;
GRANT SELECT ON company_schema.employees TO app_auditor_role;
GRANT SELECT ON company_schema.employee_projects TO app_auditor_role;

-- ----------------------------------------------------------------------------
-- STEP 16: Seed the departments table with initial reference data
-- ----------------------------------------------------------------------------
INSERT INTO company_schema.departments (department_name, department_code, department_budget, department_description)
VALUES
    ('Engineering', 'ENG-001', 500000.00, 'Responsible for product development and technical infrastructure'),
    ('Human Resources', 'HR-001', 150000.00, 'Handles recruitment, employee relations and benefits administration'),
    ('Finance', 'FIN-001', 300000.00, 'Manages budgeting, accounting and financial reporting'),
    ('Marketing', 'MKT-001', 200000.00, 'Drives brand awareness and lead generation activities');

-- ----------------------------------------------------------------------------
-- STEP 17: Seed the employees table with initial reference data
-- ----------------------------------------------------------------------------
INSERT INTO company_schema.employees (first_name, last_name, email_address, hire_date, salary, department_id)
VALUES
    ('Alice', 'Johnson', 'alice.johnson@example.com', '2020-01-15', 95000.00, 1),
    ('Bob', 'Smith', 'bob.smith@example.com', '2019-03-22', 87000.00, 2),
    ('Carol', 'Williams', 'carol.williams@example.com', '2021-06-01', 102000.00, 3),
    ('David', 'Brown', 'david.brown@example.com', '2022-09-10', 78000.00, 4);

-- ----------------------------------------------------------------------------
-- END OF MIGRATION SCRIPT
-- ----------------------------------------------------------------------------