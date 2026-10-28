DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS editor_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE manager_role;
CREATE ROLE editor_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    category VARCHAR(100),
    tags TEXT[],
    is_public BOOLEAN DEFAULT FALSE,
    version_code VARCHAR(20)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_type VARCHAR(50),
    joined_date DATE,
    permissions_level INTEGER,
    is_admin BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    task_name VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    completion_percentage INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_blocked BOOLEAN DEFAULT FALSE,
    blocker_reason TEXT
);

GRANT SELECT, INSERT, UPDATE ON users_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, UPDATE ON project_tasks TO editor_role;
GRANT SELECT ON projects TO editor_role;
GRANT editor_role TO app_user;

ALTER TABLE users_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN department_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE users_profiles ADD COLUMN manager_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN employment_status VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN remote_allowed BOOLEAN;
ALTER TABLE users_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN security_clearance INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN billing_method VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN vendor_id INTEGER;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN last_modified_by INTEGER;
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN requires_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN attachment_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN comment_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);

INSERT INTO users_profiles (username, email, bio) VALUES ('admin_user', 'admin@example.com', 'System Administrator');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Project', 50000.00, 'active');
INSERT INTO project_members (project_id, user_id, role_type) VALUES (1, 1, 'Owner');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Initialize Database', 'completed');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Schema Creation', 'in_progress');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Role Definition', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Permission Granting', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Constraint Review', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Table Alterations', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Finalization', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Testing', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Documentation', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Cleanup', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Deployment', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Monitoring', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Support', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Audit', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Optimization', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Backup', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Security Scan', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Integrity Check', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Validation', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Synchronization', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Log Rotation', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Cache Purge', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Stats Update', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Vacuuming', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Indexing', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Config Review', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Param Tuning', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Cleanup Old Data', 'pending')