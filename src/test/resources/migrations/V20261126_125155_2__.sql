DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS user_logs;
DROP TABLE IF EXISTS security_tokens;
DROP TABLE IF EXISTS system_audit;
DROP TABLE IF EXISTS performance_metrics;
DROP TABLE IF EXISTS access_records;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS vendors;
DROP TABLE IF EXISTS client_profiles;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS data_analyst;
DROP USER IF EXISTS auditor_role;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(50),
    hours_allocated INTEGER
);
CREATE TABLE user_logs (
    log_id SERIAL PRIMARY KEY,
    username VARCHAR(50),
    action_performed TEXT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE security_tokens (
    token_id SERIAL PRIMARY KEY,
    user_identifier VARCHAR(50),
    token_string VARCHAR(255),
    expires_at TIMESTAMP
);
CREATE TABLE system_audit (
    audit_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    severity_level INTEGER,
    details TEXT
);
CREATE TABLE performance_metrics (
    metric_id SERIAL PRIMARY KEY,
    metric_name VARCHAR(50),
    metric_value DOUBLE PRECISION,
    recorded_at TIMESTAMP
);
CREATE TABLE access_records (
    record_id SERIAL PRIMARY KEY,
    ip_address VARCHAR(45),
    login_success BOOLEAN,
    login_time TIMESTAMP
);
CREATE TABLE inventory_items (
    item_id INTEGER PRIMARY KEY,
    item_name VARCHAR(100),
    sku VARCHAR(50),
    stock_count INTEGER,
    reorder_level INTEGER
);
CREATE TABLE vendors (
    vendor_id INTEGER PRIMARY KEY,
    vendor_name VARCHAR(100),
    contact_name VARCHAR(100),
    phone_number VARCHAR(20)
);
CREATE TABLE client_profiles (
    client_id INTEGER PRIMARY KEY,
    company_name VARCHAR(100),
    industry VARCHAR(50),
    contact_email VARCHAR(100)
);
CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;
GRANT SELECT ON system_audit TO auditor_role;
GRANT SELECT ON user_logs TO auditor_role;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE departments ADD COLUMN department_head VARCHAR(100);
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_timestamp TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE inventory_items ADD COLUMN last_restock_date DATE;
ALTER TABLE inventory_items ADD COLUMN warehouse_zone VARCHAR(10);
ALTER TABLE vendors ADD COLUMN rating INTEGER;
ALTER TABLE vendors ADD COLUMN website_url VARCHAR(255);
ALTER TABLE client_profiles ADD COLUMN country VARCHAR(50);
ALTER TABLE client_profiles ADD COLUMN vat_number VARCHAR(50);
ALTER TABLE system_audit ADD COLUMN user_id VARCHAR(50);
ALTER TABLE system_audit ADD COLUMN machine_id VARCHAR(100);
ALTER TABLE access_records ADD COLUMN browser_info TEXT;
ALTER TABLE access_records ADD COLUMN session_id VARCHAR(100);
ALTER TABLE performance_metrics ADD COLUMN unit VARCHAR(20);
ALTER TABLE performance_metrics ADD COLUMN source_node VARCHAR(50);
ALTER TABLE security_tokens ADD COLUMN revoked BOOLEAN DEFAULT FALSE;
ALTER TABLE security_tokens ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE user_logs ADD COLUMN request_id UUID;
ALTER TABLE user_logs ADD COLUMN latency_ms INTEGER;