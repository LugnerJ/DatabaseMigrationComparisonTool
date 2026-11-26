DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 0,
    due_date TIMESTAMP WITH TIME ZONE,
    created_by INTEGER REFERENCES users(user_id)
);
CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    change_description TEXT,
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    changed_by INTEGER REFERENCES users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES users(user_id),
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;
INSERT INTO users (username, email) VALUES ('admin', 'admin@company.com');
INSERT INTO projects (project_name, budget, status, owner_id) VALUES ('Alpha Project', 50000.00, 'OPEN', 1);
INSERT INTO tasks (project_id, title, description, created_by) VALUES (1, 'Design Database', 'Draft the schema', 1);
INSERT INTO tasks (project_id, title, description, created_by) VALUES (1, 'Setup CI/CD', 'Implement pipelines', 1);
INSERT INTO tasks (project_id, title, description, created_by) VALUES (1, 'Write Docs', 'Create documentation', 1);
INSERT INTO tasks (project_id, title, description, created_by) VALUES (1, 'Security Audit', 'Perform vulnerability scan', 1);
INSERT INTO tasks (project_id, title, description, created_by) VALUES (1, 'Refactor Legacy', 'Fix technical debt', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial phase started', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Pipeline config ready', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'Doc draft pushed', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (4, 'Security scans running', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (5, 'Found duplicates', 1);
INSERT INTO task_history (task_id, change_description, changed_by) VALUES (1, 'Status changed to In-Progress', 1);
INSERT INTO task_history (task_id, change_description, changed_by) VALUES (2, 'Status changed to Review', 1);
INSERT INTO task_history (task_id, change_description, changed_by) VALUES (3, 'Status changed to Done', 1);
INSERT INTO task_history (task_id, change_description, changed_by) VALUES (4, 'Status changed to In-Progress', 1);
INSERT INTO task_history (task_id, change_description, changed_by) VALUES (5, 'Status changed to Blocked', 1);
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Support');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Observer');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN external_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
UPDATE users SET department = 'IT' WHERE user_id = 1;
UPDATE projects SET region = 'EMEA' WHERE project_id = 1;
UPDATE tasks SET estimated_hours = 20 WHERE task_id = 1;
UPDATE tasks SET estimated_hours = 15 WHERE task_id = 2;
UPDATE tasks SET estimated_hours = 10 WHERE task_id = 3;
UPDATE tasks SET estimated_hours = 40 WHERE task_id = 4;
UPDATE tasks SET estimated_hours = 30 WHERE task_id = 5;
INSERT INTO users (username, email, department) VALUES ('alice', 'alice@company.com', 'Dev');
INSERT INTO users (username, email, department) VALUES ('bob', 'bob@company.com', 'Dev');
INSERT INTO users (username, email, department) VALUES ('charlie', 'charlie@company.com', 'QA');
INSERT INTO users (username, email, department) VALUES ('dave', 'dave@company.com', 'QA');
INSERT INTO users (username, email, department) VALUES ('eve', 'eve@company.com', 'Ops');
INSERT INTO projects (project_name, budget, status, owner_id, region) VALUES ('Beta Project', 75000.00, 'PLANNING', 1, 'APAC');
INSERT INTO project_assignments (project_id, user_id, role_name, is_remote) VALUES (2, 2, 'Developer', TRUE);
INSERT INTO project_assignments (project_id, user_id, role_name, is_remote) VALUES (2, 3, 'Developer', FALSE);
INSERT INTO project_assignments (project_id, user_id, role_name, is_remote) VALUES (2, 4, 'Tester', TRUE);
INSERT INTO project_assignments (project_id, user_id, role_name, is_remote) VALUES (2, 5, 'DevOps', FALSE);
UPDATE tasks SET actual_hours = 18 WHERE task_id = 1;
UPDATE tasks SET actual_hours = 12 WHERE task_id = 2;
UPDATE tasks SET actual_hours = 8 WHERE task_id = 3;
UPDATE tasks SET actual_hours = 35 WHERE task_id = 4;
UPDATE tasks SET actual_hours = 25 WHERE task_id = 5;
INSERT INTO task_comments (task_id, comment_text, author_id, is_flagged) VALUES (1, 'Refactoring done', 2, FALSE);
INSERT INTO task_comments (task_id, comment_text, author_id, is_flagged) VALUES (2, 'CI configured', 2, FALSE);
INSERT INTO task_comments (task_id, comment_text, author_id, is_flagged) VALUES (3, 'Docs finalized', 3, FALSE);
INSERT INTO task_comments (task_id, comment_text, author_id, is_flagged) VALUES (4, 'Security report ready', 4, FALSE);
INSERT INTO task_comments (task_id, comment_text, author_id, is_flagged) VALUES (5, 'Legacy fixed', 5, FALSE);
UPDATE projects SET status = 'COMPLETED' WHERE project_id = 1;
UPDATE users SET is_active = FALSE WHERE username = 'eve';
ALTER TABLE tasks RENAME COLUMN title TO task_title;
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE projects RENAME COLUMN region TO location;
ALTER TABLE users RENAME COLUMN phone_number TO contact_number;
ALTER TABLE users RENAME COLUMN department TO team_name;
ALTER TABLE task_comments RENAME COLUMN comment_text TO content;
ALTER TABLE task_history RENAME COLUMN change_description TO summary;
ALTER TABLE project_assignments RENAME COLUMN role_name TO project_role;
ALTER TABLE project_assignments RENAME COLUMN assigned_at TO joining_date;
ALTER TABLE tasks RENAME TO project_tasks;
ALTER TABLE project_tasks RENAME COLUMN task_id TO id;
ALTER TABLE projects RENAME TO company_projects;
ALTER TABLE company_projects RENAME COLUMN project_id TO id;
ALTER TABLE users RENAME TO system_users;
ALTER TABLE system_users RENAME COLUMN user_id TO id;