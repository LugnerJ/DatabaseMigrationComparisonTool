DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_theme VARCHAR(50) DEFAULT 'light',
    login_count INT DEFAULT 0,
    last_login TIMESTAMP,
    internal_ref_code UUID DEFAULT gen_random_uuid()
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INT REFERENCES user_profiles(user_id),
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'draft',
    start_date DATE,
    end_date DATE,
    is_public BOOLEAN DEFAULT FALSE,
    max_collaborators INT DEFAULT 10,
    tags VARCHAR(255)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES user_profiles(user_id),
    role VARCHAR(50) DEFAULT 'viewer',
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    can_edit BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES user_profiles(user_id),
    task_name VARCHAR(255) NOT NULL,
    priority INT DEFAULT 1,
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours FLOAT,
    actual_hours FLOAT,
    complexity_level VARCHAR(20) DEFAULT 'low'
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(100),
    entity_name VARCHAR(100),
    entity_id INT,
    performed_by INT REFERENCES user_profiles(user_id),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
GRANT SELECT, INSERT, UPDATE ON user_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;
GRANT SELECT, INSERT ON audit_logs TO service_app;
INSERT INTO user_profiles (username, email) VALUES ('admin_user', 'admin@internal.com');
INSERT INTO projects (owner_id, project_name, budget, status) VALUES (1, 'Alpha Initiative', 50000.00, 'active');
INSERT INTO project_tasks (project_id, task_name, priority, complexity_level) VALUES (1, 'Initial Database Setup', 5, 'high');
INSERT INTO project_tasks (project_id, task_name, priority, complexity_level) VALUES (1, 'Refine Migration Scripts', 4, 'medium');
INSERT INTO project_tasks (project_id, task_name, priority, complexity_level) VALUES (1, 'Document Schema', 2, 'low');
INSERT INTO project_tasks (project_id, task_name, priority, complexity_level) VALUES (1, 'Integrate Authentication', 5, 'high');
INSERT INTO project_tasks (project_id, task_name, priority, complexity_level) VALUES (1, 'Review Security Policies', 4, 'medium');
INSERT INTO audit_logs (action_type, entity_name, entity_id, performed_by, details) VALUES ('CREATE', 'project', 1, 1, 'Initial creation of Alpha Initiative');
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS timezone VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS bio TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS avatar_url TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS department VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS account_type VARCHAR(20) DEFAULT 'standard';
ALTER TABLE projects ADD COLUMN IF NOT EXISTS progress_percentage INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS category VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_score INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS version_id INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS custom_data TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS notes TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS milestone_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS attachment_path TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS created_by INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP;
INSERT INTO user_profiles (username, email, department) VALUES ('dev_lead', 'dev@company.com', 'Engineering');
INSERT INTO projects (owner_id, project_name, budget, status, category) VALUES (2, 'Beta Migration', 12000.00, 'planning', 'Infrastructure');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'manager');
INSERT INTO audit_logs (action_type, entity_name, entity_id, performed_by, details) VALUES ('UPDATE', 'user', 1, 1, 'Profile update for Admin');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, complexity_level) VALUES (2, 2, 'Prepare Environment', 3, 'medium');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, complexity_level) VALUES (2, 2, 'Backup Data', 5, 'high');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, complexity_level) VALUES (2, 2, 'Test Connection', 2, 'low');
INSERT INTO audit_logs (action_type, entity_name, entity_id, performed_by, details) VALUES ('INSERT', 'task', 6, 2, 'Task created for Beta Migration');
INSERT INTO audit_logs (action_type, entity_name, entity_id, performed_by, details) VALUES ('INSERT', 'task', 7, 2, 'Task created for Beta Migration');
INSERT INTO audit_logs (action_type, entity_name, entity_id, performed_by, details) VALUES ('INSERT', 'task', 8, 2, 'Task created for Beta Migration');
INSERT INTO user_profiles (username, email, department) VALUES ('ops_manager', 'ops@company.com', 'Operations');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'viewer');
INSERT INTO project_members (project_id, user_id, role, can_edit) VALUES (2, 3, 'editor', TRUE);
INSERT INTO audit_logs (action_type, entity_name, entity_id, performed_by, details) VALUES ('ASSIGN', 'member', 3, 1, 'Added ops_manager to project Beta');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, complexity_level) VALUES (1, 3, 'Monitor Logs', 2, 'medium');
INSERT INTO audit_logs (action_type, entity_name, entity_id, performed_by, details) VALUES ('INSERT', 'task', 9, 3, 'Task created for Alpha Initiative');
INSERT INTO user_profiles (username, email, department) VALUES ('security_analyst', 'sec@company.com', 'Security');
INSERT INTO audit_logs (action_type, entity_name, entity_id, performed_by, details) VALUES ('CREATE', 'user', 4, 1, 'Added security analyst');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, complexity_level) VALUES (1, 4, 'Audit Permission Access', 5, 'high');
INSERT INTO audit_logs (action_type, entity_name, entity_id, performed_by, details) VALUES ('INSERT', 'task', 10, 4, 'Security audit task initialized');
INSERT INTO user_profiles (username, email, department) VALUES ('hr_coordinator', 'hr@company.com', 'HR');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 5, 'viewer');
INSERT INTO audit_logs (action_type, entity_name, entity_id, performed_by, details) VALUES ('ASSIGN', 'member', 5, 1, 'Added hr_coordinator to Alpha project');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, complexity_level) VALUES (1, 5, 'Onboard New Staff', 3, 'low');
INSERT INTO audit_logs (action_type, entity_name, entity_id, performed_by, details) VALUES ('INSERT', 'task', 11, 5, 'HR task added to project');