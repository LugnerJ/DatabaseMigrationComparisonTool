-- ============================================================
-- MIGRATION: Company Management System
-- Creates departments, employees, clients, projects, tasks,
-- invoices and audit_logs tables, plus dedicated database users
-- with scoped permissions.
-- ============================================================

-- ------------------------------------------------------------
-- SECTION 1: Cleanup existing objects (idempotent migration)
-- Drop tables in reverse dependency order to avoid FK conflicts
-- ------------------------------------------------------------
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS clients;
DROP TABLE IF EXISTS departments;

-- ------------------------------------------------------------
-- SECTION 2: Cleanup existing users (idempotent migration)
-- ------------------------------------------------------------
DROP USER IF EXISTS hr_admin_user;
DROP USER IF EXISTS finance_manager_user;
DROP USER IF EXISTS project_lead_user;
DROP USER IF EXISTS readonly_auditor_user;

-- ------------------------------------------------------------
-- SECTION 3: Table creation
-- ------------------------------------------------------------

CREATE TABLE departments (
    department_id       SERIAL PRIMARY KEY,
    department_name      VARCHAR(150) NOT NULL UNIQUE,
    description          TEXT,
    budget_allocated      NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (budget_allocated >= 0),
    created_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id          SERIAL PRIMARY KEY,
    first_name           VARCHAR(100) NOT NULL,
    last_name            VARCHAR(100) NOT NULL,
    email                VARCHAR(255) NOT NULL UNIQUE,
    phone_number         VARCHAR(20),
    hire_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    salary               NUMERIC(12,2) NOT NULL CHECK (salary > 0),
    department_id        INTEGER REFERENCES departments(department_id),
    manager_id           INTEGER REFERENCES employees(employee_id),
    is_active            BOOLEAN NOT NULL DEFAULT TRUE,
    created_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE clients (
    client_id            SERIAL PRIMARY KEY,
    company_name         VARCHAR(200) NOT NULL,
    contact_name         VARCHAR(150),
    contact_email        VARCHAR(255) NOT NULL UNIQUE,
    contact_phone        VARCHAR(20),
    address              TEXT,
    created_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id           SERIAL PRIMARY KEY,
    project_name         VARCHAR(200) NOT NULL,
    client_id            INTEGER REFERENCES clients(client_id),
    department_id        INTEGER REFERENCES departments(department_id),
    start_date           DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date             DATE,
    status               VARCHAR(50) NOT NULL DEFAULT 'planned'
                         CHECK (status IN ('planned', 'in_progress', 'completed', 'cancelled')),
    total_budget         NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    created_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id              SERIAL PRIMARY KEY,
    project_id           INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to          INTEGER REFERENCES employees(employee_id),
    task_title           VARCHAR(255) NOT NULL,
    task_description     TEXT,
    priority             VARCHAR(20) NOT NULL DEFAULT 'medium'
                         CHECK (priority IN ('low', 'medium', 'high', 'critical')),
    due_date             DATE,
    is_completed         BOOLEAN NOT NULL DEFAULT FALSE,
    created_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE invoices (
    invoice_id           SERIAL PRIMARY KEY,
    project_id           INTEGER NOT NULL REFERENCES projects(project_id),
    client_id            INTEGER NOT NULL REFERENCES clients(client_id),
    amount_due           NUMERIC(14,2) NOT NULL CHECK (amount_due >= 0),
    issued_date          DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date             DATE NOT NULL,
    payment_status       VARCHAR(30) NOT NULL DEFAULT 'unpaid'
                         CHECK (payment_status IN ('unpaid', 'paid', 'overdue', 'cancelled')),
    created_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id               BIGSERIAL PRIMARY KEY,
    table_name           VARCHAR(100) NOT NULL,
    operation_type       VARCHAR(20) NOT NULL
                         CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE')),
    changed_by           VARCHAR(150),
    change_timestamp     TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data             TEXT,
    new_data             TEXT
);

-- ------------------------------------------------------------
-- SECTION 4: User creation with secure default password
-- ------------------------------------------------------------

CREATE USER hr_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER finance_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_lead_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- SECTION 5: Permission grants and revocations
-- ------------------------------------------------------------

-- HR Admin: full access to human-resources related tables
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_admin_user;
GRANT SELECT, INSERT ON audit_logs TO hr_admin_user;
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO hr_admin_user;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO hr_admin_user;

-- Finance Manager: full access to billing related tables
GRANT SELECT, INSERT, UPDATE, DELETE ON clients TO finance_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON invoices TO finance_manager_user;
GRANT SELECT ON projects TO finance_manager_user;
GRANT SELECT, INSERT ON audit_logs TO finance_manager_user;
GRANT USAGE, SELECT ON SEQUENCE clients_client_id_seq TO finance_manager_user;
GRANT USAGE, SELECT ON SEQUENCE invoices_invoice_id_seq TO finance_manager_user;

-- Project Lead: manage projects and tasks, read-only on employees/clients
GRANT SELECT, INSERT, UPDATE ON projects TO project_lead_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_lead_user;
GRANT SELECT ON employees TO project_lead_user;
GRANT SELECT ON clients TO project_lead_user;
GRANT SELECT, INSERT ON audit_logs TO project_lead_user;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO project_lead_user;
GRANT USAGE, SELECT ON SEQUENCE tasks_task_id_seq TO project_lead_user;
REVOKE DELETE ON tasks FROM project_lead_user;
REVOKE DELETE ON projects FROM project_lead_user;

-- Readonly Auditor: read-only visibility across the entire schema
GRANT SELECT ON departments TO readonly_auditor_user;
GRANT SELECT ON employees TO readonly_auditor_user;
GRANT SELECT ON clients TO readonly_auditor_user;
GRANT SELECT ON projects TO readonly_auditor_user;
GRANT SELECT ON tasks TO readonly_auditor_user;
GRANT SELECT ON invoices TO readonly_auditor_user;
GRANT SELECT ON audit_logs TO readonly_auditor_user;

-- Explicitly restrict destructive actions for readonly auditor
REVOKE INSERT, UPDATE, DELETE ON departments FROM readonly_auditor_user;
REVOKE INSERT, UPDATE, DELETE ON employees FROM readonly_auditor_user;
REVOKE INSERT, UPDATE, DELETE ON clients FROM readonly_auditor_user;
REVOKE INSERT, UPDATE, DELETE ON projects FROM readonly_auditor_user;
REVOKE INSERT, UPDATE, DELETE ON tasks FROM readonly_auditor_user;
REVOKE INSERT, UPDATE, DELETE ON invoices FROM readonly_auditor_user;
REVOKE INSERT, UPDATE, DELETE ON audit_logs FROM readonly_auditor_user;