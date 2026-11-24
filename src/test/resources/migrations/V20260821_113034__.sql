-- ============================================================
-- COMPLEX MIGRATION SCRIPT: Company Analytics Platform
-- Creates a new database, multiple tables, roles/users and permissions
-- ============================================================

DROP DATABASE IF EXISTS company_analytics_db;
CREATE DATABASE company_analytics_db;

-- ============================================================
-- ROLE / USER MANAGEMENT SECTION
-- ============================================================

DROP ROLE IF EXISTS hr_admin_role;
CREATE ROLE hr_admin_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS finance_user_role;
CREATE ROLE finance_user_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS readonly_analyst_role;
CREATE ROLE readonly_analyst_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_service_account;
CREATE ROLE app_service_account WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

COMMIT;

-- ============================================================
-- TABLE SECTION: DEPARTMENTS
-- ============================================================

DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS invoice_items;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS clients;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    department_code VARCHAR(20) NOT NULL,
    location_city VARCHAR(100),
    location_country VARCHAR(100),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- TABLE SECTION: EMPLOYEES
-- ============================================================

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone_number VARCHAR(30),
    department_id INTEGER,
    hire_date DATE NOT NULL,
    salary NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- TABLE SECTION: PROJECTS
-- ============================================================

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    department_id INTEGER,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(14,2) DEFAULT 0.00,
    project_status VARCHAR(50) DEFAULT 'PLANNED',
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- TABLE SECTION: EMPLOYEE_PROJECTS (JUNCTION TABLE)
-- ============================================================

CREATE TABLE employee_projects (
    employee_id INTEGER NOT NULL,
    project_id INTEGER NOT NULL,
    role_name VARCHAR(100) NOT NULL,
    assigned_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    hours_allocated NUMERIC(6,2) DEFAULT 0.00,
    PRIMARY KEY (employee_id, project_id)
);

-- ============================================================
-- TABLE SECTION: CLIENTS
-- ============================================================

CREATE TABLE clients (
    client_id SERIAL PRIMARY KEY,
    client_name VARCHAR(200) NOT NULL,
    contact_email VARCHAR(255),
    contact_phone VARCHAR(30),
    billing_address TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- TABLE SECTION: INVOICES
-- ============================================================

CREATE TABLE invoices (
    invoice_id SERIAL PRIMARY KEY,
    client_id INTEGER NOT NULL,
    invoice_number VARCHAR(50) NOT NULL,
    invoice_date DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date DATE,
    total_amount NUMERIC(14,2) DEFAULT 0.00,
    status VARCHAR(50) DEFAULT 'UNPAID',
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- TABLE SECTION: INVOICE_ITEMS
-- ============================================================

CREATE TABLE invoice_items (
    invoice_item_id SERIAL PRIMARY KEY,
    invoice_id INTEGER NOT NULL,
    description VARCHAR(500) NOT NULL,
    quantity NUMERIC(10,2) NOT NULL DEFAULT 1,
    unit_price NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(14,2) DEFAULT 0.00
);

-- ============================================================
-- TABLE SECTION: AUDIT LOGS
-- ============================================================

CREATE TABLE audit_logs (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(150) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    changed_by VARCHAR(150),
    changed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);

COMMIT;

-- ============================================================
-- FOREIGN KEY CONSTRAINTS (ADDED SEPARATELY, AUTO COMMIT)
-- ============================================================

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_employee_projects_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_employee_projects_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

ALTER TABLE invoices
    ADD CONSTRAINT fk_invoices_client
    FOREIGN KEY (client_id) REFERENCES clients (client_id);

ALTER TABLE invoice_items
    ADD CONSTRAINT fk_invoice_items_invoice
    FOREIGN KEY (invoice_id) REFERENCES invoices (invoice_id);

COMMIT;

-- ============================================================
-- ADDITIONAL COLUMN ADJUSTMENTS VIA ALTER TABLE
-- ============================================================

ALTER TABLE employees
    ADD COLUMN manager_id INTEGER;

ALTER TABLE departments
    ADD COLUMN annual_budget NUMERIC(16,2) DEFAULT 0.00;

ALTER TABLE clients
    ADD COLUMN industry_type VARCHAR(100);

ALTER TABLE invoices
    ADD COLUMN payment_method VARCHAR(50);

COMMIT;

-- ============================================================
-- PERMISSIONS SECTION: REVOKE DEFAULT PUBLIC ACCESS
-- ============================================================

REVOKE ALL PRIVILEGES ON TABLE departments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE employees FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE employee_projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE clients FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE invoices FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE invoice_items FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE audit_logs FROM PUBLIC;

-- ============================================================
-- PERMISSIONS SECTION: GRANT FULL ACCESS TO HR ADMIN ROLE
-- ============================================================

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO hr_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO hr_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO hr_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_projects TO hr_admin_role;
GRANT SELECT ON TABLE audit_logs TO hr_admin_role;

-- ============================================================
-- PERMISSIONS SECTION: GRANT FINANCE ACCESS
-- ============================================================

GRANT SELECT, INSERT, UPDATE ON TABLE clients TO finance_user_role;
GRANT SELECT, INSERT, UPDATE ON TABLE invoices TO finance_user_role;
GRANT SELECT, INSERT, UPDATE ON TABLE invoice_items TO finance_user_role;
GRANT SELECT ON TABLE departments TO finance_user_role;

-- ============================================================
-- PERMISSIONS SECTION: GRANT READONLY ANALYST ACCESS
-- ============================================================

GRANT SELECT ON TABLE departments TO readonly_analyst_role;
GRANT SELECT ON TABLE employees TO readonly_analyst_role;
GRANT SELECT ON TABLE projects TO readonly_analyst_role;
GRANT SELECT ON TABLE employee_projects TO readonly_analyst_role;
GRANT SELECT ON TABLE clients TO readonly_analyst_role;
GRANT SELECT ON TABLE invoices TO readonly_analyst_role;
GRANT SELECT ON TABLE invoice_items TO readonly_analyst_role;
GRANT SELECT ON TABLE audit_logs TO readonly_analyst_role;

-- ============================================================
-- PERMISSIONS SECTION: SERVICE ACCOUNT FULL AUTOMATION ACCESS
-- ============================================================

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO app_service_account;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO app_service_account;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_service_account;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_projects TO app_service_account;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE clients TO app_service_account;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE invoices TO app_service_account;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE invoice_items TO app_service_account;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO app_service_account;

COMMIT;