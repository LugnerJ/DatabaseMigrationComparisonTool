DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS company_metadata;
DROP TABLE IF EXISTS system_settings;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    priority_level INTEGER
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    status VARCHAR(50),
    due_date DATE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_name VARCHAR(100),
    joined_date DATE
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    executed_by VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE company_metadata (
    key_name VARCHAR(100) PRIMARY KEY,
    value_text VARCHAR(1000),
    value_int INTEGER,
    updated_at TIMESTAMP
);

CREATE TABLE system_settings (
    setting_id SERIAL PRIMARY KEY,
    config_key VARCHAR(100),
    config_value VARCHAR(100),
    environment VARCHAR(50)
);

CREATE TABLE employee_history (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    previous_salary NUMERIC(12,2),
    previous_title VARCHAR(100),
    effective_date DATE
);

CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    milestone_name VARCHAR(255),
    completion_date DATE
);

CREATE TABLE department_stats (
    id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(id),
    headcount_snapshot INTEGER,
    avg_salary NUMERIC(12,2)
);

CREATE TABLE resource_allocations (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    resource_type VARCHAR(50),
    quantity INTEGER
);

CREATE TABLE notification_queue (
    id SERIAL PRIMARY KEY,
    recipient VARCHAR(255),
    message TEXT,
    sent_status BOOLEAN
);

CREATE TABLE user_preferences (
    user_email VARCHAR(255) PRIMARY KEY,
    theme VARCHAR(50),
    language VARCHAR(10),
    notifications_enabled BOOLEAN
);

CREATE TABLE log_archives (
    id SERIAL PRIMARY KEY,
    archived_at TIMESTAMP,
    original_log_id INTEGER,
    summary TEXT
);

CREATE TABLE external_integrations (
    id SERIAL PRIMARY KEY,
    service_name VARCHAR(100),
    api_key VARCHAR(255),
    enabled BOOLEAN
);

CREATE TABLE feedback_forms (
    id SERIAL PRIMARY KEY,
    submitter_email VARCHAR(255),
    rating INTEGER,
    comments TEXT
);

CREATE TABLE document_registry (
    id SERIAL PRIMARY KEY,
    doc_name VARCHAR(255),
    file_path VARCHAR(500),
    version INTEGER
);

CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(5,2);
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE departments ADD COLUMN location_city VARCHAR(100);
ALTER TABLE system_settings ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN request_ip VARCHAR(45);