-- ============================================================
-- STEP 1: DROP EXISTING TABLES (reverse dependency order)
-- ============================================================
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS clients;
DROP TABLE IF EXISTS departments;

-- ============================================================
-- STEP 2: DROP EXISTING ROLES AND USERS IF THEY ALREADY EXIST
-- ============================================================
DROP ROLE IF EXISTS hr_manager_user;
DROP ROLE IF EXISTS project_lead_user;
DROP ROLE IF EXISTS readonly_user;
DROP ROLE IF EXISTS app_read_role;
DROP ROLE IF EXISTS app_write_role;
DROP ROLE IF EXISTS db_admin_role;

-- ============================================================
-- STEP 3: CREATE ROLES AND USERS WITH APPROPRIATE ATTRIBUTES
-- ============================================================
CREATE ROLE db_admin_role WITH NOLOGIN CREATEDB CREATEROLE;
CREATE ROLE app_read_role WITH NOLOGIN;
CREATE ROLE app_write_role WITH NOLOGIN;

CREATE ROLE hr_manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' IN ROLE app_write_role VALID UNTIL 'infinity';
CREATE ROLE project_lead_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' IN ROLE app_write_role;
CREATE ROLE readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' IN ROLE app_read_role CONNECTION LIMIT 10;

-- ============================================================
-- STEP 4: CREATE TABLES WITH LONG, DETAILED DEFINITIONS
-- ============================================================
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_code CHAR(5) NOT NULL UNIQUE,
    annual_budget NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (annual_budget >= 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES departments(department_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE CHECK (email ~ '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$'),
    phone_number VARCHAR(20),
    job_title VARCHAR(120) NOT NULL DEFAULT 'Staff',
    salary NUMERIC(12,2) NOT NULL CHECK (salary > 0),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    termination_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id) ON DELETE RESTRICT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_termination_after_hire CHECK (termination_date IS NULL OR termination_date > hire_date)
);

CREATE TABLE clients (
    client_id SERIAL PRIMARY KEY,
    company_name VARCHAR(200) NOT NULL,
    contact_first_name VARCHAR(100),
    contact_last_name VARCHAR(100),
    contact_email VARCHAR(255) NOT NULL,
    contact_phone VARCHAR(20),
    industry VARCHAR(100),
    credit_limit NUMERIC(14,2) NOT NULL DEFAULT 10000.00 CHECK (credit_limit >= 0),
    onboarded_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    department_id INTEGER NOT NULL REFERENCES departments(department_id) ON DELETE CASCADE,
    client_id INTEGER REFERENCES clients(client_id) ON DELETE RESTRICT,
    project_lead_id INTEGER REFERENCES employees(employee_id) ON DELETE RESTRICT,
    start_date DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (budget >= 0),
    status VARCHAR(30) NOT NULL DEFAULT 'planning' CHECK (status IN ('planning','active','on_hold','completed','cancelled')),
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_project_dates CHECK (end_date IS NULL OR end_date >= start_date)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id) ON DELETE CASCADE,
    assigned_employee_id INTEGER REFERENCES employees(employee_id) ON DELETE RESTRICT,
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    priority SMALLINT NOT NULL DEFAULT 3 CHECK (priority BETWEEN 1 AND 5),
    status VARCHAR(30) NOT NULL DEFAULT 'open' CHECK (status IN ('open','in_progress','blocked','completed','cancelled')),
    estimated_hours NUMERIC(6,2) CHECK (estimated_hours >= 0),
    due_date DATE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    completed_at TIMESTAMP WITHOUT TIME ZONE
);

CREATE TABLE invoices (
    invoice_id SERIAL PRIMARY KEY,
    client_id INTEGER NOT NULL REFERENCES clients(client_id) ON DELETE RESTRICT,
    project_id INTEGER REFERENCES projects(project_id) ON DELETE RESTRICT,
    invoice_number VARCHAR(50) NOT NULL UNIQUE,
    amount_due NUMERIC(14,2) NOT NULL CHECK (amount_due >= 0),
    amount_paid NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (amount_paid >= 0),
    issued_date DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date DATE NOT NULL,
    payment_status VARCHAR(30) NOT NULL DEFAULT 'unpaid' CHECK (payment_status IN ('unpaid','partial','paid','overdue','cancelled')),
    CONSTRAINT chk_invoice_dates CHECK (due_date >= issued_date),
    CONSTRAINT chk_payment_amount CHECK (amount_paid <= amount_due)
);

CREATE TABLE audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL CHECK (operation_type IN ('INSERT','UPDATE','DELETE')),
    performed_by INTEGER REFERENCES employees(employee_id) ON DELETE RESTRICT,
    performed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);

-- ============================================================
-- STEP 5: GRANT AND REVOKE PERMISSIONS FOR ROLES AND USERS
-- ============================================================
GRANT USAGE ON SCHEMA public TO app_read_role, app_write_role, db_admin_role;

GRANT SELECT ON departments, employees, clients, projects, tasks, invoices, audit_log TO app_read_role;

GRANT SELECT, INSERT, UPDATE ON departments, employees, clients, projects, tasks, invoices TO app_write_role;
GRANT SELECT, INSERT ON audit_log TO app_write_role;

GRANT ALL PRIVILEGES ON departments, employees, clients, projects, tasks, invoices, audit_log TO db_admin_role;

GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq, employees_employee_id_seq, clients_client_id_seq, projects_project_id_seq, tasks_task_id_seq, invoices_invoice_id_seq, audit_log_audit_id_seq TO app_write_role;

GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_manager_user;
GRANT SELECT, UPDATE ON departments TO hr_manager_user;

GRANT SELECT, INSERT, UPDATE ON projects, tasks TO project_lead_user;
GRANT SELECT ON employees, departments, clients TO project_lead_user;

GRANT SELECT ON departments, employees, clients, projects, tasks, invoices TO readonly_user;

REVOKE INSERT, UPDATE, DELETE ON departments, clients FROM readonly_user;
REVOKE ALL ON audit_log FROM readonly_user;