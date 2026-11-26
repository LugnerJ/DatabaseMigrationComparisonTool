DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    profile_data VARCHAR(500),
    department_id INTEGER,
    employee_code VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    description VARCHAR(1000),
    manager_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    priority INTEGER,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users(user_id),
    estimated_hours INTEGER,
    completion_percentage INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text VARCHAR(2000),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    task_id INTEGER REFERENCES tasks(task_id),
    access_level INTEGER,
    valid_until TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON tasks TO developer;
GRANT SELECT, INSERT ON task_comments TO developer;
INSERT INTO users (username, email, department_id) VALUES ('admin_user', 'admin@corp.com', 1);
INSERT INTO projects (name, budget, status) VALUES ('Migration Project', 50000.00, 'in-progress');
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Schema Design', 1, 40);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Data Migration', 2, 80);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Documentation', 3, 20);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'QA Testing', 1, 60);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Final Deployment', 1, 10);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial phase started');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Schema looking good');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Migration script ready');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 1, 'Docs in progress');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 1, 'Testing pending');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
INSERT INTO users (username, email, department_id) VALUES ('dev_user_01', 'dev01@corp.com', 2);
INSERT INTO users (username, email, department_id) VALUES ('dev_user_02', 'dev02@corp.com', 2);
INSERT INTO users (username, email, department_id) VALUES ('dev_user_03', 'dev03@corp.com', 2);
INSERT INTO users (username, email, department_id) VALUES ('manager_user_01', 'mgr01@corp.com', 1);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 4, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 5, 'Manager');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Working on entity mapping');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 3, 'Preparing ETL');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 4, 'Drafting readme');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 5, 'Deploy target set');
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'UI Polish', 4, 15);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'API Security', 1, 25);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Logging Implementation', 2, 10);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Performance Tuning', 2, 40);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Database Indexing', 1, 20);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Unit Testing', 2, 30);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (6, 2, 'Styling started');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (7, 3, 'Auth middleware updated');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (8, 4, 'Log level set');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (9, 2, 'Checking execution plans');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (10, 3, 'Adding covering indexes');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (11, 4, 'Coverage at 80%');
ALTER TABLE project_assignments ALTER COLUMN access_level SET DEFAULT 1;
ALTER TABLE users ADD COLUMN location_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(200);
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
INSERT INTO projects (name, budget, status) VALUES ('Internal Portal', 25000.00, 'planned');
INSERT INTO projects (name, budget, status) VALUES ('Data Warehouse', 75000.00, 'active');
INSERT INTO projects (name, budget, status) VALUES ('Mobile App', 40000.00, 'active');
INSERT INTO projects (name, budget, status) VALUES ('Network Audit', 15000.00, 'planned');
INSERT INTO projects (name, budget, status) VALUES ('Client CRM', 60000.00, 'active');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 3, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (4, 4, 'Consultant');
INSERT INTO project_members (project_id, user_id, role) VALUES (5, 5, 'Manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (6, 1, 'Lead');
UPDATE tasks SET completion_percentage = 100 WHERE task_id = 1;
UPDATE tasks SET completion_percentage = 85 WHERE task_id = 2;
UPDATE tasks SET completion_percentage = 50 WHERE task_id = 3;
UPDATE tasks SET completion_percentage = 10 WHERE task_id = 4;
UPDATE tasks SET completion_percentage = 0 WHERE task_id = 5;
UPDATE tasks SET completion_percentage = 90 WHERE task_id = 6;
UPDATE tasks SET completion_percentage = 40 WHERE task_id = 7;
UPDATE tasks SET completion_percentage = 20 WHERE task_id = 8;
UPDATE tasks SET completion_percentage = 10 WHERE task_id = 9;
UPDATE tasks SET completion_percentage = 5 WHERE task_id = 10;
UPDATE tasks SET completion_percentage = 60 WHERE task_id = 11;
UPDATE users SET is_active = FALSE WHERE username = 'admin_user';
UPDATE projects SET status = 'completed' WHERE name = 'Migration Project';
UPDATE projects SET status = 'on-hold' WHERE budget < 20000;
UPDATE tasks SET priority = 5 WHERE completion_percentage = 100;
UPDATE task_comments SET importance_score = 1 WHERE is_flagged = FALSE;
UPDATE task_comments SET importance_score = 5 WHERE is_flagged = TRUE;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE task_comments ADD COLUMN revision_number INTEGER;
ALTER TABLE users ADD COLUMN office_number VARCHAR(10);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
UPDATE tasks SET complexity_score = 5 WHERE estimated_hours > 50;
UPDATE tasks SET complexity_score = 3 WHERE estimated_hours BETWEEN 20 AND 50;
UPDATE tasks SET complexity_score = 1 WHERE estimated_hours < 20;
UPDATE project_members SET hours_allocated = 40 WHERE role = 'Lead';
UPDATE project_members SET hours_allocated = 20 WHERE role = 'Developer';
UPDATE project_members SET hours_allocated = 10 WHERE role = 'Consultant';
UPDATE users SET office_number = 'A-101' WHERE department_id = 1;
UPDATE users SET office_number = 'B-202' WHERE department_id = 2;
UPDATE users SET office_number = 'C-303' WHERE department_id = 3;