-- ============================================================
-- COMPLEX MIGRATION SCRIPT: HR / PROJECT MANAGEMENT PLATFORM
-- Target: PostgreSQL 16
-- ============================================================

-- ------------------------------------------------------------
-- SECTION 1: DATABASE CREATION
-- ------------------------------------------------------------
DROP DATABASE IF EXISTS company_analytics_db;
CREATE DATABASE company_analytics_db;

COMMIT;

-- ------------------------------------------------------------
-- SECTION 2: ROLE / USER MANAGEMENT
-- ------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin;
CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_writer;
CREATE ROLE app_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS reporting_user;
CREATE ROLE reporting_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

COMMIT;

-- ------------------------------------------------------------
-- SECTION 3: TABLE CLEANUP (Reverse Dependency Order)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;

COMMIT;

-- ------------------------------------------------------------
-- SECTION 4: CORE TABLE DEFINITIONS
-- ------------------------------------------------------------

CREATE TABLE departments (
    department_id     SERIAL PRIMARY KEY,
    department_name    VARCHAR(100) NOT NULL,
    location           VARCHAR(150),
    annual_budget      NUMERIC(16,2),
    created_at         TIMESTAMP NOT NULL DEFAULT now(),
    updated_at         TIMESTAMP NOT NULL DEFAULT now()
);

CREATE TABLE employees (
    employee_id        SERIAL PRIMARY KEY,
    first_name         VARCHAR(80) NOT NULL,
    last_name          VARCHAR(80) NOT NULL,
    email              VARCHAR(150) NOT NULL UNIQUE,
    phone_number       VARCHAR(30),
    hire_date          DATE NOT NULL DEFAULT CURRENT_DATE,
    salary             NUMERIC(12,2),
    department_id      INTEGER,
    manager_id         INTEGER,
    is_active          BOOLEAN NOT NULL DEFAULT TRUE,
    created_at         TIMESTAMP NOT NULL DEFAULT now()
);

CREATE TABLE projects (
    project_id         SERIAL PRIMARY KEY,
    project_name       VARCHAR(120) NOT NULL,
    project_description TEXT,
    budget             NUMERIC(14,2),
    start_date         DATE,
    end_date           DATE,
    department_id      INTEGER,
    status             VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    created_at         TIMESTAMP NOT NULL DEFAULT now()
);

CREATE TABLE employee_projects (
    employee_id            INTEGER NOT NULL,
    project_id             INTEGER NOT NULL,
    role_in_project        VARCHAR(100),
    allocation_percentage  NUMERIC(5,2),
    assigned_on            DATE NOT NULL DEFAULT CURRENT_DATE,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE audit_log (
    audit_id           BIGSERIAL PRIMARY KEY,
    table_name         VARCHAR(100) NOT NULL,
    operation_type     VARCHAR(20) NOT NULL,
    changed_by         VARCHAR(100),
    changed_at         TIMESTAMP NOT NULL DEFAULT now(),
    old_data           TEXT,
    new_data           TEXT
);

COMMIT;

-- ------------------------------------------------------------
-- SECTION 5: FOREIGN KEY CONSTRAINTS (AUTOCOMMIT DDL)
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
    ADD CONSTRAINT fk_ep_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_ep_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

COMMIT;

-- ------------------------------------------------------------
-- SECTION 6: SUPPLEMENTARY BILLING TABLES
-- ------------------------------------------------------------

DROP TABLE IF EXISTS invoice_items;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS clients;

CREATE TABLE clients (
    client_id          SERIAL PRIMARY KEY,
    client_name        VARCHAR(150) NOT NULL,
    contact_email      VARCHAR(150),
    contact_phone      VARCHAR(30),
    created_at         TIMESTAMP NOT NULL DEFAULT now()
);

CREATE TABLE invoices (
    invoice_id         SERIAL PRIMARY KEY,
    client_id          INTEGER,
    invoice_date       DATE NOT NULL DEFAULT CURRENT_DATE,
    total_amount       NUMERIC(14,2) NOT NULL DEFAULT 0,
    is_paid            BOOLEAN NOT NULL DEFAULT FALSE,
    created_at         TIMESTAMP NOT NULL DEFAULT now()
);

CREATE TABLE invoice_items (
    invoice_item_id    SERIAL PRIMARY KEY,
    invoice_id         INTEGER,
    project_id         INTEGER,
    description        VARCHAR(255),
    quantity           NUMERIC(10,2) NOT NULL DEFAULT 1,
    unit_price         NUMERIC(12,2) NOT NULL DEFAULT 0
);

COMMIT;

ALTER TABLE invoices
    ADD CONSTRAINT fk_invoices_client
    FOREIGN KEY (client_id) REFERENCES clients (client_id);

ALTER TABLE invoice_items
    ADD CONSTRAINT fk_invoice_items_invoice
    FOREIGN KEY (invoice_id) REFERENCES invoices (invoice_id);

ALTER TABLE invoice_items
    ADD CONSTRAINT fk_invoice_items_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

COMMIT;

-- ------------------------------------------------------------
-- SECTION 7: PERMISSION MANAGEMENT
-- ------------------------------------------------------------

REVOKE ALL PRIVILEGES ON departments, employees, projects, employee_projects, audit_log, clients, invoices, invoice_items
    FROM app_readonly, app_writer, reporting_user;

GRANT CONNECT ON DATABASE company_analytics_db TO hr_admin, app_readonly, app_writer, reporting_user;

GRANT ALL PRIVILEGES ON departments, employees, projects, employee_projects, audit_log, clients, invoices, invoice_items TO hr_admin;

GRANT SELECT ON departments, employees, projects, employee_projects, clients, invoices, invoice_items TO app_readonly;
GRANT SELECT ON departments, employees, projects, invoices TO reporting_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments, employees, projects, employee_projects, clients, invoices, invoice_items TO app_writer;
GRANT SELECT, INSERT ON audit_log TO app_writer, hr_admin;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_admin, app_writer;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_readonly;

COMMIT;