DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_audit_logs;
DROP USER IF EXISTS service_app_user;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    bio TEXT,
    preferences TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES user_profiles(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'draft'
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    due_date TIMESTAMP,
    priority INTEGER DEFAULT 1,
    progress_percentage INTEGER DEFAULT 0
);
CREATE TABLE system_audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    entity_name VARCHAR(100),
    performed_by VARCHAR(100),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_profiles TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO service_app_user;
GRANT SELECT, INSERT ON TABLE system_audit_logs TO service_app_user;
CREATE INDEX idx_user_email ON user_profiles(email);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);
CREATE INDEX idx_audit_event ON system_audit_logs(event_type);
INSERT INTO user_profiles (username, email, bio) VALUES ('admin_user', 'admin@internal.com', 'System administrator');
INSERT INTO projects (name, description, owner_id, budget, status) VALUES ('Project Alpha', 'Infrastructure overhaul', 1, 50000.00, 'active');
INSERT INTO project_tasks (project_id, title, description, assigned_to, priority) VALUES (1, 'Setup DB', 'Initialize schema', 1, 1);
INSERT INTO project_tasks (project_id, title, description, assigned_to, priority) VALUES (1, 'Configure Networking', 'Configure VPC', 1, 2);
INSERT INTO system_audit_logs (event_type, entity_name, performed_by, details) VALUES ('CREATE', 'projects', 'admin_user', 'Created project Alpha');
INSERT INTO system_audit_logs (event_type, entity_name, performed_by, details) VALUES ('CREATE', 'project_tasks', 'admin_user', 'Added task Setup DB');
INSERT INTO system_audit_logs (event_type, entity_name, performed_by, details) VALUES ('CREATE', 'project_tasks', 'admin_user', 'Added task Configure Networking');
INSERT INTO user_profiles (username, email, bio) VALUES ('dev_user_01', 'dev01@company.com', 'Backend developer');
INSERT INTO user_profiles (username, email, bio) VALUES ('dev_user_02', 'dev02@company.com', 'Frontend developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Designer');
UPDATE projects SET status = 'in_progress' WHERE project_id = 1;
INSERT INTO system_audit_logs (event_type, entity_name, performed_by, details) VALUES ('UPDATE', 'projects', 'admin_user', 'Changed project status to in_progress');
UPDATE project_tasks SET progress_percentage = 25 WHERE title = 'Setup DB';
UPDATE project_tasks SET progress_percentage = 10 WHERE title = 'Configure Networking';
INSERT INTO system_audit_logs (event_type, entity_name, performed_by, details) VALUES ('UPDATE', 'project_tasks', 'dev_user_01', 'Updated task progress');
INSERT INTO system_audit_logs (event_type, entity_name, performed_by, details) VALUES ('UPDATE', 'project_tasks', 'dev_user_02', 'Updated task progress');
INSERT INTO user_profiles (username, email, bio) VALUES ('manager_user', 'manager@company.com', 'Project Manager');
INSERT INTO projects (name, description, owner_id, budget, status) VALUES ('Beta Project', 'Mobile app launch', 4, 120000.00, 'planning');
INSERT INTO project_tasks (project_id, title, description, assigned_to, priority) VALUES (2, 'Draft UI', 'Mockups for mobile', 3, 3);
INSERT INTO system_audit_logs (event_type, entity_name, performed_by, details) VALUES ('CREATE', 'projects', 'manager_user', 'Created project Beta');
INSERT INTO system_audit_logs (event_type, entity_name, performed_by, details) VALUES ('CREATE', 'project_tasks', 'manager_user', 'Added task Draft UI');
ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE system_audit_logs ADD COLUMN severity_level INTEGER DEFAULT 1;
ALTER TABLE user_profiles ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE system_audit_logs ADD COLUMN request_id VARCHAR(100);
UPDATE user_profiles SET department = 'IT' WHERE username = 'admin_user';
UPDATE user_profiles SET department = 'Engineering' WHERE username LIKE 'dev_user%';
UPDATE projects SET category = 'Infrastructure' WHERE name = 'Project Alpha';
UPDATE projects SET category = 'Software' WHERE name = 'Beta Project';
UPDATE project_tasks SET complexity_score = 5 WHERE title = 'Setup DB';
UPDATE project_tasks SET complexity_score = 3 WHERE title = 'Configure Networking';
UPDATE project_tasks SET complexity_score = 8 WHERE title = 'Draft UI';
UPDATE project_members SET hours_allocated = 40.0 WHERE role = 'Developer';
UPDATE project_members SET hours_allocated = 20.0 WHERE role = 'Designer';
INSERT INTO system_audit_logs (event_type, entity_name, performed_by, details) VALUES ('ALTER', 'tables', 'admin_user', 'Applied schema updates');
INSERT INTO system_audit_logs (event_type, entity_name, performed_by, details) VALUES ('UPDATE', 'user_profiles', 'admin_user', 'Updated user departments');
INSERT INTO system_audit_logs (event_type, entity_name, performed_by, details) VALUES ('UPDATE', 'projects', 'admin_user', 'Updated project categories');
INSERT INTO system_audit_logs (event_type, entity_name, performed_by, details) VALUES ('UPDATE', 'project_tasks', 'admin_user', 'Assigned complexity scores');
INSERT INTO system_audit_logs (event_type, entity_name, performed_by, details) VALUES ('UPDATE', 'project_members', 'admin_user', 'Assigned hours to members');
INSERT INTO user_profiles (username, email, bio) VALUES ('qa_user', 'qa@company.com', 'Quality Assurance');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 5, 'QA');
INSERT INTO project_tasks (project_id, title, description, assigned_to, priority) VALUES (2, 'Test UI', 'Test flow', 5, 2);
INSERT INTO system_audit_logs (event_type, entity_name, performed_by, details) VALUES ('CREATE', 'user_profiles', 'admin_user', 'Added QA user');
INSERT INTO system_audit_logs (event_type, entity_name, performed_by, details) VALUES ('CREATE', 'project_members', 'admin_user', 'Assigned QA to project');
INSERT INTO system_audit_logs (event_type, entity_name, performed_by, details) VALUES ('CREATE', 'project_tasks', 'admin_user', 'Added testing task');
UPDATE user_profiles SET department = 'QA' WHERE username = 'qa_user';
UPDATE project_members SET hours_allocated = 30.0 WHERE role = 'QA';
INSERT INTO system_audit_logs (event_type, entity_name, performed_by, details) VALUES ('UPDATE', 'user_profiles', 'admin_user', 'Set QA department');
INSERT INTO system_audit_logs (event_type, entity_name, performed_by, details) VALUES ('UPDATE', 'project_members', 'admin_user', 'Set hours for QA');
CREATE TABLE config_settings (key VARCHAR(50) PRIMARY KEY, value VARCHAR(255));
INSERT INTO config_settings (key, value) VALUES ('version', '1.0.0'), ('maintenance', 'false'), ('region', 'us-east-1');
GRANT SELECT ON TABLE config_settings TO service_app_user;
INSERT INTO system_audit_logs (event_type, entity_name, performed_by, details) VALUES ('CREATE', 'config_settings', 'admin_user', 'Initialized configuration table');