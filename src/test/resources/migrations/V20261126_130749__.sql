DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance DECIMAL(15, 2) DEFAULT 0.00
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    priority_level INTEGER DEFAULT 1,
    start_date DATE,
    due_date DATE
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(150),
    deadline_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_name VARCHAR(200),
    task_description TEXT,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    status VARCHAR(50) DEFAULT 'pending'
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP WITHOUT TIME ZONE DEFAULT LOCALTIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_name VARCHAR(100),
    joined_at DATE
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_message TEXT,
    severity_level INTEGER,
    processed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO users_profiles (username, email) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO projects (owner_id, title, description, priority_level) VALUES (1, 'Alpha Project', 'Core development phase', 5);
INSERT INTO project_milestones (project_id, milestone_name) VALUES (1, 'Phase One Completion');
INSERT INTO project_tasks (milestone_id, task_name, task_description) VALUES (1, 'Initialize Database', 'Setup schemas and permissions');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial migration setup completed.');
INSERT INTO system_logs (event_type, event_message, severity_level) VALUES ('INFO', 'Migration sequence executed successfully', 1);

ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN budget_estimate BIGINT DEFAULT 0;
ALTER TABLE projects ADD COLUMN security_classification CHAR(1);
ALTER TABLE users_profiles ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN interaction_count INTEGER DEFAULT 0;
ALTER TABLE system_logs ADD COLUMN module_name VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN request_id UUID DEFAULT gen_random_uuid();
ALTER TABLE project_assignments ADD COLUMN access_level INTEGER DEFAULT 1;

INSERT INTO system_logs (event_type, event_message, severity_level, module_name) VALUES ('DEBUG', 'Table schemas extended', 0, 'SchemaManager');
INSERT INTO system_logs (event_type, event_message, severity_level, module_name) VALUES ('INFO', 'Finalizing migration structure', 1, 'SchemaManager');
INSERT INTO system_logs (event_type, event_message, severity_level, module_name) VALUES ('NOTICE', 'Users app_manager and data_analyst configured', 1, 'UserManager');
INSERT INTO system_logs (event_type, event_message, severity_level, module_name) VALUES ('INFO', 'System audit trail initialized', 2, 'AuditLogger');