DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS configuration_settings;
DROP TABLE IF EXISTS system_parameters;
DROP TABLE IF EXISTS maintenance_schedules;
DROP TABLE IF EXISTS notification_templates;
DROP ROLE IF EXISTS app_user;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_enabled BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES users(id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'PLANNING'
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 0,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'TODO'
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_attachments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    file_name VARCHAR(255),
    file_path TEXT,
    file_size BIGINT,
    uploaded_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_history (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    change_description TEXT,
    changed_by INTEGER REFERENCES users(id),
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    action_type VARCHAR(100),
    target_table VARCHAR(100),
    target_id INTEGER,
    performed_by VARCHAR(100),
    details TEXT,
    recorded_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE configuration_settings (
    key VARCHAR(255) PRIMARY KEY,
    value_text TEXT,
    value_numeric NUMERIC,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE system_parameters (
    id SERIAL PRIMARY KEY,
    parameter_name VARCHAR(255) UNIQUE,
    parameter_value TEXT,
    description TEXT,
    version INTEGER DEFAULT 1
);
CREATE TABLE maintenance_schedules (
    id SERIAL PRIMARY KEY,
    task_name VARCHAR(255),
    scheduled_time TIMESTAMP WITH TIME ZONE,
    is_recurring BOOLEAN DEFAULT FALSE,
    interval_days INTEGER
);
CREATE TABLE notification_templates (
    id SERIAL PRIMARY KEY,
    template_code VARCHAR(100) UNIQUE,
    subject_line VARCHAR(255),
    body_content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Product', 'PROD');
INSERT INTO departments (name, code) VALUES ('Sales', 'SALES');
INSERT INTO users (username, email, first_name, last_name) VALUES ('admin', 'admin@corp.com', 'System', 'Admin');
INSERT INTO configuration_settings (key, value_text) VALUES ('app.name', 'Enterprise Manager');
INSERT INTO configuration_settings (key, value_numeric) VALUES ('app.timeout', 3600);
INSERT INTO system_parameters (parameter_name, parameter_value, description) VALUES ('max_users', '1000', 'Maximum allowed users');
INSERT INTO system_parameters (parameter_name, parameter_value, description) VALUES ('env_mode', 'production', 'System deployment mode');
INSERT INTO notification_templates (template_code, subject_line, body_content) VALUES ('WELCOME', 'Welcome!', 'Hello User!');
INSERT INTO notification_templates (template_code, subject_line, body_content) VALUES ('TASK_ASSIGN', 'Task Assigned', 'A new task awaits.');
INSERT INTO projects (name, budget, status) VALUES ('Migration Alpha', 50000.00, 'ACTIVE');
INSERT INTO projects (name, budget, status) VALUES ('System Overhaul', 75000.00, 'PLANNING');
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Refactor DB', 'Update schemas', 1);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Optimize Queries', 'Improve performance', 2);
INSERT INTO tasks (project_id, title, description, priority) VALUES (2, 'Design API', 'Define endpoints', 1);
INSERT INTO audit_logs (action_type, target_table, details) VALUES ('INIT', 'schema', 'Database setup completed');
COMMIT;