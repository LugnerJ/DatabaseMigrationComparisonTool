DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS access_logs;
DROP TABLE IF EXISTS sensitive_data;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_configurations;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS data_analyst;
DROP USER IF EXISTS guest_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    proj_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_name VARCHAR(200) NOT NULL,
    priority INTEGER DEFAULT 1,
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE access_logs (
    log_id SERIAL PRIMARY KEY,
    username VARCHAR(50),
    access_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    action_performed TEXT
);

CREATE TABLE sensitive_data (
    data_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES employees(emp_id),
    content_payload TEXT,
    encryption_level VARCHAR(20),
    updated_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE audit_trails (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    operation_type VARCHAR(10),
    changed_by VARCHAR(50),
    change_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    biography TEXT,
    preferences TEXT,
    avatar_url VARCHAR(255)
);

CREATE TABLE system_configurations (
    config_key VARCHAR(50) PRIMARY KEY,
    config_value TEXT,
    environment VARCHAR(20),
    version_tag VARCHAR(20)
);

CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER guest_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON sensitive_data TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO app_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;
GRANT SELECT ON access_logs TO data_analyst;
GRANT SELECT ON audit_trails TO data_analyst;
GRANT SELECT ON user_profiles TO data_analyst;
GRANT SELECT ON departments TO guest_user;
GRANT SELECT ON projects TO guest_user;
GRANT SELECT ON project_tasks TO guest_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE access_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE sensitive_data ADD COLUMN category VARCHAR(50);
ALTER TABLE audit_trails ADD COLUMN module_name VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE system_configurations ADD COLUMN last_modified_by VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN workload_factor NUMERIC(3, 2);
ALTER TABLE access_logs ADD COLUMN request_method VARCHAR(10);
ALTER TABLE sensitive_data ADD COLUMN retention_days INTEGER;
ALTER TABLE audit_trails ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE system_configurations ADD COLUMN is_public BOOLEAN;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN project_lead VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN;
ALTER TABLE access_logs ADD COLUMN response_code INTEGER;
ALTER TABLE sensitive_data ADD COLUMN created_by VARCHAR(50);
ALTER TABLE audit_trails ADD COLUMN affected_rows INTEGER;
ALTER TABLE user_profiles ADD COLUMN notification_enabled BOOLEAN;
ALTER TABLE system_configurations ADD COLUMN update_frequency VARCHAR(20);
ALTER TABLE departments ADD COLUMN division VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN task_description TEXT;
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE access_logs ADD COLUMN browser_info TEXT;
ALTER TABLE sensitive_data ADD COLUMN last_accessed_by VARCHAR(50);
ALTER TABLE audit_trails ADD COLUMN environment_context VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN language_code VARCHAR(10);
ALTER TABLE system_configurations ADD COLUMN admin_contact VARCHAR(100);