DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0
);
CREATE TABLE profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    first_name TEXT,
    last_name TEXT,
    bio TEXT,
    date_of_birth DATE,
    phone_number TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES users(user_id),
    project_name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'pending'
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role TEXT,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name TEXT NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON users TO app_user_read;
GRANT SELECT ON profiles TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON project_members TO app_user_read;
GRANT SELECT ON project_tasks TO app_user_read;
GRANT SELECT, INSERT, UPDATE ON users TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON profiles TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user_write;
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE users ADD COLUMN employee_code TEXT;
ALTER TABLE users ADD COLUMN office_location TEXT;
ALTER TABLE users ADD COLUMN emergency_contact TEXT;
ALTER TABLE users ADD COLUMN security_level INTEGER DEFAULT 0;
ALTER TABLE profiles ADD COLUMN linkedin_url TEXT;
ALTER TABLE profiles ADD COLUMN github_url TEXT;
ALTER TABLE profiles ADD COLUMN twitter_handle TEXT;
ALTER TABLE profiles ADD COLUMN preferred_language TEXT;
ALTER TABLE profiles ADD COLUMN timezone TEXT;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE projects ADD COLUMN priority_level TEXT;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE projects ADD COLUMN meeting_link TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
INSERT INTO users (username, email) VALUES ('admin', 'admin@company.com');
INSERT INTO users (username, email) VALUES ('manager', 'manager@company.com');
INSERT INTO projects (owner_id, project_name, status) VALUES (1, 'Initial Setup', 'active');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Configure DB');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Set up permissions');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Migrate schemas');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Security hardening');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Load initial data');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'User authentication flow');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Email integration');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Logging implementation');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Monitoring configuration');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Backup procedures');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Testing phase');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Documentation update');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Deployment script');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Performance tuning');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Refactoring core modules');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Dependency auditing');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'User feedback integration');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'UI enhancements');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Final production release');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Retrospective meeting');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Post-launch support');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Security patch v1');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Security patch v2');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Cloud infrastructure audit');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Latency reduction');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Data integrity sweep');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Scalability assessment');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Vendor migration');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Client portal launch');