DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS application_configs;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS dev_user;

CREATE TABLE company_departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES company_departments(id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE,
    metadata_info TEXT
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_email VARCHAR(255) NOT NULL,
    role_name VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to VARCHAR(255),
    estimated_effort INTEGER
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    event_message TEXT,
    occurred_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    server_node VARCHAR(50)
);

CREATE TABLE application_configs (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value TEXT,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    env_mode VARCHAR(20)
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE,
    full_name VARCHAR(255),
    email VARCHAR(255),
    last_login TIMESTAMP WITH TIME ZONE,
    account_enabled BOOLEAN DEFAULT TRUE,
    preferences TEXT
);

CREATE ROLE manager_role;
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE company_departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO manager_role;
GRANT SELECT ON TABLE system_logs TO manager_role;
GRANT SELECT, INSERT ON TABLE application_configs TO manager_role;
GRANT SELECT, UPDATE ON TABLE user_profiles TO manager_role;

GRANT manager_role TO dev_user;

INSERT INTO company_departments (name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO company_departments (name, office_location, budget_allocation) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO company_departments (name, office_location, budget_allocation) VALUES ('Human Resources', 'Building C', 150000.00);
INSERT INTO company_departments (name, office_location, budget_allocation) VALUES ('Finance', 'Building C', 300000.00);
INSERT INTO company_departments (name, office_location, budget_allocation) VALUES ('Sales', 'Building D', 400000.00);

INSERT INTO projects (department_id, title, description, start_date, end_date, status, priority, is_active) 
VALUES (1, 'Cloud Migration', 'Migrate on-premise servers to cloud', '2023-01-01', '2023-12-31', 'active', 5, TRUE);
INSERT INTO projects (department_id, title, description, start_date, end_date, status, priority, is_active) 
VALUES (2, 'Q4 Campaign', 'Global branding initiative', '2023-10-01', '2023-12-31', 'in-progress', 4, TRUE);

INSERT INTO application_configs (config_key, config_value, env_mode) VALUES ('MAX_CONN', '100', 'production');
INSERT INTO application_configs (config_key, config_value, env_mode) VALUES ('TIMEOUT', '30000', 'production');
INSERT INTO application_configs (config_key, config_value, env_mode) VALUES ('CACHE_SIZE', '1024', 'staging');

INSERT INTO user_profiles (username, full_name, email, account_enabled) VALUES ('admin_user', 'Admin', 'admin@company.com', TRUE);
INSERT INTO user_profiles (username, full_name, email, account_enabled) VALUES ('dev_lead', 'Lead Dev', 'lead@company.com', TRUE);

INSERT INTO system_logs (event_type, event_message, server_node) VALUES ('INIT', 'Migration script version 1.0.0 executed', 'node-01');
INSERT INTO system_logs (event_type, event_message, server_node) VALUES ('ACCESS', 'User dev_user created', 'node-01');
INSERT INTO system_logs (event_type, event_message, server_node) VALUES ('DB_UPDATE', 'Tables initialized successfully', 'node-01');

INSERT INTO project_tasks (project_id, task_name, task_description, deadline, assigned_to) VALUES (1, 'Setup VPC', 'Configuring cloud network', '2023-05-01', 'dev_lead');
INSERT INTO project_tasks (project_id, task_name, task_description, deadline, assigned_to) VALUES (1, 'Data Backup', 'Full db export', '2023-06-01', 'admin_user');

ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE system_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE user_profiles ADD COLUMN department_id INTEGER REFERENCES company_departments(id);
ALTER TABLE project_members ADD COLUMN engagement_type VARCHAR(50);
ALTER TABLE application_configs ADD COLUMN access_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN dependency_ids TEXT;
ALTER TABLE system_logs ADD COLUMN process_id INTEGER;