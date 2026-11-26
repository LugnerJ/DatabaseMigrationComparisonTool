DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_roles;
DROP TABLE IF EXISTS company_meta;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_settings;
DROP TABLE IF EXISTS client_contacts;
DROP TABLE IF EXISTS billable_hours;
DROP TABLE IF EXISTS invoice_items;
DROP TABLE IF EXISTS invoices;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1,
    hire_date DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    status TEXT DEFAULT 'planning',
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    priority INTEGER DEFAULT 0,
    due_date TIMESTAMP,
    assigned_user_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    content TEXT NOT NULL,
    author_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    hours_allocated INTEGER
);
CREATE TABLE company_meta (
    meta_key TEXT PRIMARY KEY,
    meta_value TEXT
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type TEXT,
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
CREATE TABLE system_settings (
    setting_id SERIAL PRIMARY KEY,
    key_name TEXT UNIQUE,
    setting_value TEXT
);
CREATE TABLE client_contacts (
    contact_id SERIAL PRIMARY KEY,
    client_name TEXT,
    email_address TEXT,
    phone_number TEXT
);
CREATE TABLE billable_hours (
    record_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    hours_spent NUMERIC(5, 2),
    logged_date DATE
);
CREATE TABLE invoices (
    invoice_id SERIAL PRIMARY KEY,
    client_id INTEGER REFERENCES client_contacts(contact_id),
    total_amount NUMERIC(15, 2),
    issued_date DATE
);
CREATE TABLE invoice_items (
    item_id SERIAL PRIMARY KEY,
    invoice_id INTEGER REFERENCES invoices(invoice_id),
    description TEXT,
    price NUMERIC(15, 2)
);
CREATE TABLE employee_roles (
    role_id SERIAL PRIMARY KEY,
    role_name TEXT UNIQUE,
    permissions_mask INTEGER
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON audit_logs TO project_manager;
GRANT SELECT ON users TO developer_user;
GRANT SELECT, INSERT ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT, INSERT ON billable_hours TO developer_user;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN full_name TEXT;
ALTER TABLE projects ADD COLUMN priority_level TEXT;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN location_code TEXT;
ALTER TABLE billable_hours ADD COLUMN approved BOOLEAN DEFAULT FALSE;
ALTER TABLE client_contacts ADD COLUMN notes TEXT;
ALTER TABLE system_settings ADD COLUMN description TEXT;
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE invoices ADD COLUMN status_code TEXT;
ALTER TABLE invoice_items ADD COLUMN quantity INTEGER;
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;
ALTER TABLE employee_roles ADD COLUMN salary_grade INTEGER;
ALTER TABLE company_meta ADD COLUMN last_updated_by TEXT;
ALTER TABLE departments ADD COLUMN manager_email TEXT;
ALTER TABLE users ADD COLUMN phone_contact TEXT;
ALTER TABLE projects ADD COLUMN client_ref_id INTEGER;
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN user_triggered_by INTEGER;
ALTER TABLE system_settings ADD COLUMN is_editable BOOLEAN DEFAULT TRUE;
ALTER TABLE client_contacts ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE billable_hours ADD COLUMN worker_id INTEGER;
ALTER TABLE invoices ADD COLUMN payment_due_date DATE;
ALTER TABLE invoice_items ADD COLUMN tax_rate NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE employee_roles ADD COLUMN department_access_level INTEGER;
ALTER TABLE company_meta ADD COLUMN version_number TEXT;