-- =========================================================
-- COMPLEX MULTI-SCHEMA MIGRATION SCRIPT (CORRECTED VERSION)
-- NOTE: DROP DATABASE / CREATE DATABASE statements have been removed
-- because they cannot be executed within a pipelined/transactional
-- batch of statements. Instead, this migration uses two separate
-- schemas within the current database to emulate the multi-database
-- design safely.
-- =========================================================

-- Section 1: Recreate schema cleanly
DROP SCHEMA IF EXISTS corp CASCADE;
CREATE SCHEMA corp;

-- Section 2: Core table creation wrapped in a transaction, committed as a batch
BEGIN;

DROP TABLE IF EXISTS corp.departments CASCADE;
CREATE TABLE corp.departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    department_code VARCHAR(20) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT now(),
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);

DROP TABLE IF EXISTS corp.employees CASCADE;
CREATE TABLE corp.employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    department_id INTEGER,
    salary NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    manager_id INTEGER,
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);

DROP TABLE IF EXISTS corp.projects CASCADE;
CREATE TABLE corp.projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    department_id INTEGER,
    start_date DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(14,2) DEFAULT 0.00,
    status VARCHAR(50) NOT NULL DEFAULT 'PLANNED'
);

DROP TABLE IF EXISTS corp.tasks CASCADE;
CREATE TABLE corp.tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER,
    assigned_to INTEGER,
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    priority INTEGER NOT NULL DEFAULT 3,
    due_date DATE,
    completed BOOLEAN NOT NULL DEFAULT FALSE
);

DROP TABLE IF EXISTS corp.clients CASCADE;
CREATE TABLE corp.clients (
    client_id SERIAL PRIMARY KEY,
    client_name VARCHAR(200) NOT NULL,
    contact_email VARCHAR(255),
    contact_phone VARCHAR(50),
    address TEXT,
    registered_at TIMESTAMP NOT NULL DEFAULT now()
);

DROP TABLE IF EXISTS corp.invoices CASCADE;
CREATE TABLE corp.invoices (
    invoice_id SERIAL PRIMARY KEY,
    client_id INTEGER,
    project_id INTEGER,
    invoice_number VARCHAR(50) NOT NULL UNIQUE,
    issued_date DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date DATE,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    paid BOOLEAN NOT NULL DEFAULT FALSE
);

DROP TABLE IF EXISTS corp.invoice_items CASCADE;
CREATE TABLE corp.invoice_items (
    invoice_item_id SERIAL PRIMARY KEY,
    invoice_id INTEGER,
    description VARCHAR(255) NOT NULL,
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(14,2) NOT NULL DEFAULT 0.00
);

DROP TABLE IF EXISTS corp.audit_log CASCADE;
CREATE TABLE corp.audit_log (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(20) NOT NULL,
    changed_by VARCHAR(100),
    changed_at TIMESTAMP NOT NULL DEFAULT now(),
    old_data TEXT,
    new_data TEXT
);

COMMIT;

-- Section 3: Helpful indexes, created outside the main transaction
CREATE INDEX idx_employees_department ON corp.employees(department_id);
CREATE INDEX idx_employees_manager ON corp.employees(manager_id);
CREATE INDEX idx_projects_department ON corp.projects(department_id);
CREATE INDEX idx_tasks_project ON corp.tasks(project_id);
CREATE INDEX idx_tasks_assigned ON corp.tasks(assigned_to);
CREATE INDEX idx_invoices_client ON corp.invoices(client_id);
CREATE INDEX idx_invoice_items_invoice ON corp.invoice_items(invoice_id);

-- Section 4: Foreign key constraints applied as standalone autocommit statements
ALTER TABLE corp.employees ADD CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES corp.departments(department_id) ON DELETE CASCADE;
ALTER TABLE corp.employees ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES corp.employees(employee_id);
ALTER TABLE corp.projects ADD CONSTRAINT fk_projects_department FOREIGN KEY (department_id) REFERENCES corp.departments(department_id) ON DELETE CASCADE;
ALTER TABLE corp.tasks ADD CONSTRAINT fk_tasks_project FOREIGN KEY (project_id) REFERENCES corp.projects(project_id) ON DELETE CASCADE;
ALTER TABLE corp.tasks ADD CONSTRAINT fk_tasks_employee FOREIGN KEY (assigned_to) REFERENCES corp.employees(employee_id);
ALTER TABLE corp.invoices ADD CONSTRAINT fk_invoices_client FOREIGN KEY (client_id) REFERENCES corp.clients(client_id) ON DELETE CASCADE;
ALTER TABLE corp.invoices ADD CONSTRAINT fk_invoices_project FOREIGN KEY (project_id) REFERENCES corp.projects(project_id);
ALTER TABLE corp.invoice_items ADD CONSTRAINT fk_invoice_items_invoice FOREIGN KEY (invoice_id) REFERENCES corp.invoices(invoice_id) ON DELETE CASCADE;

-- Section 5: Roles and users, recreated cleanly with secure password
DROP ROLE IF EXISTS app_admin;
CREATE ROLE app_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_writer;
CREATE ROLE app_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_readonly LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_auditor;
CREATE ROLE app_auditor LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- Section 6: Schema level grants
GRANT USAGE ON SCHEMA corp TO app_admin, app_writer, app_readonly, app_auditor;

-- Section 7: Table and sequence level privileges per role
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA corp TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA corp TO app_admin;

GRANT SELECT, INSERT, UPDATE ON corp.employees TO app_writer;
GRANT SELECT, INSERT, UPDATE ON corp.departments TO app_writer;
GRANT SELECT, INSERT, UPDATE ON corp.projects TO app_writer;
GRANT SELECT, INSERT, UPDATE ON corp.tasks TO app_writer;
GRANT SELECT, INSERT, UPDATE ON corp.clients TO app_writer;
GRANT SELECT, INSERT, UPDATE ON corp.invoices TO app_writer;
GRANT SELECT, INSERT, UPDATE ON corp.invoice_items TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corp TO app_writer;

GRANT SELECT ON ALL TABLES IN SCHEMA corp TO app_readonly;

GRANT SELECT ON corp.audit_log TO app_auditor;
GRANT INSERT ON corp.audit_log TO app_writer;
GRANT INSERT ON corp.audit_log TO app_admin;

-- Section 8: Explicit privilege restrictions to enforce least privilege
REVOKE ALL PRIVILEGES ON corp.audit_log FROM app_readonly;
REVOKE DELETE ON corp.employees FROM app_writer;
REVOKE DELETE ON corp.departments FROM app_writer;
REVOKE DELETE ON corp.projects FROM app_writer;
REVOKE DELETE ON corp.invoices FROM app_writer;
REVOKE INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA corp FROM app_readonly;
REVOKE INSERT, UPDATE, DELETE ON corp.audit_log FROM app_readonly;

-- Section 9: Second dedicated schema for archival purposes
DROP SCHEMA IF EXISTS archive CASCADE;
CREATE SCHEMA archive;

BEGIN;

DROP TABLE IF EXISTS archive.employee_history CASCADE;
CREATE TABLE archive.employee_history (
    history_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL,
    snapshot_date DATE NOT NULL DEFAULT CURRENT_DATE,
    department_name VARCHAR(150),
    salary NUMERIC(12,2),
    notes TEXT
);

DROP TABLE IF EXISTS archive.project_history CASCADE;
CREATE TABLE archive.project_history (
    history_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    snapshot_date DATE NOT NULL DEFAULT CURRENT_DATE,
    status VARCHAR(50),
    budget NUMERIC(14,2),
    notes TEXT
);

COMMIT;

CREATE INDEX idx_employee_history_employee ON archive.employee_history(employee_id);
CREATE INDEX idx_project_history_project ON archive.project_history(project_id);

GRANT USAGE ON SCHEMA archive TO app_admin, app_auditor;
GRANT SELECT ON ALL TABLES IN SCHEMA archive TO app_auditor;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA archive TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA archive TO app_admin;