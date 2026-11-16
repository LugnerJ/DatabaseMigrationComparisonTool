-- =========================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates a new database, roles/users, schema, tables,
-- foreign keys, indexes and grants/revokes permissions.
-- =========================================================

-- -----------------------------------------------------
-- 1. DATABASE CREATION
-- -----------------------------------------------------
DROP DATABASE IF EXISTS company_db;
CREATE DATABASE company_db;

-- -----------------------------------------------------
-- 2. ROLE / USER MANAGEMENT
-- -----------------------------------------------------
DROP ROLE IF EXISTS hr_admin;
CREATE ROLE hr_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS project_manager;
CREATE ROLE project_manager LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS readonly_user;
CREATE ROLE readonly_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_service;
CREATE ROLE app_service LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- -----------------------------------------------------
-- 3. SCHEMA CREATION
-- -----------------------------------------------------
DROP SCHEMA IF EXISTS corp CASCADE;
CREATE SCHEMA corp;

BEGIN;

-- -----------------------------------------------------
-- 4. TABLE: departments
-- -----------------------------------------------------
DROP TABLE IF EXISTS corp.departments CASCADE;
CREATE TABLE corp.departments (
    department_id       BIGSERIAL PRIMARY KEY,
    department_name     VARCHAR(150) NOT NULL,
    department_location VARCHAR(200),
    department_budget   NUMERIC(14,2) DEFAULT 0,
    created_at           TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at           TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- -----------------------------------------------------
-- 5. TABLE: employees
-- -----------------------------------------------------
DROP TABLE IF EXISTS corp.employees CASCADE;
CREATE TABLE corp.employees (
    employee_id     BIGSERIAL PRIMARY KEY,
    first_name      VARCHAR(100) NOT NULL,
    last_name       VARCHAR(100) NOT NULL,
    email           VARCHAR(255) NOT NULL UNIQUE,
    hire_date       DATE NOT NULL DEFAULT CURRENT_DATE,
    salary          NUMERIC(12,2) NOT NULL DEFAULT 0,
    department_id   BIGINT,
    manager_id      BIGINT,
    created_at      TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- -----------------------------------------------------
-- 6. TABLE: projects
-- -----------------------------------------------------
DROP TABLE IF EXISTS corp.projects CASCADE;
CREATE TABLE corp.projects (
    project_id      BIGSERIAL PRIMARY KEY,
    project_name    VARCHAR(200) NOT NULL,
    start_date      DATE NOT NULL,
    end_date        DATE,
    project_budget  NUMERIC(14,2) DEFAULT 0,
    department_id   BIGINT,
    created_at      TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- -----------------------------------------------------
-- 7. TABLE: employee_projects (many-to-many)
-- -----------------------------------------------------
DROP TABLE IF EXISTS corp.employee_projects CASCADE;
CREATE TABLE corp.employee_projects (
    employee_id    BIGINT NOT NULL,
    project_id     BIGINT NOT NULL,
    role_in_project VARCHAR(100),
    assigned_date  DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (employee_id, project_id)
);

-- -----------------------------------------------------
-- 8. TABLE: clients
-- -----------------------------------------------------
DROP TABLE IF EXISTS corp.clients CASCADE;
CREATE TABLE corp.clients (
    client_id       BIGSERIAL PRIMARY KEY,
    client_name     VARCHAR(200) NOT NULL,
    contact_email   VARCHAR(255),
    contact_phone   VARCHAR(50),
    address         TEXT,
    created_at      TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- -----------------------------------------------------
-- 9. TABLE: invoices
-- -----------------------------------------------------
DROP TABLE IF EXISTS corp.invoices CASCADE;
CREATE TABLE corp.invoices (
    invoice_id      BIGSERIAL PRIMARY KEY,
    client_id       BIGINT NOT NULL,
    project_id      BIGINT,
    amount          NUMERIC(14,2) NOT NULL DEFAULT 0,
    issued_date     DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date        DATE,
    status          VARCHAR(50) DEFAULT 'PENDING',
    created_at      TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- -----------------------------------------------------
-- 10. TABLE: audit_log
-- -----------------------------------------------------
DROP TABLE IF EXISTS corp.audit_log CASCADE;
CREATE TABLE corp.audit_log (
    audit_id        BIGSERIAL PRIMARY KEY,
    table_name      VARCHAR(100) NOT NULL,
    operation       VARCHAR(20) NOT NULL,
    changed_by      VARCHAR(100),
    changed_at      TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_data        TEXT,
    new_data        TEXT
);

COMMIT;

-- -----------------------------------------------------
-- 11. FOREIGN KEY CONSTRAINTS (AUTOCOMMIT ALTER TABLE)
-- -----------------------------------------------------
ALTER TABLE corp.employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES corp.departments (department_id) ON DELETE CASCADE;

ALTER TABLE corp.employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES corp.employees (employee_id);

ALTER TABLE corp.projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES corp.departments (department_id) ON DELETE CASCADE;

ALTER TABLE corp.employee_projects
    ADD CONSTRAINT fk_ep_employee
    FOREIGN KEY (employee_id) REFERENCES corp.employees (employee_id) ON DELETE CASCADE;

ALTER TABLE corp.employee_projects
    ADD CONSTRAINT fk_ep_project
    FOREIGN KEY (project_id) REFERENCES corp.projects (project_id) ON DELETE CASCADE;

ALTER TABLE corp.invoices
    ADD CONSTRAINT fk_invoices_client
    FOREIGN KEY (client_id) REFERENCES corp.clients (client_id) ON DELETE CASCADE;

ALTER TABLE corp.invoices
    ADD CONSTRAINT fk_invoices_project
    FOREIGN KEY (project_id) REFERENCES corp.projects (project_id);

-- -----------------------------------------------------
-- 12. INDEXES
-- -----------------------------------------------------
CREATE INDEX idx_employees_department ON corp.employees (department_id);
CREATE INDEX idx_employees_manager ON corp.employees (manager_id);
CREATE INDEX idx_projects_department ON corp.projects (department_id);
CREATE INDEX idx_invoices_client ON corp.invoices (client_id);
CREATE INDEX idx_invoices_project ON corp.invoices (project_id);
CREATE INDEX idx_audit_table_name ON corp.audit_log (table_name);

-- -----------------------------------------------------
-- 13. PERMISSIONS AND GRANTS
-- -----------------------------------------------------
GRANT CONNECT ON DATABASE company_db TO hr_admin, project_manager, readonly_user, app_service;

GRANT USAGE ON SCHEMA corp TO hr_admin, project_manager, readonly_user, app_service;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA corp TO hr_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA corp TO hr_admin;

GRANT SELECT, INSERT, UPDATE ON corp.projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON corp.employee_projects TO project_manager;
GRANT SELECT ON corp.employees TO project_manager;
GRANT SELECT ON corp.departments TO project_manager;
GRANT USAGE, SELECT ON corp.projects_project_id_seq TO project_manager;

GRANT SELECT ON corp.departments TO readonly_user;
GRANT SELECT ON corp.employees TO readonly_user;
GRANT SELECT ON corp.projects TO readonly_user;
GRANT SELECT ON corp.employee_projects TO readonly_user;
GRANT SELECT ON corp.clients TO readonly_user;
GRANT SELECT ON corp.invoices TO readonly_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON corp.clients TO app_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON corp.invoices TO app_service;
GRANT SELECT, INSERT ON corp.audit_log TO app_service;
GRANT USAGE, SELECT ON corp.invoices_invoice_id_seq TO app_service;
GRANT USAGE, SELECT ON corp.clients_client_id_seq TO app_service;
GRANT USAGE, SELECT ON corp.audit_log_audit_id_seq TO app_service;

REVOKE DELETE ON corp.employees FROM project_manager;
REVOKE ALL PRIVILEGES ON corp.audit_log FROM readonly_user;
REVOKE ALL PRIVILEGES ON corp.audit_log FROM project_manager;

-- -----------------------------------------------------
-- 14. SAMPLE DATA
-- -----------------------------------------------------
BEGIN;

INSERT INTO corp.departments (department_name, department_location, department_budget)
VALUES
    ('Engineering', 'Building A - Floor 3', 500000.00),
    ('Human Resources', 'Building B - Floor 1', 150000.00),
    ('Finance', 'Building A - Floor 5', 300000.00),
    ('Sales', 'Building C - Floor 2', 400000.00);

INSERT INTO corp.employees (first_name, last_name, email, hire_date, salary, department_id, manager_id)
VALUES
    ('Alice', 'Johnson', 'alice.johnson@corp.com', '2020-01-15', 95000.00, 1, NULL),
    ('Bob', 'Smith', 'bob.smith@corp.com', '2021-03-22', 78000.00, 1, 1),
    ('Carla', 'Diaz', 'carla.diaz@corp.com', '2019-07-11', 88000.00, 2, NULL),
    ('David', 'Lee', 'david.lee@corp.com', '2022-05-01', 65000.00, 3, NULL),
    ('Eva', 'Brown', 'eva.brown@corp.com', '2018-11-30', 105000.00, 4, NULL);

INSERT INTO corp.projects (project_name, start_date, end_date, project_budget, department_id)
VALUES
    ('Website Redesign', '2023-01-01', '2023-06-30', 75000.00, 1),
    ('Payroll System Upgrade', '2023-02-15', '2023-09-15', 120000.00, 3),
    ('Recruitment Drive', '2023-03-01', '2023-12-31', 40000.00, 2);

INSERT INTO corp.employee_projects (employee_id, project_id, role_in_project, assigned_date)
VALUES
    (1, 1, 'Lead Developer', '2023-01-05'),
    (2, 1, 'Backend Developer', '2023-01-10'),
    (4, 2, 'Financial Analyst', '2023-02-20'),
    (3, 3, 'HR Coordinator', '2023-03-05');

INSERT INTO corp.clients (client_name, contact_email, contact_phone, address)
VALUES
    ('Acme Corp', 'contact@acme.com', '123-456-7890', '123 Main Street, Springfield'),
    ('Globex Inc', 'info@globex.com', '987-654-3210', '456 Elm Street, Shelbyville');

INSERT INTO corp.invoices (client_id, project_id, amount, issued_date, due_date, status)
VALUES
    (1, 1, 15000.00, '2023-04-01', '2023-04-30', 'PAID'),
    (2, 2, 25000.00, '2023-05-01', '2023-05-31', 'PENDING');

COMMIT;

-- -----------------------------------------------------
-- 15. FINAL SANITY GRANTS FOR DEFAULT PUBLIC ROLE
-- -----------------------------------------------------
REVOKE ALL ON SCHEMA corp FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA corp FROM PUBLIC;