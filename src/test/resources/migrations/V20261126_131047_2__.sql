DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_manager;
DROP ROLE IF EXISTS app_user_developer;

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER app_user_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO app_user_manager;
GRANT developer_role TO app_user_developer;

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    first_name TEXT,
    last_name TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES user_profiles(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_name TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(project_id, user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    task_name TEXT NOT NULL,
    task_description TEXT,
    priority INTEGER DEFAULT 1,
    status TEXT DEFAULT 'pending',
    due_date DATE,
    estimated_hours INTEGER,
    completed_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON project_members TO developer_role;

INSERT INTO user_profiles (username, email, first_name, last_name) VALUES ('admin_user', 'admin@example.com', 'System', 'Admin');
INSERT INTO user_profiles (username, email, first_name, last_name) VALUES ('dev_user', 'dev@example.com', 'Dev', 'User');

INSERT INTO projects (project_name, description, owner_id, budget, start_date) 
VALUES ('Core System Upgrade', 'Refactoring the main database engine', 1, 50000.00, '2024-01-01');

INSERT INTO project_members (project_id, user_id, role_name) 
VALUES (1, 2, 'Lead Developer');

INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, priority, status, estimated_hours)
VALUES (1, 2, 'Setup Schema', 'Initialize the base tables', 5, 'in-progress', 20);

INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, priority, status, estimated_hours)
VALUES (1, 2, 'Optimize Queries', 'Review execution plans', 4, 'pending', 15);

INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, priority, status, estimated_hours)
VALUES (1, 1, 'Budget Approval', 'Sign off on project costs', 3, 'pending', 5);

INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, priority, status, estimated_hours)
VALUES (1, 2, 'Write Documentation', 'Document the new API', 2, 'pending', 10);

INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, priority, status, estimated_hours)
VALUES (1, 2, 'Unit Tests', 'Implement test suite', 5, 'pending', 30);

ALTER TABLE projects ADD COLUMN version_tag TEXT DEFAULT '1.0.0';
ALTER TABLE user_profiles ADD COLUMN secondary_email TEXT;
ALTER TABLE project_tasks ADD COLUMN difficulty_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN preferred_language TEXT DEFAULT 'en';
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_project_tasks_assigned_to ON project_tasks(assigned_to);
CREATE INDEX idx_projects_owner_id ON projects(owner_id);
CREATE INDEX idx_user_profiles_email ON user_profiles(email);
CREATE INDEX idx_project_members_project_id ON project_members(project_id);

UPDATE project_tasks SET status = 'completed' WHERE priority > 4 AND task_name = 'Setup Schema';
UPDATE projects SET budget = budget * 1.1 WHERE is_public = FALSE;
UPDATE user_profiles SET is_active = FALSE WHERE username = 'old_user';

INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, status)
SELECT project_id, owner_id, 'Audit Task', 1, 'pending' FROM projects WHERE budget > 10000;

DELETE FROM project_tasks WHERE status = 'archived';
DELETE FROM project_members WHERE role_name = 'guest';

COMMIT;