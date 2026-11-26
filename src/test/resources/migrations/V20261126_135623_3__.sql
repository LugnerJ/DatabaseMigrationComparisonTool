DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS system_configurations;
DROP TABLE IF EXISTS resource_usage;
DROP TABLE IF EXISTS notifications;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    department_id INT REFERENCES departments(id),
    role_name VARCHAR(50),
    hired_date DATE,
    salary_level INT,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority INT,
    manager_id INT REFERENCES users(id)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES users(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    assignee_id INT REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INT,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    user_id INT REFERENCES users(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    action_type VARCHAR(100),
    table_name VARCHAR(100),
    user_id INT,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE system_configurations (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value TEXT,
    description TEXT,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE resource_usage (
    id SERIAL PRIMARY KEY,
    resource_name VARCHAR(200),
    usage_count INT,
    recorded_date DATE,
    environment VARCHAR(50)
);

CREATE TABLE notifications (
    id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(id),
    message TEXT,
    is_read BOOLEAN DEFAULT FALSE,
    sent_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON audit_logs TO manager_role;

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INT;
ALTER TABLE tasks ADD COLUMN severity_level INT;
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15,2);
ALTER TABLE notifications ADD COLUMN delivery_channel VARCHAR(20);
ALTER TABLE resource_usage ADD COLUMN server_id VARCHAR(50);

INSERT INTO departments (name, code, budget_limit) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget_limit) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO departments (name, code, budget_limit) VALUES ('Human Resources', 'HR', 100000.00);
INSERT INTO departments (name, code, budget_limit) VALUES ('Finance', 'FIN', 300000.00);
INSERT INTO departments (name, code, budget_limit) VALUES ('Operations', 'OPS', 400000.00);

INSERT INTO users (username, email, role_name, salary_level) VALUES ('admin_user', 'admin@corp.com', 'Admin', 10);
INSERT INTO users (username, email, role_name, salary_level) VALUES ('dev_one', 'dev1@corp.com', 'Developer', 5);
INSERT INTO users (username, email, role_name, salary_level) VALUES ('hr_lead', 'hr@corp.com', 'Manager', 8);

INSERT INTO system_configurations (config_key, config_value, description) VALUES ('MAX_LOGIN_ATTEMPTS', '5', 'Security threshold');
INSERT INTO system_configurations (config_key, config_value, description) VALUES ('MAINTENANCE_MODE', 'FALSE', 'Global switch');
INSERT INTO system_configurations (config_key, config_value, description) VALUES ('AUTO_LOGOUT_MINUTES', '30', 'Session timeout');
INSERT INTO system_configurations (config_key, config_value, description) VALUES ('PASSWORD_EXPIRY_DAYS', '90', 'Policy requirement');
INSERT INTO system_configurations (config_key, config_value, description) VALUES ('ENCRYPTION_LEVEL', 'AES-256', 'Encryption standard');

INSERT INTO resource_usage (resource_name, usage_count, recorded_date, environment) VALUES ('CPU_CORE_01', 85, '2023-10-01', 'PROD');
INSERT INTO resource_usage (resource_name, usage_count, recorded_date, environment) VALUES ('CPU_CORE_02', 72, '2023-10-01', 'PROD');
INSERT INTO resource_usage (resource_name, usage_count, recorded_date, environment) VALUES ('RAM_GB', 16, '2023-10-01', 'PROD');

INSERT INTO notifications (user_id, message, delivery_channel) VALUES (1, 'Welcome to the system', 'EMAIL');
INSERT INTO notifications (user_id, message, delivery_channel) VALUES (2, 'New project assigned', 'SMS');
INSERT INTO notifications (user_id, message, delivery_channel) VALUES (3, 'HR meeting pending', 'EMAIL');

INSERT INTO audit_logs (action_type, table_name, details) VALUES ('INSERT', 'users', 'Created new system admin');
INSERT INTO audit_logs (action_type, table_name, details) VALUES ('INSERT', 'departments', 'Created initial departments');
INSERT INTO audit_logs (action_type, table_name, details) VALUES ('UPDATE', 'system_configurations', 'Updated global timeout');

ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN created_by INT REFERENCES users(id);
ALTER TABLE tasks ADD COLUMN modified_by INT REFERENCES users(id);
ALTER TABLE users ADD COLUMN is_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN manager_id INT REFERENCES users(id);
ALTER TABLE project_members ADD COLUMN joined_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE resource_usage ADD COLUMN peak_load_time TIMESTAMP WITH TIME ZONE;
ALTER TABLE notifications ADD COLUMN priority_level INT;

COMMENT ON TABLE users IS 'Master table for all employees';
COMMENT ON TABLE projects IS 'Tracks corporate project entities';
COMMENT ON TABLE tasks IS 'Individual work items linked to projects';
COMMENT ON TABLE departments IS 'Organizational structure';
COMMENT ON TABLE audit_logs IS 'Traceability of all system changes';