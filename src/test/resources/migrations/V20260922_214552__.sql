-- ============================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates roles, tables, relationships, seed data and grants
-- ============================================================

-- ------------------------------------------------------------
-- SECTION 1: ROLE / USER MANAGEMENT
-- ------------------------------------------------------------

DROP ROLE IF EXISTS app_admin;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB CREATEROLE;

DROP ROLE IF EXISTS app_writer;
CREATE ROLE app_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_auditor;
CREATE ROLE app_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- SECTION 2: TABLE DEFINITIONS
-- ------------------------------------------------------------

DROP TABLE IF EXISTS departments CASCADE;
CREATE TABLE departments (
    department_id      SERIAL PRIMARY KEY,
    department_name    VARCHAR(100) NOT NULL,
    department_location VARCHAR(150),
    department_budget  NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    created_at         TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at         TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS employees CASCADE;
CREATE TABLE employees (
    employee_id     SERIAL PRIMARY KEY,
    first_name      VARCHAR(80) NOT NULL,
    last_name       VARCHAR(80) NOT NULL,
    email           VARCHAR(150) NOT NULL UNIQUE,
    hire_date       DATE NOT NULL DEFAULT CURRENT_DATE,
    salary          NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    department_id   INTEGER,
    manager_id      INTEGER,
    is_active       BOOLEAN NOT NULL DEFAULT TRUE,
    created_at      TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS projects CASCADE;
CREATE TABLE projects (
    project_id          SERIAL PRIMARY KEY,
    project_name        VARCHAR(200) NOT NULL,
    project_description TEXT,
    start_date          DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date            DATE,
    budget              NUMERIC(14,2) DEFAULT 0.00,
    department_id       INTEGER,
    created_at          TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at          TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS tasks CASCADE;
CREATE TABLE tasks (
    task_id          SERIAL PRIMARY KEY,
    task_title       VARCHAR(200) NOT NULL,
    task_description TEXT,
    project_id       INTEGER,
    assigned_to      INTEGER,
    status           VARCHAR(30) NOT NULL DEFAULT 'pending',
    priority         INTEGER NOT NULL DEFAULT 1,
    due_date         DATE,
    created_at       TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at       TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS permissions CASCADE;
CREATE TABLE permissions (
    permission_id          SERIAL PRIMARY KEY,
    permission_name        VARCHAR(100) NOT NULL UNIQUE,
    permission_description TEXT,
    created_at             TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS role_permissions CASCADE;
CREATE TABLE role_permissions (
    role_permission_id SERIAL PRIMARY KEY,
    role_name          VARCHAR(100) NOT NULL,
    permission_id      INTEGER NOT NULL,
    granted_at         TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS audit_log CASCADE;
CREATE TABLE audit_log (
    audit_id       BIGSERIAL PRIMARY KEY,
    table_name     VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    changed_by     VARCHAR(100),
    changed_at     TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_data       TEXT,
    new_data       TEXT
);

DROP TABLE IF EXISTS project_documents CASCADE;
CREATE TABLE project_documents (
    document_id    SERIAL PRIMARY KEY,
    project_id     INTEGER,
    document_title VARCHAR(200) NOT NULL,
    document_path  VARCHAR(300) NOT NULL,
    uploaded_by    INTEGER,
    uploaded_at    TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- SECTION 3: FOREIGN KEY CONSTRAINTS (ADDED VIA ALTER TABLE)
-- ------------------------------------------------------------

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id) ON DELETE CASCADE;

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES employees (employee_id);

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id) ON DELETE CASCADE;

ALTER TABLE tasks
    ADD CONSTRAINT fk_tasks_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id) ON DELETE CASCADE;

ALTER TABLE tasks
    ADD CONSTRAINT fk_tasks_employee
    FOREIGN KEY (assigned_to) REFERENCES employees (employee_id);

ALTER TABLE role_permissions
    ADD CONSTRAINT fk_role_permissions_permission
    FOREIGN KEY (permission_id) REFERENCES permissions (permission_id) ON DELETE CASCADE;

ALTER TABLE project_documents
    ADD CONSTRAINT fk_project_documents_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id) ON DELETE CASCADE;

ALTER TABLE project_documents
    ADD CONSTRAINT fk_project_documents_employee
    FOREIGN KEY (uploaded_by) REFERENCES employees (employee_id);

-- ------------------------------------------------------------
-- SECTION 4: SEED DATA
-- ------------------------------------------------------------

INSERT INTO departments (department_name, department_location, department_budget)
VALUES
    ('Engineering', 'Building A, Floor 3', 500000.00),
    ('Human Resources', 'Building B, Floor 1', 150000.00),
    ('Sales', 'Building C, Floor 2', 300000.00),
    ('Finance', 'Building A, Floor 1', 250000.00);

INSERT INTO employees (first_name, last_name, email, salary, department_id, manager_id, is_active)
VALUES
    ('Alice', 'Johnson', 'alice.johnson@example.com', 95000.00, 1, NULL, TRUE),
    ('Bob', 'Smith', 'bob.smith@example.com', 78000.00, 1, 1, TRUE),
    ('Carol', 'Williams', 'carol.williams@example.com', 65000.00, 2, NULL, TRUE),
    ('David', 'Brown', 'david.brown@example.com', 72000.00, 3, NULL, TRUE),
    ('Emma', 'Davis', 'emma.davis@example.com', 88000.00, 4, NULL, TRUE);

INSERT INTO projects (project_name, project_description, department_id, budget)
VALUES
    ('Website Redesign', 'Complete overhaul of the corporate website', 1, 75000.00),
    ('Payroll Automation', 'Automating the monthly payroll process', 4, 45000.00),
    ('Sales CRM Integration', 'Integrating new CRM with sales pipeline', 3, 60000.00);

INSERT INTO tasks (task_title, task_description, project_id, assigned_to, status, priority, due_date)
VALUES
    ('Design Homepage', 'Create new homepage mockups', 1, 2, 'in_progress', 2, CURRENT_DATE + INTERVAL '10 days'),
    ('Setup CI/CD Pipeline', 'Automate deployment pipeline', 1, 1, 'pending', 1, CURRENT_DATE + INTERVAL '20 days'),
    ('Configure Payroll Rules', 'Set up new payroll calculation rules', 2, 5, 'pending', 3, CURRENT_DATE + INTERVAL '15 days'),
    ('CRM Data Migration', 'Migrate old CRM data into new system', 3, 4, 'pending', 2, CURRENT_DATE + INTERVAL '30 days');

INSERT INTO permissions (permission_name, permission_description)
VALUES
    ('CREATE_EMPLOYEE', 'Allows creating new employee records'),
    ('DELETE_EMPLOYEE', 'Allows deleting employee records'),
    ('VIEW_REPORTS', 'Allows viewing financial and operational reports'),
    ('MANAGE_PROJECTS', 'Allows full management of projects and tasks'),
    ('AUDIT_ACCESS', 'Allows access to the audit log table');

INSERT INTO role_permissions (role_name, permission_id)
VALUES
    ('app_admin', 1),
    ('app_admin', 2),
    ('app_admin', 3),
    ('app_admin', 4),
    ('app_admin', 5),
    ('app_writer', 1),
    ('app_writer', 4),
    ('app_readonly', 3),
    ('app_auditor', 5);

-- ------------------------------------------------------------
-- SECTION 5: SCHEMA AND OBJECT PERMISSIONS
-- ------------------------------------------------------------

GRANT USAGE ON SCHEMA public TO app_admin, app_writer, app_readonly, app_auditor;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE ON departments, employees, projects, tasks, project_documents TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;

GRANT SELECT ON audit_log, role_permissions, permissions TO app_auditor;

REVOKE ALL PRIVILEGES ON departments, employees, projects, tasks FROM app_readonly;
GRANT SELECT ON departments, employees, projects, tasks TO app_readonly;