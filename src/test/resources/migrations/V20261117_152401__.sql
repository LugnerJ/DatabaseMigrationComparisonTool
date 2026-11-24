DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS viewer_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    preferences_theme VARCHAR(50),
    preferences_notifications BOOLEAN,
    last_login TIMESTAMP,
    bio TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    owner_id INTEGER REFERENCES profiles(id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 1,
    description TEXT
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES profiles(id),
    title VARCHAR(500) NOT NULL,
    details TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(6, 2),
    actual_hours NUMERIC(6, 2),
    completion_percentage INTEGER DEFAULT 0
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES profiles(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES profiles(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE viewer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO viewer_user;
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO profiles (username, email, department_id, bio) VALUES ('alice_eng', 'alice@company.com', 1, 'Senior Engineer');
INSERT INTO profiles (username, email, department_id, bio) VALUES ('bob_mkt', 'bob@company.com', 2, 'Marketing Lead');
INSERT INTO projects (title, owner_id, status) VALUES ('Migration Project', 1, 'in_progress');
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 1, 'Database Refactor', 40.00);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial thoughts on migration');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead');
ALTER TABLE profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE profiles ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_value NUMERIC(15, 2);
UPDATE profiles SET preferences_theme = 'dark' WHERE username = 'alice_eng';
UPDATE tasks SET completion_percentage = 10 WHERE id = 1;
UPDATE departments SET budget = 600000.00 WHERE name = 'Engineering';
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Adding more detail to migration plan.');
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 1, 'Index Optimization', 12.00);
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 1, 'Security Hardening', 20.00);
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 1, 'User Auth Fixes', 8.00);
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 1, 'Review pending');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 1, 'Started working on SSL');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Consultant');
UPDATE profiles SET bio = 'Updated bio for testing' WHERE id = 1;
UPDATE projects SET status = 'active' WHERE id = 1;
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 2, 'Market Analysis', 15.00);
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 2, 'Market research initialized.');
UPDATE profiles SET phone_number = '555-0101' WHERE id = 1;
UPDATE profiles SET phone_number = '555-0102' WHERE id = 2;
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 2, 'Content Creation', 30.00);
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 1, 'Final Deployment', 5.00);
INSERT INTO task_comments (task_id, author_id, content) VALUES (5, 2, 'Drafting copy');
INSERT INTO task_comments (task_id, author_id, content) VALUES (6, 1, 'Deployment scheduled for Friday');
UPDATE projects SET client_name = 'Acme Corp', contract_value = 100000.00 WHERE id = 1;
UPDATE tasks SET severity_score = 5 WHERE id = 1;
UPDATE tasks SET severity_score = 2 WHERE id = 2;
UPDATE tasks SET severity_score = 3 WHERE id = 3;
UPDATE tasks SET severity_score = 4 WHERE id = 4;
UPDATE tasks SET severity_score = 1 WHERE id = 5;
UPDATE tasks SET severity_score = 5 WHERE id = 6;
UPDATE tasks SET severity_score = 1 WHERE id = 7;
INSERT INTO task_comments (task_id, author_id, content) VALUES (7, 1, 'Final verification started.');
UPDATE profiles SET preferences_notifications = TRUE WHERE id = 1;
UPDATE profiles SET preferences_notifications = FALSE WHERE id = 2;
INSERT INTO projects (title, owner_id, status) VALUES ('Archive Project', 2, 'completed');
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (2, 2, 'Data Export', 5.00);
UPDATE tasks SET completion_percentage = 100 WHERE id = 8;
UPDATE projects SET status = 'archived' WHERE id = 2;
INSERT INTO task_comments (task_id, author_id, content) VALUES (8, 2, 'Export successful.');
UPDATE profiles SET last_login = CURRENT_TIMESTAMP WHERE id = 1;
UPDATE profiles SET last_login = CURRENT_TIMESTAMP WHERE id = 2;