DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_data TEXT,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    project_name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planning'
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role TEXT DEFAULT 'contributor',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    due_date TIMESTAMP WITH TIME ZONE
);
INSERT INTO users (username, email) VALUES ('admin', 'admin@example.com');
INSERT INTO projects (owner_id, project_name, budget) VALUES (1, 'Alpha', 10000.00);
GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN permissions_level TEXT DEFAULT 'read-write';
INSERT INTO users (username, email, bio) VALUES ('dev_user', 'dev@example.com', 'System Developer');
INSERT INTO projects (owner_id, project_name, budget, status) VALUES (2, 'Beta', 5000.00, 'active');
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Setup DB', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Refactor Models', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Documentation', 1);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'admin');
UPDATE users SET preferences_data = 'theme: dark' WHERE username = 'admin';
UPDATE projects SET budget = 12000.00 WHERE project_name = 'Alpha';
UPDATE project_tasks SET estimated_hours = 10 WHERE priority > 2;
INSERT INTO users (username, email) SELECT 'bulk_' || i, 'bulk_' || i || '@test.com' FROM generate_series(1, 20) AS i;
INSERT INTO project_tasks (project_id, title, priority) SELECT 1, 'Task_' || i, i % 5 FROM generate_series(1, 10) AS i;
UPDATE projects SET status = 'completed' WHERE budget < 6000;
DELETE FROM project_tasks WHERE priority = 0;
ALTER TABLE users ADD COLUMN external_id UUID DEFAULT gen_random_uuid();
ALTER TABLE projects ADD COLUMN category TEXT DEFAULT 'general';
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
INSERT INTO project_tasks (project_id, title, priority, complexity_score) VALUES (2, 'Security Audit', 5, 10);
UPDATE project_tasks SET complexity_score = 5 WHERE estimated_hours > 5;
UPDATE users SET is_active = FALSE WHERE username LIKE 'bulk_1%';
INSERT INTO projects (owner_id, project_name, budget, status) VALUES (1, 'Gamma', 50000, 'pending');
ALTER TABLE users ADD COLUMN salt TEXT;
ALTER TABLE users ADD COLUMN hash_algo TEXT DEFAULT 'sha256';
ALTER TABLE project_members ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES users(user_id);
INSERT INTO project_members (project_id, user_id, role, is_primary) VALUES (3, 1, 'manager', TRUE);
UPDATE project_tasks SET due_date = CURRENT_TIMESTAMP + INTERVAL '7 days' WHERE title LIKE 'Task%';
UPDATE projects SET project_lead_id = 1 WHERE project_name = 'Alpha';
ALTER TABLE users ADD COLUMN last_ip_address TEXT;
ALTER TABLE projects ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE projects ADD COLUMN validation_code TEXT;
ALTER TABLE project_tasks ADD COLUMN validation_code TEXT;
ALTER TABLE users ADD COLUMN department TEXT;
ALTER TABLE projects ADD COLUMN department TEXT;
ALTER TABLE project_members ADD COLUMN access_token TEXT;
ALTER TABLE project_tasks ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
UPDATE projects SET department = 'IT' WHERE status = 'active';
UPDATE users SET department = 'Engineering' WHERE username = 'admin';
INSERT INTO users (username, email) VALUES ('temp_user', 'temp@example.com');
UPDATE users SET department = 'HR' WHERE username = 'temp_user';
DELETE FROM users WHERE username = 'temp_user';
ALTER TABLE users ADD COLUMN temp_col_x INTEGER DEFAULT 0;
ALTER TABLE users DROP COLUMN temp_col_x;
ALTER TABLE project_tasks ADD COLUMN task_type TEXT DEFAULT 'generic';
UPDATE project_tasks SET task_type = 'bug' WHERE title LIKE '%fix%';
INSERT INTO project_tasks (project_id, title, priority, task_type) VALUES (1, 'Fix Login Bug', 5, 'bug');
UPDATE projects SET version = version + 1 WHERE project_name = 'Alpha';
ALTER TABLE users ADD COLUMN rating INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN rating_limit INTEGER DEFAULT 5;
UPDATE users SET rating = 5 WHERE username = 'admin';
ALTER TABLE project_tasks ADD COLUMN verified_by_id INTEGER;
ALTER TABLE projects ADD COLUMN tags TEXT[];
UPDATE projects SET tags = ARRAY['core', 'stable'] WHERE project_name = 'Alpha';
UPDATE projects SET tags = ARRAY['experimental'] WHERE project_name = 'Beta';
ALTER TABLE users ADD COLUMN profile_image_url TEXT;
ALTER TABLE project_members ADD COLUMN notification_pref BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN owner_group TEXT;
UPDATE projects SET owner_group = 'admins' WHERE owner_id = 1;
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Review Docs', 2);
ALTER TABLE users ADD COLUMN last_access_method TEXT;
ALTER TABLE projects ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE project_members ADD COLUMN invite_code TEXT;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
UPDATE project_tasks SET dependency_id = 1 WHERE title = 'Refactor Models';
ALTER TABLE users ADD COLUMN migration_tag TEXT;
ALTER TABLE projects ADD COLUMN migration_tag TEXT;
ALTER TABLE project_tasks ADD COLUMN migration_tag TEXT;
UPDATE users SET migration_tag = 'v1_init';
UPDATE projects SET migration_tag = 'v1_init';
UPDATE project_tasks SET migration_tag = 'v1_init';
ALTER TABLE users ADD COLUMN debug_info TEXT;
ALTER TABLE projects ADD COLUMN debug_info TEXT;
ALTER TABLE project_tasks ADD COLUMN debug_info TEXT;
UPDATE users SET debug_info = 'none' WHERE debug_info IS NULL;
UPDATE projects SET debug_info = 'none' WHERE debug_info IS NULL;
UPDATE project_tasks SET debug_info = 'none' WHERE debug_info IS NULL;
ALTER TABLE users ADD COLUMN active_session_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN access_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN recovery_email TEXT;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN total_tasks INTEGER DEFAULT 0;
UPDATE projects SET total_tasks = (SELECT COUNT(*) FROM project_tasks WHERE project_tasks.project_id = projects.project_id);
ALTER TABLE project_tasks ADD COLUMN task_uuid UUID DEFAULT gen_random_uuid();
ALTER TABLE projects ADD COLUMN project_uuid UUID DEFAULT gen_random_uuid();
ALTER TABLE users ADD COLUMN user_uuid UUID DEFAULT gen_random_uuid()