DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_configurations;
DROP TABLE IF EXISTS category_metadata;
DROP TABLE IF EXISTS access_control_list;
DROP USER IF EXISTS migration_svc_user;
CREATE USER migration_svc_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_profiles (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(500),
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_profiles(emp_id),
    role_name VARCHAR(100)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    due_date TIMESTAMP,
    status_code INTEGER,
    assigned_to INTEGER
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    target_table VARCHAR(100),
    execution_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
CREATE TABLE system_configurations (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE category_metadata (
    cat_id SERIAL PRIMARY KEY,
    category_name VARCHAR(150),
    parent_id INTEGER,
    hierarchy_level INTEGER
);
CREATE TABLE access_control_list (
    acl_id SERIAL PRIMARY KEY,
    user_identifier VARCHAR(255),
    permission_mask INTEGER,
    resource_type VARCHAR(50)
);
INSERT INTO departments (dept_name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (dept_name, budget) VALUES ('Human Resources', 150000.00);
INSERT INTO departments (dept_name, budget) VALUES ('Finance', 300000.00);
INSERT INTO projects (title, description, priority_level) VALUES ('Database Migration', 'Migration of legacy systems', 1);
INSERT INTO projects (title, description, priority_level) VALUES ('Cloud Deployment', 'Moving infra to cloud', 2);
INSERT INTO employee_profiles (first_name, last_name, email, dept_id) VALUES ('Alice', 'Smith', 'alice@company.com', 1);
INSERT INTO employee_profiles (first_name, last_name, email, dept_id) VALUES ('Bob', 'Jones', 'bob@company.com', 1);
INSERT INTO project_members (project_id, emp_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, emp_id, role_name) VALUES (2, 2, 'DevOps Engineer');
INSERT INTO project_tasks (project_id, task_description, status_code) VALUES (1, 'Schema design', 0);
INSERT INTO project_tasks (project_id, task_description, status_code) VALUES (1, 'Data integrity tests', 0);
INSERT INTO project_tasks (project_id, task_description, status_code) VALUES (2, 'Networking setup', 1);
INSERT INTO audit_logs (action_type, target_table, details) VALUES ('INSERT', 'projects', 'Initial deployment');
INSERT INTO audit_logs (action_type, target_table, details) VALUES ('INSERT', 'employee_profiles', 'Onboarding batch');
INSERT INTO system_configurations (config_key, config_value) VALUES ('max_connections', '100');
INSERT INTO system_configurations (config_key, config_value) VALUES ('timeout_seconds', '30');
INSERT INTO category_metadata (category_name, parent_id, hierarchy_level) VALUES ('Infrastructure', NULL, 1);
INSERT INTO category_metadata (category_name, parent_id, hierarchy_level) VALUES ('Hardware', 1, 2);
INSERT INTO access_control_list (user_identifier, permission_mask, resource_type) VALUES ('admin', 7, 'ALL');
INSERT INTO access_control_list (user_identifier, permission_mask, resource_type) VALUES ('migration_svc_user', 5, 'TABLES');
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_svc_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_svc_user;
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN internal_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN execution_by VARCHAR(100);
ALTER TABLE category_metadata ADD COLUMN is_deprecated BOOLEAN DEFAULT FALSE;
ALTER TABLE system_configurations ADD COLUMN is_read_only BOOLEAN DEFAULT FALSE;
ALTER TABLE access_control_list ADD COLUMN granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN last_modified_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employee_profiles ADD COLUMN personal_phone_number VARCHAR(30)