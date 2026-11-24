-- ============================================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates a full company management schema, roles/users and permissions
-- Target: PostgreSQL 16
-- ============================================================================

-- ----------------------------------------------------------------------------
-- SECTION 1: CLEAN UP EXISTING OBJECTS (IDEMPOTENT DROPS)
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS invoice_items;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS clients;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;

-- ----------------------------------------------------------------------------
-- SECTION 2: CORE ORGANIZATIONAL TABLES
-- ----------------------------------------------------------------------------
CREATE TABLE departments (
    department_id     SERIAL PRIMARY KEY,
    department_name   VARCHAR(150) NOT NULL,
    department_code   VARCHAR(20) NOT NULL UNIQUE,
    budget             NUMERIC(14,2) DEFAULT 0.00,
    created_at         TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at         TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE employees (
    employee_id        SERIAL PRIMARY KEY,
    first_name          VARCHAR(80) NOT NULL,
    last_name           VARCHAR(80) NOT NULL,
    email                VARCHAR(150) NOT NULL UNIQUE,
    phone_number         VARCHAR(30),
    hire_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    salary               NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    department_id       INTEGER,
    manager_id           INTEGER,
    is_active            BOOLEAN NOT NULL DEFAULT TRUE,
    created_at           TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at           TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE clients (
    client_id           SERIAL PRIMARY KEY,
    client_name          VARCHAR(200) NOT NULL,
    contact_email         VARCHAR(150),
    contact_phone         VARCHAR(30),
    billing_address       TEXT,
    industry_sector       VARCHAR(100),
    created_at            TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at            TIMESTAMP NOT NULL DEFAULT NOW()
);

-- ----------------------------------------------------------------------------
-- SECTION 3: PROJECT AND TASK MANAGEMENT TABLES
-- ----------------------------------------------------------------------------
CREATE TABLE projects (
    project_id           SERIAL PRIMARY KEY,
    project_name           VARCHAR(200) NOT NULL,
    project_description    TEXT,
    client_id              INTEGER,
    department_id          INTEGER,
    start_date              DATE,
    end_date                DATE,
    project_status           VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    project_budget           NUMERIC(14,2) DEFAULT 0.00,
    created_at               TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at               TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE tasks (
    task_id                SERIAL PRIMARY KEY,
    project_id               INTEGER,
    assigned_employee_id     INTEGER,
    task_name                 VARCHAR(200) NOT NULL,
    task_description           TEXT,
    task_priority               VARCHAR(20) NOT NULL DEFAULT 'MEDIUM',
    task_status                  VARCHAR(20) NOT NULL DEFAULT 'OPEN',
    due_date                      DATE,
    created_at                    TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at                    TIMESTAMP NOT NULL DEFAULT NOW()
);

-- ----------------------------------------------------------------------------
-- SECTION 4: BILLING / FINANCE TABLES
-- ----------------------------------------------------------------------------
CREATE TABLE invoices (
    invoice_id              SERIAL PRIMARY KEY,
    project_id                INTEGER,
    client_id                  INTEGER,
    invoice_number               VARCHAR(50) NOT NULL UNIQUE,
    issue_date                    DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date                       DATE,
    total_amount                    NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    is_paid                          BOOLEAN NOT NULL DEFAULT FALSE,
    created_at                       TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at                       TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE invoice_items (
    invoice_item_id          SERIAL PRIMARY KEY,
    invoice_id                 INTEGER,
    item_description              VARCHAR(300) NOT NULL,
    quantity                       INTEGER NOT NULL DEFAULT 1,
    unit_price                      NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    line_total                       NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    created_at                        TIMESTAMP NOT NULL DEFAULT NOW()
);

-- ----------------------------------------------------------------------------
-- SECTION 5: AUDIT LOG TABLE
-- ----------------------------------------------------------------------------
CREATE TABLE audit_logs (
    audit_log_id             BIGSERIAL PRIMARY KEY,
    affected_table_name          VARCHAR(100) NOT NULL,
    operation_type                 VARCHAR(20) NOT NULL,
    changed_by_user                 VARCHAR(150),
    changed_at                       TIMESTAMP NOT NULL DEFAULT NOW(),
    old_row_data                      TEXT,
    new_row_data                       TEXT
);

-- ----------------------------------------------------------------------------
-- SECTION 6: FOREIGN KEY RELATIONSHIPS (AUTOCOMMIT ALTER TABLE STATEMENTS)
-- ----------------------------------------------------------------------------
ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES employees (employee_id);

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_client
    FOREIGN KEY (client_id) REFERENCES clients (client_id);

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE tasks
    ADD CONSTRAINT fk_tasks_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

ALTER TABLE tasks
    ADD CONSTRAINT fk_tasks_employee
    FOREIGN KEY (assigned_employee_id) REFERENCES employees (employee_id);

ALTER TABLE invoices
    ADD CONSTRAINT fk_invoices_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

ALTER TABLE invoices
    ADD CONSTRAINT fk_invoices_client
    FOREIGN KEY (client_id) REFERENCES clients (client_id);

ALTER TABLE invoice_items
    ADD CONSTRAINT fk_invoice_items_invoice
    FOREIGN KEY (invoice_id) REFERENCES invoices (invoice_id);

-- ----------------------------------------------------------------------------
-- SECTION 7: ROLE / USER MANAGEMENT (IDEMPOTENT)
-- ----------------------------------------------------------------------------
DROP ROLE IF EXISTS app_admin_user;
CREATE ROLE app_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

DROP ROLE IF EXISTS app_readonly_user;
CREATE ROLE app_readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_reporting_user;
CREATE ROLE app_reporting_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_billing_user;
CREATE ROLE app_billing_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ----------------------------------------------------------------------------
-- SECTION 8: PERMISSION GRANTS
-- ----------------------------------------------------------------------------
GRANT USAGE ON SCHEMA public TO app_admin_user;
GRANT USAGE ON SCHEMA public TO app_readonly_user;
GRANT USAGE ON SCHEMA public TO app_reporting_user;
GRANT USAGE ON SCHEMA public TO app_billing_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin_user;

GRANT SELECT ON departments TO app_readonly_user;
GRANT SELECT ON employees TO app_readonly_user;
GRANT SELECT ON clients TO app_readonly_user;
GRANT SELECT ON projects TO app_readonly_user;
GRANT SELECT ON tasks TO app_readonly_user;
GRANT SELECT ON invoices TO app_readonly_user;
GRANT SELECT ON invoice_items TO app_readonly_user;
GRANT SELECT ON audit_logs TO app_readonly_user;

GRANT SELECT ON departments TO app_reporting_user;
GRANT SELECT ON employees TO app_reporting_user;
GRANT SELECT ON projects TO app_reporting_user;
GRANT SELECT ON tasks TO app_reporting_user;
GRANT SELECT ON invoices TO app_reporting_user;
GRANT SELECT ON invoice_items TO app_reporting_user;

GRANT SELECT, INSERT, UPDATE ON invoices TO app_billing_user;
GRANT SELECT, INSERT, UPDATE ON invoice_items TO app_billing_user;
GRANT SELECT ON clients TO app_billing_user;
GRANT SELECT ON projects TO app_billing_user;

GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO app_admin_user;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO app_admin_user;
GRANT USAGE, SELECT ON SEQUENCE clients_client_id_seq TO app_admin_user;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO app_admin_user;
GRANT USAGE, SELECT ON SEQUENCE tasks_task_id_seq TO app_admin_user;
GRANT USAGE, SELECT ON SEQUENCE invoices_invoice_id_seq TO app_billing_user;
GRANT USAGE, SELECT ON SEQUENCE invoice_items_invoice_item_id_seq TO app_billing_user;

REVOKE ALL PRIVILEGES ON audit_logs FROM app_billing_user;
REVOKE ALL PRIVILEGES ON audit_logs FROM app_reporting_user;