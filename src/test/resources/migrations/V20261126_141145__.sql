DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS department_hierarchy;
DROP TABLE IF EXISTS system_audit_logs;
DROP TABLE IF EXISTS configuration_settings;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS transaction_history;
DROP TABLE IF EXISTS user_roles;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE TABLE department_hierarchy (
    dept_id INTEGER PRIMARY KEY,
    parent_dept_id INTEGER,
    dept_name VARCHAR(255),
    dept_code VARCHAR(50),
    region_id INTEGER,
    manager_name VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email_address VARCHAR(255),
    full_name VARCHAR(255),
    active_status BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    dept_id INTEGER REFERENCES department_hierarchy(dept_id),
    phone_number VARCHAR(20),
    address_line_1 VARCHAR(255),
    address_line_2 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country_code VARCHAR(10)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES user_profiles(user_id),
    priority_level INTEGER,
    description TEXT,
    is_active BOOLEAN,
    estimated_hours INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    assigned_role VARCHAR(100),
    joined_at TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    task_status VARCHAR(50),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    deadline_date DATE,
    complexity_score INTEGER,
    notes TEXT
);

CREATE TABLE system_audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_time TIMESTAMP,
    event_type VARCHAR(100),
    user_id INTEGER,
    target_table VARCHAR(100),
    raw_query TEXT,
    ip_address VARCHAR(45)
);

CREATE TABLE configuration_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value VARCHAR(255),
    environment_name VARCHAR(50),
    updated_by VARCHAR(100)
);

CREATE TABLE inventory_items (
    item_id SERIAL PRIMARY KEY,
    item_name VARCHAR(255),
    sku_code VARCHAR(100),
    unit_price NUMERIC(12, 2),
    stock_quantity INTEGER,
    warehouse_location VARCHAR(100),
    supplier_id INTEGER
);

CREATE TABLE transaction_history (
    transaction_id SERIAL PRIMARY KEY,
    item_id INTEGER REFERENCES inventory_items(item_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    transaction_date TIMESTAMP,
    quantity_changed INTEGER,
    transaction_type VARCHAR(50),
    remarks TEXT
);

CREATE TABLE user_roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(50),
    permissions_mask INTEGER,
    is_system_role BOOLEAN
);

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user;

ALTER TABLE user_profiles ADD COLUMN internal_rank VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN birth_date DATE;
ALTER TABLE user_profiles ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN currency_type VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN priority_weight FLOAT;
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE inventory_items ADD COLUMN category_id INTEGER;
ALTER TABLE inventory_items ADD COLUMN reorder_level INTEGER;
ALTER TABLE inventory_items ADD COLUMN discontinued BOOLEAN;
ALTER TABLE system_audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE system_audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE configuration_settings ADD COLUMN description TEXT;
ALTER TABLE configuration_settings ADD COLUMN is_readonly BOOLEAN;
ALTER TABLE transaction_history ADD COLUMN transaction_ref VARCHAR(100);
ALTER TABLE transaction_history ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE user_roles ADD COLUMN created_by VARCHAR(100);
ALTER TABLE user_roles ADD COLUMN last_modified TIMESTAMP;

INSERT INTO department_hierarchy (dept_id, dept_name, dept_code) VALUES (1, 'Engineering', 'ENG');
INSERT INTO department_hierarchy (dept_id, dept_name, dept_code) VALUES (2, 'Operations', 'OPS');
INSERT INTO user_profiles (username, full_name, email_address) VALUES ('admin_user', 'System Admin', 'admin@domain.com');
INSERT INTO configuration_settings (setting_key, setting_value, environment_name) VALUES ('app.mode', 'production', 'prod');
INSERT INTO user_roles (role_name, is_system_role) VALUES ('SuperAdmin', TRUE);
INSERT INTO user_roles (role_name, is_system_role) VALUES ('Viewer', FALSE);
INSERT INTO inventory_items (item_name, sku_code) VALUES ('Server Rack', 'SRV-001');
INSERT INTO projects (project_name, is_active) VALUES ('Migration Project', TRUE);
INSERT INTO system_audit_logs (event_type, event_time) VALUES ('INIT_MIGRATION', CURRENT_TIMESTAMP);
INSERT INTO project_tasks (task_title, task_status) VALUES ('Setup DB', 'IN_PROGRESS');