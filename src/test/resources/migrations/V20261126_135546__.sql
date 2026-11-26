DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS configuration_settings;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS user_sessions;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_id INTEGER
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE,
    manager_id INTEGER REFERENCES employees(emp_id),
    location_city VARCHAR(100),
    budget NUMERIC(20, 2)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_title VARCHAR(100),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_level VARCHAR(20),
    log_message TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_user VARCHAR(100)
);
CREATE TABLE configuration_settings (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value VARCHAR(255),
    updated_by VARCHAR(100),
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE inventory_items (
    item_id SERIAL PRIMARY KEY,
    item_name VARCHAR(255),
    stock_quantity INTEGER,
    reorder_level INTEGER,
    supplier_name VARCHAR(255)
);
CREATE TABLE audit_trails (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(10),
    old_value TEXT,
    new_value TEXT,
    performed_by VARCHAR(100),
    operation_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_sessions (
    session_id SERIAL PRIMARY KEY,
    username VARCHAR(100),
    ip_address VARCHAR(45),
    login_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    logout_time TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;
INSERT INTO configuration_settings (config_key, config_value, updated_by) VALUES ('app_mode', 'production', 'admin');
INSERT INTO configuration_settings (config_key, config_value, updated_by) VALUES ('max_connections', '100', 'admin');
INSERT INTO configuration_settings (config_key, config_value, updated_by) VALUES ('log_retention_days', '30', 'admin');
INSERT INTO configuration_settings (config_key, config_value, updated_by) VALUES ('maintenance_window', '02:00-04:00', 'admin');
INSERT INTO configuration_settings (config_key, config_value, updated_by) VALUES ('encryption_enabled', 'true', 'admin');
INSERT INTO departments (dept_name, location_city, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_name, location_city, budget) VALUES ('Sales', 'Chicago', 300000.00);
INSERT INTO departments (dept_name, location_city, budget) VALUES ('HR', 'Austin', 150000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'jdoe@example.com', 85000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jane', 'Smith', 'jsmith@example.com', 92000.00);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Alpha Migration', 'IN_PROGRESS', 1);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Beta Refactor', 'PLANNED', 2);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Gamma Security', 'ON_HOLD', 3);
INSERT INTO system_logs (log_level, log_message, actor_user) VALUES ('INFO', 'System initialized', 'system');
INSERT INTO system_logs (log_level, log_message, actor_user) VALUES ('WARN', 'High memory usage', 'monitor');
INSERT INTO system_logs (log_level, log_message, actor_user) VALUES ('ERROR', 'Failed DB connection', 'app_admin');
INSERT INTO inventory_items (item_name, stock_quantity, reorder_level) VALUES ('Laptop', 50, 10);
INSERT INTO inventory_items (item_name, stock_quantity, reorder_level) VALUES ('Monitor', 100, 20);
INSERT INTO inventory_items (item_name, stock_quantity, reorder_level) VALUES ('Keyboard', 200, 50);
INSERT INTO user_sessions (username, ip_address) VALUES ('jdoe', '192.168.1.1');
INSERT INTO user_sessions (username, ip_address) VALUES ('jsmith', '192.168.1.5');
INSERT INTO audit_trails (table_name, operation_type, performed_by) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_trails (table_name, operation_type, performed_by) VALUES ('departments', 'UPDATE', 'admin');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN process_id INTEGER;
ALTER TABLE inventory_items ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE audit_trails ADD COLUMN status_code INTEGER;
ALTER TABLE user_sessions ADD COLUMN browser_info TEXT;
ALTER TABLE configuration_settings ADD COLUMN description TEXT;