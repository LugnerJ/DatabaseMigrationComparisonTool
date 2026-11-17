DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50),
    login_count INTEGER DEFAULT 0,
    last_login TIMESTAMP,
    bio TEXT,
    phone_number VARCHAR(20),
    preferred_language VARCHAR(10)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    priority INTEGER,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0,
    severity VARCHAR(20),
    task_details TEXT,
    created_by INTEGER
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    event_type VARCHAR(50),
    event_data TEXT,
    severity_level VARCHAR(20),
    source_ip VARCHAR(45),
    user_involved INTEGER
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE users_profiles, projects, project_members, project_tasks, system_logs TO app_admin;
GRANT SELECT ON TABLE users_profiles, projects, project_members, project_tasks, system_logs TO app_read_only;

INSERT INTO users_profiles (username, email, account_status, preferred_language) VALUES ('admin_user', 'admin@system.local', 'ACTIVE', 'en');
INSERT INTO projects (project_name, status, budget) VALUES ('Migration Project', 'IN_PROGRESS', 50000.00);

CREATE INDEX idx_user_email ON users_profiles(email);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_due_date ON project_tasks(due_date);
CREATE INDEX idx_log_event_time ON system_logs(event_time);

INSERT INTO system_logs (event_type, event_data, severity_level) VALUES ('INIT', 'System tables initialized', 'INFO');
INSERT INTO system_logs (event_type, event_data, severity_level) VALUES ('USER_CREATE', 'Admin account created', 'INFO');

ALTER TABLE users_profiles ADD COLUMN internal_code VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;

INSERT INTO project_tasks (task_name, project_id, severity, priority_score) VALUES ('Database Schema Setup', 1, 'HIGH', 10);
INSERT INTO project_tasks (task_name, project_id, severity, priority_score) VALUES ('User Security Configuration', 1, 'CRITICAL', 20);
INSERT INTO project_tasks (task_name, project_id, severity, priority_score) VALUES ('Logging Setup', 1, 'MEDIUM', 5);

UPDATE users_profiles SET account_status = 'VERIFIED' WHERE username = 'admin_user';
UPDATE projects SET updated_at = CURRENT_TIMESTAMP WHERE status = 'IN_PROGRESS';

CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_completion ON project_tasks(is_completed);

INSERT INTO system_logs (event_type, event_data, severity_level) VALUES ('DB_UPDATE', 'Tables altered successfully', 'INFO');
INSERT INTO system_logs (event_type, event_data, severity_level) VALUES ('DB_UPDATE', 'Indexes created successfully', 'INFO');

ALTER TABLE users_profiles ADD COLUMN failed_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;

INSERT INTO project_members (project_id, user_id, role_name, is_lead) VALUES (1, 1, 'ADMINISTRATOR', TRUE);

INSERT INTO system_logs (event_type, event_data, severity_level) VALUES ('USER_ASSIGN', 'Admin user assigned to project', 'INFO');

UPDATE project_tasks SET completion_percentage = 50 WHERE severity = 'CRITICAL';
UPDATE project_tasks SET severity = 'LOW' WHERE priority_score < 10;

INSERT INTO system_logs (event_type, event_data, severity_level) VALUES ('MAINTENANCE', 'Performance tuning updates applied', 'INFO');

CREATE INDEX idx_user_status ON users_profiles(account_status);
CREATE INDEX idx_project_budget ON projects(budget);

COMMIT;