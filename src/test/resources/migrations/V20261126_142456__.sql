DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS application_logs;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS global_settings;
DROP TABLE IF EXISTS system_alerts;
DROP TABLE IF EXISTS task_history;
DROP USER IF EXISTS service_user_app;
DROP USER IF EXISTS service_user_reporter;
CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    head_count INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users_metadata (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    preferences_theme VARCHAR(50) DEFAULT 'dark',
    profile_bio TEXT,
    account_created TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users_metadata(user_id),
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    deadline DATE,
    start_date DATE,
    priority_level INTEGER DEFAULT 1
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_metadata(user_id),
    role_assigned VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_metadata(user_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE TABLE audit_trails (
    audit_id SERIAL PRIMARY KEY,
    entity_type VARCHAR(100),
    entity_id INTEGER,
    action_performed VARCHAR(100),
    performed_by INTEGER REFERENCES users_metadata(user_id),
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE application_logs (
    log_id SERIAL PRIMARY KEY,
    severity VARCHAR(20),
    message TEXT,
    origin_module VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE global_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value VARCHAR(1000),
    last_modified_by INTEGER REFERENCES users_metadata(user_id)
);
CREATE TABLE system_alerts (
    alert_id SERIAL PRIMARY KEY,
    alert_code VARCHAR(50),
    alert_message TEXT,
    is_resolved BOOLEAN DEFAULT FALSE,
    severity_level INTEGER
);
CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    old_status VARCHAR(50),
    new_status VARCHAR(50),
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER service_user_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_user_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON projects TO service_user_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_user_app;
GRANT SELECT, INSERT ON audit_trails TO service_user_app;
GRANT SELECT, INSERT ON application_logs TO service_user_app;
GRANT SELECT ON company_departments TO service_user_reporter;
GRANT SELECT ON users_metadata TO service_user_reporter;
GRANT SELECT ON projects TO service_user_reporter;
GRANT SELECT ON project_tasks TO service_user_reporter;
GRANT SELECT ON audit_trails TO service_user_reporter;
INSERT INTO company_departments (name, description) VALUES ('Engineering', 'Core software development');
INSERT INTO company_departments (name, description) VALUES ('Sales', 'Generating revenue');
INSERT INTO company_departments (name, description) VALUES ('Marketing', 'Brand management');
INSERT INTO company_departments (name, description) VALUES ('Human Resources', 'Recruitment and management');
INSERT INTO company_departments (name, description) VALUES ('Finance', 'Budgeting and accounting');
INSERT INTO users_metadata (username, email) VALUES ('admin', 'admin@corp.com');
INSERT INTO users_metadata (username, email) VALUES ('dev1', 'dev1@corp.com');
INSERT INTO projects (project_name, budget, status) VALUES ('Migrate DB', 50000.00, 'In Progress');
INSERT INTO projects (project_name, budget, status) VALUES ('Redesign UI', 25000.00, 'Planned');
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Schema Creation', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Data Migration Script', 40);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Wireframe Mockups', 15);
INSERT INTO audit_trails (entity_type, entity_id, action_performed, performed_by) VALUES ('PROJECT', 1, 'CREATE', 1);
INSERT INTO application_logs (severity, message, origin_module) VALUES ('INFO', 'System init started', 'MAIN');
INSERT INTO global_settings (setting_key, setting_value) VALUES ('MAX_RETRIES', '5');
INSERT INTO global_settings (setting_key, setting_value) VALUES ('ENVIRONMENT', 'PRODUCTION');
INSERT INTO system_alerts (alert_code, alert_message, severity_level) VALUES ('ERR_01', 'High CPU Usage', 3);
INSERT INTO system_alerts (alert_code, alert_message, severity_level) VALUES ('ERR_02', 'Low Disk Space', 2);
INSERT INTO task_history (task_id, old_status, new_status) VALUES (1, 'Pending', 'In Progress');
INSERT INTO task_history (task_id, old_status, new_status) VALUES (2, 'Pending', 'In Progress');
INSERT INTO company_departments (name, description) VALUES ('Legal', 'Compliance and contracts');
INSERT INTO users_metadata (username, email) VALUES ('manager', 'manager@corp.com');
INSERT INTO projects (project_name, status) VALUES ('Annual Report', 'Draft');
INSERT INTO global_settings (setting_key, setting_value) VALUES ('MAINTENANCE_MODE', 'FALSE');
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Gather inputs');
INSERT INTO application_logs (severity, message) VALUES ('DEBUG', 'Migration finished');