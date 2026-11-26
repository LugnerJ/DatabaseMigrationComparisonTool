DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_name TEXT DEFAULT 'user',
    login_count INTEGER DEFAULT 0,
    last_login TIMESTAMP WITH TIME ZONE,
    profile_bio TEXT,
    phone_number TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id),
    status TEXT DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    department_code TEXT,
    location_region TEXT,
    tags TEXT[]
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_date DATE DEFAULT CURRENT_DATE,
    role_in_project TEXT,
    hourly_rate NUMERIC(10, 2),
    is_lead BOOLEAN DEFAULT FALSE,
    access_level INTEGER DEFAULT 1
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    description TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status TEXT DEFAULT 'todo',
    priority_level INTEGER DEFAULT 5,
    dependency_task_id INTEGER,
    created_by INTEGER REFERENCES users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE,
    reply_to_comment_id INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assignment_date DATE,
    hours_allocated INTEGER,
    is_billable BOOLEAN DEFAULT TRUE,
    notes TEXT
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT ON project_members TO project_manager_user;
GRANT SELECT ON users TO project_manager_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE(status, actual_hours) ON tasks TO developer_user;
GRANT SELECT ON task_comments TO developer_user;
GRANT INSERT(task_id, user_id, comment_text) ON task_comments TO developer_user;
ALTER TABLE users ADD COLUMN IF NOT EXISTS department_name TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS employee_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name TEXT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS severity_score INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS verification_code TEXT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS sentiment_score REAL;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS approved_by INTEGER;
INSERT INTO users (username, email, role_name, profile_bio) VALUES ('admin_user', 'admin@example.com', 'admin', 'System Administrator');
INSERT INTO projects (project_name, budget, status) VALUES ('Alpha Infrastructure', 50000.00, 'in-progress');
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Initial Setup', 'completed');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Infrastructure successfully provisioned');
INSERT INTO project_assignments (project_id, user_id, hours_allocated) VALUES (1, 1, 40);
INSERT INTO users (username, email, role_name) VALUES ('pm_1', 'pm1@test.com', 'manager');
INSERT INTO users (username, email, role_name) VALUES ('dev_1', 'dev1@test.com', 'developer');
INSERT INTO projects (project_name, budget, status) VALUES ('Beta Migration', 75000.00, 'planning');
INSERT INTO tasks (project_id, title, status) VALUES (2, 'Database Migration', 'pending');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Planning phase initiated');
INSERT INTO project_members (project_id, user_id, role_in_project) VALUES (2, 3, 'Backend Developer');
INSERT INTO project_assignments (project_id, user_id, hours_allocated) VALUES (2, 3, 120);
INSERT INTO projects (project_name, budget, status) VALUES ('Gamma Analytics', 120000.00, 'active');
INSERT INTO tasks (project_id, title, status) VALUES (3, 'Data Modeling', 'in-progress');
INSERT INTO tasks (project_id, title, status) VALUES (3, 'API Development', 'pending');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'Model schema design started');
INSERT INTO project_members (project_id, user_id, role_in_project) VALUES (3, 2, 'Project Lead');
INSERT INTO projects (project_name, budget, status) VALUES ('Delta Research', 200000.00, 'active');
INSERT INTO tasks (project_id, title, status) VALUES (4, 'Survey Design', 'completed');
INSERT INTO tasks (project_id, title, status) VALUES (4, 'Field Testing', 'pending');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 1, 'Initial survey approved');
INSERT INTO project_members (project_id, user_id, role_in_project) VALUES (4, 1, 'Principal Investigator');
INSERT INTO projects (project_name, budget, status) VALUES ('Epsilon Cloud', 95000.00, 'planning');
INSERT INTO tasks (project_id, title, status) VALUES (5, 'Cloud Architecture', 'planning');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 2, 'Cloud provider selection pending');
INSERT INTO project_assignments (project_id, user_id, hours_allocated) VALUES (5, 3, 200);
INSERT INTO users (username, email, role_name) VALUES ('dev_2', 'dev2@test.com', 'developer');
INSERT INTO project_members (project_id, user_id, role_in_project) VALUES (5, 4, 'Cloud Engineer');
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Documentation', 'pending');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 4, 'Updating documentation');
INSERT INTO project_assignments (project_id, user_id, hours_allocated) VALUES (1, 4, 15);
INSERT INTO projects (project_name, budget, status) VALUES ('Zeta Platform', 300000.00, 'active');
INSERT INTO tasks (project_id, title, status) VALUES (6, 'Core Engine', 'in-progress');
INSERT INTO project_members (project_id, user_id, role_in_project) VALUES (6, 2, 'Senior Developer');
INSERT INTO project_assignments (project_id, user_id, hours_allocated) VALUES (6, 4, 300)