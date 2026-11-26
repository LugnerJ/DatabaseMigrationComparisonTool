DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS service_user_app;
CREATE USER service_user_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'verified',
    last_login TIMESTAMP,
    internal_code INTEGER DEFAULT 0
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget_limit NUMERIC(15, 2),
    priority_level INTEGER DEFAULT 1,
    owner_id INTEGER REFERENCES users_system(user_id),
    is_public BOOLEAN DEFAULT FALSE,
    project_category VARCHAR(100),
    tags TEXT[],
    meta_info TEXT
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role_name VARCHAR(100) DEFAULT 'viewer',
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    access_level INTEGER DEFAULT 1
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users_system(user_id),
    task_title VARCHAR(500) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP,
    status_code VARCHAR(50) DEFAULT 'pending',
    estimated_hours INTEGER DEFAULT 0,
    actual_hours INTEGER DEFAULT 0,
    created_by_user_id INTEGER REFERENCES users_system(user_id),
    complexity_score INTEGER DEFAULT 1
);
GRANT SELECT, INSERT, UPDATE ON users_system TO service_user_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_user_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user_app;
INSERT INTO users_system (username, email, account_status) VALUES ('admin_user', 'admin@internal.local', 'active');
INSERT INTO projects (project_name, description, budget_limit, owner_id) VALUES ('Core Migration', 'Database structure update', 50000.00, 1);
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Define Tables');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Define Roles');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Define Permissions');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Define Indexes');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Define Constraints');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Define Defaults');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Define Sequences');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Define Triggers');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Define Functions');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Define Views');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Define Procedures');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Define Types');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Define Schemas');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Define Domains');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Define Operators');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Define Rules');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Define Extensions');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Define Publications');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Define Subscriptions');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Define Tablespaces');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Define Foreign Tables');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Define Foreign Servers');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Define User Mappings');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Define Casts');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Define Conversions');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Define Transforms');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Define Languages');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Define Aggregates');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Define Stats');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Define Configs');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Define Dictionaries');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Define Parsers');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Define Templates');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Define Text Search');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Define Data');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Finalize');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Cleanup');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Verify');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Notify');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Archive');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Backup');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Restore');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Log');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Monitor');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Audit');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Analyze');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Vacuum');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Explain');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Report');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Close');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Commit');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Rollback');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Restart');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Pause');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Resume');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Cancel');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Stop');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Start');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Reload');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Refresh');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Reindex');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Sync');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Update');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Insert');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Delete');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Select');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Copy');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Move');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Rename');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Modify');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Change');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Configure');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Deploy');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Build');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Test');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Debug');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Optimize');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Tune');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Scale');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Extend');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Refactor');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Clean');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Secure');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Encrypt');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Decrypt');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Compress');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Archive');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Backup');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Restore');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Export');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Import');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Merge');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Split');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Map');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Transform');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Validate');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Sanitize');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Filter');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Sort');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Group');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Aggregate');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Join');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Union');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Except');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Intersect');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Distinct');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Limit');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Offset');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Fetch');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Current');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Previous');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Next');