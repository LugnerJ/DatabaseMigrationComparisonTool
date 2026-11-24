DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS team_member;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    full_name TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    department_code TEXT,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE NOT NULL,
    budget NUMERIC(15, 2),
    owner_id INTEGER REFERENCES users(user_id),
    status TEXT DEFAULT 'planned',
    priority_level INTEGER,
    description TEXT,
    is_public BOOLEAN DEFAULT FALSE,
    completion_target DATE
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    severity TEXT,
    tags TEXT[],
    created_by INTEGER REFERENCES users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name TEXT,
    assigned_on DATE DEFAULT CURRENT_DATE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER team_member WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON users TO team_member;
GRANT SELECT ON projects TO team_member;
GRANT SELECT, INSERT ON tasks TO team_member;
GRANT SELECT, INSERT ON task_comments TO team_member;
INSERT INTO users (username, email, full_name, bio) VALUES ('admin_user', 'admin@org.com', 'System Administrator', 'Manages system operations');
INSERT INTO projects (project_name, start_date, budget, owner_id) VALUES ('Alpha Project', '2023-01-01', 50000.00, 1);
INSERT INTO tasks (project_id, title, details, severity) VALUES (1, 'Initial Setup', 'Initialize server environment', 'high');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Starting the implementation phase');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead Developer');
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN office_location TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE tasks ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN environment TEXT;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN efficiency_score INTEGER;
INSERT INTO users (username, email, full_name) VALUES ('manager_01', 'm01@org.com', 'John Smith');
INSERT INTO users (username, email, full_name) VALUES ('member_01', 'mem01@org.com', 'Jane Doe');
INSERT INTO projects (project_name, start_date, budget, owner_id) VALUES ('Beta Project', '2023-06-01', 75000.00, 2);
INSERT INTO tasks (project_id, title, details, severity) VALUES (2, 'Database Schema', 'Define relational mapping', 'critical');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 3, 'Schema looks good to go');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 3, 'Database Engineer');
INSERT INTO users (username, email, full_name) VALUES ('dev_01', 'd01@org.com', 'Alice Brown');
INSERT INTO users (username, email, full_name) VALUES ('dev_02', 'd02@org.com', 'Bob White');
INSERT INTO tasks (project_id, title, details, severity) VALUES (1, 'Frontend UI', 'Create dashboard layout', 'medium');
INSERT INTO tasks (project_id, title, details, severity) VALUES (2, 'API Integration', 'Connect microservices', 'high');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'UI components drafted');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 4, 'Frontend Dev');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 5, 'Backend Dev');
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE users ADD COLUMN internal_id UUID DEFAULT gen_random_uuid();
ALTER TABLE projects ADD COLUMN git_repository_url TEXT;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_rights TEXT;
INSERT INTO users (username, email, full_name) VALUES ('support_01', 's01@org.com', 'Charlie Green');
INSERT INTO projects (project_name, start_date, budget, owner_id) VALUES ('Gamma Project', '2024-01-01', 25000.00, 2);
INSERT INTO tasks (project_id, title, details, severity) VALUES (3, 'Patch Deployment', 'Apply security hotfix', 'critical');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 6, 'Patches applied successfully');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (3, 6, 'System Support');
ALTER TABLE users ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ALTER COLUMN tags SET DEFAULT ARRAY[]::TEXT[];
ALTER TABLE projects ALTER COLUMN is_public SET DEFAULT FALSE;
ALTER TABLE task_comments ALTER COLUMN posted_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN assigned_on SET DEFAULT CURRENT_DATE;
INSERT INTO users (username, email, full_name) VALUES ('qa_01', 'qa01@org.com', 'Diana Black');
INSERT INTO projects (project_name, start_date, budget, owner_id) VALUES ('Delta Project', '2024-02-01', 30000.00, 2);
INSERT INTO tasks (project_id, title, details, severity) VALUES (4, 'Regression Test', 'Execute full suite', 'medium');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 7, 'All tests passed');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (4, 7, 'QA Engineer')