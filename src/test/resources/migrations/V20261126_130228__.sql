DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_auth;
DROP USER IF EXISTS service_app_user;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    profile_data TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    manager_id INTEGER REFERENCES users_auth(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_auth(user_id),
    role_name TEXT,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_auth(user_id),
    title TEXT NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    is_completed BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP,
    notes TEXT
);
GRANT SELECT, INSERT, UPDATE ON users_auth TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app_user;
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS secondary_email TEXT;
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS phone_number TEXT;
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS bio TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS department TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_level INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_code TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS location TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS attachment_path TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS feedback_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_id INTEGER;
INSERT INTO users_auth (username, email, bio) VALUES ('admin', 'admin@corp.com', 'System Administrator');
INSERT INTO projects (name, description, budget, status) VALUES ('Migration Alpha', 'Database Refactoring', 50000.00, 'active');
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Schema Creation', 1, 10);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'User Setup', 2, 5);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Permission Granting', 1, 2);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Data Validation', 3, 8);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Report Generation', 2, 4);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Logging Setup', 1, 6);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Backup Routine', 1, 3);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Audit Trail', 2, 12);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'API Integration', 3, 20);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'UI Sync', 1, 7);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Documentation', 3, 15);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Security Audit', 1, 10);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Load Testing', 2, 8);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Refining Indices', 1, 4);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Error Handling', 2, 6);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Clean Up', 3, 2);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Final Review', 1, 5);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Release Prep', 1, 3);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Deployment', 1, 1);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Post Deployment', 2, 4);
UPDATE users_auth SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin';
UPDATE projects SET status = 'in-progress' WHERE name = 'Migration Alpha';
UPDATE project_tasks SET is_completed = TRUE WHERE priority = 1 AND estimated_hours < 5;
UPDATE project_tasks SET notes = 'Prioritized' WHERE priority = 1;
UPDATE project_tasks SET notes = 'Standard' WHERE priority = 2;
UPDATE project_tasks SET notes = 'Backlog' WHERE priority = 3;