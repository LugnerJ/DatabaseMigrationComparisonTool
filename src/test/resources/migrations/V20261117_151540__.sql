DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_configs;
DROP TABLE IF EXISTS category_metadata;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS shipping_records;
DROP TABLE IF EXISTS client_profiles;
DROP TABLE IF EXISTS vendor_contacts;
DROP TABLE IF EXISTS invoice_headers;
DROP TABLE IF EXISTS invoice_lines;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_readonly;
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_limit NUMERIC(15, 2)
);
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    dept_id INT REFERENCES departments(dept_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_type VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES users(user_id),
    priority_level INT,
    description TEXT
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    assigned_to INT REFERENCES users(user_id),
    status_code VARCHAR(20),
    due_date TIMESTAMP,
    estimated_hours INT
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    user_id INT REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    assigned_role VARCHAR(100),
    start_date DATE
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    record_id INT,
    performed_by VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE system_configs (
    config_key VARCHAR(50) PRIMARY KEY,
    config_value VARCHAR(255),
    updated_at TIMESTAMP
);
CREATE TABLE category_metadata (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(100),
    parent_category_id INT,
    is_searchable BOOLEAN
);
CREATE TABLE inventory_items (
    item_id SERIAL PRIMARY KEY,
    item_name VARCHAR(255),
    sku_code VARCHAR(50) UNIQUE,
    stock_count INT,
    last_updated TIMESTAMP
);
CREATE TABLE shipping_records (
    shipment_id SERIAL PRIMARY KEY,
    tracking_number VARCHAR(100),
    ship_date DATE,
    carrier_name VARCHAR(100),
    delivery_status VARCHAR(50)
);
CREATE TABLE client_profiles (
    client_id SERIAL PRIMARY KEY,
    full_name VARCHAR(255),
    contact_number VARCHAR(50),
    tax_id VARCHAR(50),
    account_status VARCHAR(20)
);
CREATE TABLE vendor_contacts (
    vendor_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255),
    contact_person VARCHAR(255),
    email VARCHAR(255),
    phone VARCHAR(50)
);
CREATE TABLE invoice_headers (
    invoice_id SERIAL PRIMARY KEY,
    client_id INT REFERENCES client_profiles(client_id),
    invoice_date DATE,
    total_amount NUMERIC(15, 2),
    payment_terms VARCHAR(100)
);
CREATE TABLE invoice_lines (
    line_id SERIAL PRIMARY KEY,
    invoice_id INT REFERENCES invoice_headers(invoice_id),
    description VARCHAR(255),
    quantity INT,
    unit_price NUMERIC(15, 2)
);
CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_readonly;
ALTER TABLE users ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE users ADD COLUMN failed_login_attempts INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN progress_percentage INT DEFAULT 0;
ALTER TABLE tasks ADD COLUMN complexity_score INT;
ALTER TABLE inventory_items ADD COLUMN reorder_threshold INT;
ALTER TABLE invoice_headers ADD COLUMN created_by VARCHAR(100);
ALTER TABLE client_profiles ADD COLUMN internal_notes TEXT;
ALTER TABLE shipping_records ADD COLUMN package_weight NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE system_configs ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE tasks ADD COLUMN created_by_user_id INT REFERENCES users(user_id);
ALTER TABLE projects ADD COLUMN parent_project_id INT REFERENCES projects(project_id);
ALTER TABLE inventory_items ADD COLUMN warehouse_location VARCHAR(100);
ALTER TABLE vendor_contacts ADD COLUMN notes TEXT;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE users ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE invoice_lines ADD COLUMN tax_rate NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN security_clearance_level INT;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE client_profiles ADD COLUMN region_code VARCHAR(10);
ALTER TABLE shipping_records ADD COLUMN destination_address TEXT;
ALTER TABLE system_configs ADD COLUMN enable_notifications BOOLEAN DEFAULT TRUE;
ALTER TABLE inventory_items ADD COLUMN manufacturer_name VARCHAR(255);
ALTER TABLE vendor_contacts ADD COLUMN performance_rating INT;
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE invoice_headers ADD COLUMN due_date DATE;
ALTER TABLE project_assignments ADD COLUMN project_role_description TEXT;
ALTER TABLE users ADD COLUMN certification_status VARCHAR(100)