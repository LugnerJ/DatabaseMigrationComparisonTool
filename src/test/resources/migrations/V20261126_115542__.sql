DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS department_config;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS vendor_contracts;
DROP USER IF EXISTS service_app_user;

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    priority INT DEFAULT 0
);

CREATE TABLE department_config (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    max_budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    dept_id INT REFERENCES department_config(dept_id),
    status VARCHAR(50)
);

CREATE TABLE users_profiles (
    user_id INT PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_profiles(user_id),
    role VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INT REFERENCES users_profiles(user_id),
    estimated_hours INT,
    due_date TIMESTAMP
);

CREATE TABLE inventory_items (
    item_id INT PRIMARY KEY,
    sku VARCHAR(100) UNIQUE,
    category_id INT REFERENCES categories(category_id),
    stock_count INT,
    price NUMERIC(12, 2)
);

CREATE TABLE vendor_contracts (
    contract_id INT PRIMARY KEY,
    vendor_name VARCHAR(255),
    start_date DATE,
    expiry_date DATE,
    is_renewable BOOLEAN
);

CREATE TABLE system_logs (
    log_id INT PRIMARY KEY,
    event_type VARCHAR(50),
    description TEXT,
    severity INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_trails (
    audit_id INT PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(20),
    changed_by VARCHAR(50),
    change_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app_user;

INSERT INTO categories (category_id, name, priority) VALUES (1, 'Software Development', 10);
INSERT INTO categories (category_id, name, priority) VALUES (2, 'Infrastructure', 5);
INSERT INTO categories (category_id, name, priority) VALUES (3, 'Human Resources', 1);

INSERT INTO department_config (dept_id, dept_name, max_budget, is_active) VALUES (101, 'Engineering', 500000.00, TRUE);
INSERT INTO department_config (dept_id, dept_name, max_budget, is_active) VALUES (102, 'Operations', 250000.00, TRUE);

INSERT INTO users_profiles (user_id, username, email) VALUES (1, 'admin_user', 'admin@company.com');
INSERT INTO users_profiles (user_id, username, email) VALUES (2, 'dev_lead', 'lead@company.com');

INSERT INTO projects (project_id, title, start_date, end_date, budget, dept_id, status) 
VALUES (1, 'Cloud Migration', '2023-01-01', '2024-01-01', 100000.00, 101, 'IN_PROGRESS');

INSERT INTO project_members (member_id, project_id, user_id, role) VALUES (1, 1, 1, 'Manager');
INSERT INTO project_members (member_id, project_id, user_id, role) VALUES (2, 1, 2, 'Developer');

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, estimated_hours, due_date) 
VALUES (1, 1, 'Setup CI/CD', 2, 40, '2023-02-01 17:00:00');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, estimated_hours, due_date) 
VALUES (2, 1, 'Define Architecture', 1, 80, '2023-02-15 17:00:00');

INSERT INTO inventory_items (item_id, sku, category_id, stock_count, price) VALUES (1, 'SRV-001', 2, 10, 5000.00);
INSERT INTO inventory_items (item_id, sku, category_id, stock_count, price) VALUES (2, 'SRV-002', 2, 5, 7500.00);

INSERT INTO vendor_contracts (contract_id, vendor_name, start_date, expiry_date, is_renewable) 
VALUES (1, 'CloudProvider Inc', '2023-01-01', '2025-01-01', TRUE);

INSERT INTO system_logs (log_id, event_type, description, severity) 
VALUES (1, 'INFO', 'Database initialization complete.', 1);

INSERT INTO audit_trails (audit_id, table_name, operation, changed_by) 
VALUES (1, 'projects', 'INSERT', 'admin_user');

ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE users_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_value INT DEFAULT 3;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE inventory_items ADD COLUMN reorder_level INT DEFAULT 2;
ALTER TABLE inventory_items ADD COLUMN warehouse_id INT;
ALTER TABLE system_logs ADD COLUMN module_name VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE audit_trails ADD COLUMN old_value TEXT;
ALTER TABLE audit_trails ADD COLUMN new_value TEXT;
ALTER TABLE department_config ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE department_config ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE vendor_contracts ADD COLUMN renewal_date DATE;
ALTER TABLE vendor_contracts ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE categories ADD COLUMN description TEXT;
ALTER TABLE categories ADD COLUMN icon_url VARCHAR(500);
ALTER TABLE project_members ADD COLUMN joined_date DATE;
ALTER TABLE project_members ADD COLUMN department_access_level INT;