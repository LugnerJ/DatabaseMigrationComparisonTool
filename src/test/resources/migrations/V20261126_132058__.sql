DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    full_name TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status TEXT DEFAULT 'planning'
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    role TEXT
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_logs (
    log_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    change_detail TEXT,
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON users TO project_manager;
GRANT SELECT, INSERT ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN department TEXT;
ALTER TABLE users ADD COLUMN employee_code TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN completed_by INTEGER REFERENCES users(user_id);
ALTER TABLE project_assignments ADD COLUMN assigned_date DATE;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_logs ADD COLUMN modified_by INTEGER REFERENCES users(user_id);
INSERT INTO users (username, email, full_name, department) VALUES ('admin', 'admin@org.com', 'Admin User', 'IT');
INSERT INTO projects (project_name, status, budget) VALUES ('Migration Project', 'active', 50000.00);
INSERT INTO tasks (title, description, project_id) VALUES ('Initial Setup', 'Setup DB schema', 1);
INSERT INTO project_assignments (user_id, project_id, role) VALUES (1, 1, 'Owner');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Ready for deployment');
INSERT INTO task_logs (task_id, change_detail, modified_by) VALUES (1, 'Task created', 1);
INSERT INTO users (username, email, full_name, department) VALUES ('dev1', 'dev1@org.com', 'Developer One', 'Dev');
INSERT INTO users (username, email, full_name, department) VALUES ('dev2', 'dev2@org.com', 'Developer Two', 'Dev');
INSERT INTO users (username, email, full_name, department) VALUES ('dev3', 'dev3@org.com', 'Developer Three', 'Dev');
INSERT INTO users (username, email, full_name, department) VALUES ('dev4', 'dev4@org.com', 'Developer Four', 'Dev');
INSERT INTO users (username, email, full_name, department) VALUES ('dev5', 'dev5@org.com', 'Developer Five', 'Dev');
INSERT INTO users (username, email, full_name, department) VALUES ('dev6', 'dev6@org.com', 'Developer Six', 'Dev');
INSERT INTO users (username, email, full_name, department) VALUES ('dev7', 'dev7@org.com', 'Developer Seven', 'Dev');
INSERT INTO users (username, email, full_name, department) VALUES ('dev8', 'dev8@org.com', 'Developer Eight', 'Dev');
INSERT INTO users (username, email, full_name, department) VALUES ('dev9', 'dev9@org.com', 'Developer Nine', 'Dev');
INSERT INTO users (username, email, full_name, department) VALUES ('dev10', 'dev10@org.com', 'Developer Ten', 'Dev');
INSERT INTO projects (project_name, status, budget) VALUES ('Web App', 'planning', 10000.00);
INSERT INTO projects (project_name, status, budget) VALUES ('Mobile App', 'planning', 20000.00);
INSERT INTO projects (project_name, status, budget) VALUES ('Cloud Infra', 'active', 30000.00);
INSERT INTO projects (project_name, status, budget) VALUES ('Data Pipeline', 'active', 40000.00);
INSERT INTO projects (project_name, status, budget) VALUES ('AI Model', 'planning', 50000.00);
INSERT INTO projects (project_name, status, budget) VALUES ('Security Audit', 'active', 60000.00);
INSERT INTO projects (project_name, status, budget) VALUES ('QoS Testing', 'planning', 70000.00);
INSERT INTO projects (project_name, status, budget) VALUES ('Reporting', 'active', 80000.00);
INSERT INTO projects (project_name, status, budget) VALUES ('Marketing', 'planning', 90000.00);
INSERT INTO projects (project_name, status, budget) VALUES ('Logistics', 'active', 100000.00);
INSERT INTO tasks (title, description, project_id) VALUES ('Task 2', 'Work item 2', 2);
INSERT INTO tasks (title, description, project_id) VALUES ('Task 3', 'Work item 3', 3);
INSERT INTO tasks (title, description, project_id) VALUES ('Task 4', 'Work item 4', 4);
INSERT INTO tasks (title, description, project_id) VALUES ('Task 5', 'Work item 5', 5);
INSERT INTO tasks (title, description, project_id) VALUES ('Task 6', 'Work item 6', 6);
INSERT INTO tasks (title, description, project_id) VALUES ('Task 7', 'Work item 7', 7);
INSERT INTO tasks (title, description, project_id) VALUES ('Task 8', 'Work item 8', 8);
INSERT INTO tasks (title, description, project_id) VALUES ('Task 9', 'Work item 9', 9);
INSERT INTO tasks (title, description, project_id) VALUES ('Task 10', 'Work item 10', 10);
INSERT INTO tasks (title, description, project_id) VALUES ('Task 11', 'Work item 11', 1);
INSERT INTO tasks (title, description, project_id) VALUES ('Task 12', 'Work item 12', 2);
INSERT INTO tasks (title, description, project_id) VALUES ('Task 13', 'Work item 13', 3);
INSERT INTO tasks (title, description, project_id) VALUES ('Task 14', 'Work item 14', 4);
INSERT INTO tasks (title, description, project_id) VALUES ('Task 15', 'Work item 15', 5);
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 2, 'Note 1');
INSERT INTO task_comments (task_id, user_id, content) VALUES (3, 3, 'Note 2');
INSERT INTO task_comments (task_id, user_id, content) VALUES (4, 4, 'Note 3');
INSERT INTO task_comments (task_id, user_id, content) VALUES (5, 5, 'Note 4');
INSERT INTO task_comments (task_id, user_id, content) VALUES (6, 6, 'Note 5');
INSERT INTO task_comments (task_id, user_id, content) VALUES (7, 7, 'Note 6');
INSERT INTO task_comments (task_id, user_id, content) VALUES (8, 8, 'Note 7');
INSERT INTO task_comments (task_id, user_id, content) VALUES (9, 9, 'Note 8');
INSERT INTO task_comments (task_id, user_id, content) VALUES (10, 10, 'Note 9');
INSERT INTO task_logs (task_id, change_detail, modified_by) VALUES (2, 'Log 1', 2);
INSERT INTO task_logs (task_id, change_detail, modified_by) VALUES (3, 'Log 2', 3);
INSERT INTO task_logs (task_id, change_detail, modified_by) VALUES (4, 'Log 3', 4);
INSERT INTO task_logs (task_id, change_detail, modified_by) VALUES (5, 'Log 4', 5);
INSERT INTO task_logs (task_id, change_detail, modified_by) VALUES (6, 'Log 5', 6);
INSERT INTO task_logs (task_id, change_detail, modified_by) VALUES (7, 'Log 6', 7);
INSERT INTO task_logs (task_id, change_detail, modified_by) VALUES (8, 'Log 7', 8);
INSERT INTO task_logs (task_id, change_detail, modified_by) VALUES (9, 'Log 8', 9);
INSERT INTO task_logs (task_id, change_detail, modified_by) VALUES (10, 'Log 9', 10);
COMMIT;