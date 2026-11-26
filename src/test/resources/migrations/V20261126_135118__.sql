DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_auth;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS client_contacts;
DROP TABLE IF EXISTS invoice_items;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS clients;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS report_viewer;
CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    location_region VARCHAR(100),
    manager_name VARCHAR(255),
    budget_limit NUMERIC(15, 2)
);
CREATE TABLE employee_profiles (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50),
    job_title VARCHAR(100),
    performance_rating SMALLINT,
    manager_id INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    dept_id INTEGER REFERENCES departments(dept_id),
    priority SMALLINT,
    internal_ref_id VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_profiles(emp_id),
    role_type VARCHAR(100),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employee_profiles(emp_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    dependency_task_id INTEGER
);
CREATE TABLE clients (
    client_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255),
    tax_id VARCHAR(50),
    registration_date DATE,
    contact_email VARCHAR(255),
    account_manager_id INTEGER REFERENCES employee_profiles(emp_id),
    status VARCHAR(50)
);
CREATE TABLE client_contacts (
    contact_id SERIAL PRIMARY KEY,
    client_id INTEGER REFERENCES clients(client_id),
    full_name VARCHAR(255),
    phone_number VARCHAR(50),
    email VARCHAR(255),
    is_primary BOOLEAN DEFAULT FALSE
);
CREATE TABLE invoices (
    invoice_id SERIAL PRIMARY KEY,
    client_id INTEGER REFERENCES clients(client_id),
    issue_date DATE,
    due_date DATE,
    total_amount NUMERIC(15, 2),
    currency_code VARCHAR(3),
    payment_status VARCHAR(50),
    notes TEXT
);
CREATE TABLE invoice_items (
    item_id SERIAL PRIMARY KEY,
    invoice_id INTEGER REFERENCES invoices(invoice_id),
    description TEXT,
    quantity INTEGER,
    unit_price NUMERIC(15, 2),
    tax_rate NUMERIC(5, 2)
);
CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE,
    password_hash VARCHAR(512),
    last_login TIMESTAMP,
    failed_attempts INTEGER DEFAULT 0,
    is_locked BOOLEAN DEFAULT FALSE,
    role_name VARCHAR(50)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    entity_name VARCHAR(100),
    entity_id INTEGER,
    action_type VARCHAR(50),
    performed_by VARCHAR(100),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT
);
GRANT SELECT, INSERT, UPDATE ON departments TO app_manager;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO app_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_manager;
GRANT SELECT, INSERT, UPDATE ON clients TO app_manager;
GRANT SELECT, INSERT, UPDATE ON client_contacts TO app_manager;
GRANT SELECT, INSERT, UPDATE ON invoices TO app_manager;
GRANT SELECT, INSERT, UPDATE ON invoice_items TO app_manager;
GRANT SELECT ON departments TO report_viewer;
GRANT SELECT ON employee_profiles TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_members TO report_viewer;
GRANT SELECT ON project_tasks TO report_viewer;
GRANT SELECT ON clients TO report_viewer;
GRANT SELECT ON invoices TO report_viewer;
GRANT SELECT ON invoice_items TO report_viewer;
INSERT INTO departments (name, code, budget_limit) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget_limit) VALUES ('Human Resources', 'HR', 100000.00);
INSERT INTO departments (name, code, budget_limit) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO employee_profiles (first_name, last_name, email, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 'Software Engineer');
INSERT INTO employee_profiles (first_name, last_name, email, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 'HR Manager');
INSERT INTO projects (name, status, priority) VALUES ('Cloud Migration', 'IN_PROGRESS', 1);
INSERT INTO projects (name, status, priority) VALUES ('Internal Audit', 'PENDING', 2);
INSERT INTO clients (company_name, status) VALUES ('Global Tech Corp', 'ACTIVE');
INSERT INTO users_auth (username, role_name) VALUES ('admin', 'SUPERUSER');
INSERT INTO users_auth (username, role_name) VALUES ('viewer', 'READ_ONLY');