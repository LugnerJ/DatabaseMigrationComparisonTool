DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_configurations;
DROP TABLE IF EXISTS product_inventory;
DROP TABLE IF EXISTS client_contacts;
DROP TABLE IF EXISTS external_systems;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_readonly;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    location_code VARCHAR(10),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    role_level INTEGER DEFAULT 1,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    account_status VARCHAR(50)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_score INTEGER DEFAULT 0,
    owner_id INTEGER REFERENCES users(user_id),
    status_flag VARCHAR(50),
    budget_allocation NUMERIC(15, 2)
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_role VARCHAR(100),
    join_date DATE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users(user_id),
    completion_percentage INTEGER DEFAULT 0,
    urgency_level VARCHAR(20)
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    project_id INTEGER REFERENCES projects(project_id),
    resource_allocation_ratio NUMERIC(5, 2)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    affected_table VARCHAR(100),
    record_id INTEGER,
    performed_by VARCHAR(100),
    timestamp_recorded TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    payload_data TEXT
);
CREATE TABLE system_configurations (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value TEXT,
    is_encrypted BOOLEAN DEFAULT FALSE,
    last_modified_by VARCHAR(100)
);
CREATE TABLE product_inventory (
    item_id INTEGER PRIMARY KEY,
    sku_code VARCHAR(50) UNIQUE,
    stock_count INTEGER DEFAULT 0,
    warehouse_location VARCHAR(100),
    supplier_id INTEGER,
    reorder_threshold INTEGER
);
CREATE TABLE client_contacts (
    contact_id INTEGER PRIMARY KEY,
    client_name VARCHAR(255),
    contact_email VARCHAR(255),
    phone_number VARCHAR(20),
    preferred_language VARCHAR(10)
);
CREATE TABLE external_systems (
    system_id INTEGER PRIMARY KEY,
    system_name VARCHAR(100),
    api_endpoint VARCHAR(255),
    timeout_ms INTEGER,
    retry_count INTEGER
);
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_configurations TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_inventory TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON client_contacts TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON external_systems TO app_admin;
GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON users TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON project_members TO app_readonly;
GRANT SELECT ON project_tasks TO app_readonly;
GRANT SELECT ON task_comments TO app_readonly;
GRANT SELECT ON project_assignments TO app_readonly;
GRANT SELECT ON audit_logs TO app_readonly;
GRANT SELECT ON system_configurations TO app_readonly;
GRANT SELECT ON product_inventory TO app_readonly;
GRANT SELECT ON client_contacts TO app_readonly;
GRANT SELECT ON external_systems TO app_readonly;
ALTER TABLE users ADD COLUMN temporary_flag VARCHAR(10);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN audit_trail_enabled BOOLEAN;
ALTER TABLE product_inventory ADD COLUMN last_audit_date DATE;
ALTER TABLE product_inventory ADD COLUMN description_text TEXT;
ALTER TABLE client_contacts ADD COLUMN notes TEXT;
ALTER TABLE client_contacts ADD COLUMN address_info TEXT;
ALTER TABLE external_systems ADD COLUMN protocol_type VARCHAR(10);
ALTER TABLE external_systems ADD COLUMN connection_pool_size INTEGER;
ALTER TABLE departments ADD COLUMN regional_office_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(50);