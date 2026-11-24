DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department VARCHAR(50),
    job_title VARCHAR(50),
    phone_number VARCHAR(20),
    address VARCHAR(200),
    experience_years INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20),
    priority_level INTEGER,
    client_name VARCHAR(100),
    contract_type VARCHAR(50),
    is_internal BOOLEAN,
    description TEXT
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(150) NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score INTEGER,
    tags VARCHAR(255)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    assigned_date DATE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT ON task_comments TO project_manager;
GRANT SELECT ON project_assignments TO project_manager;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
INSERT INTO users (username, email, department, job_title) VALUES ('alice_pm', 'alice@company.com', 'Management', 'Project Manager');
INSERT INTO users (username, email, department, job_title) VALUES ('bob_dev', 'bob@company.com', 'Engineering', 'Software Engineer');
INSERT INTO projects (project_name, budget, status, priority_level) VALUES ('Alpha Phase', 50000.00, 'Planning', 1);
INSERT INTO projects (project_name, budget, status, priority_level) VALUES ('Beta Phase', 75000.00, 'In Progress', 2);
INSERT INTO tasks (project_id, task_name, assigned_to, estimated_hours, complexity_score) VALUES (1, 'Database Schema Design', 2, 20, 8);
INSERT INTO tasks (project_id, task_name, assigned_to, estimated_hours, complexity_score) VALUES (1, 'API Documentation', 2, 10, 5);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Ensure normalization is applied.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Schema design completed.');
INSERT INTO project_assignments (project_id, user_id, role_name, assigned_date) VALUES (1, 2, 'Lead Developer', CURRENT_DATE);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_factor INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN version_number INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
INSERT INTO users (username, email, department, job_title) VALUES ('charlie_tester', 'charlie@company.com', 'QA', 'Tester');
INSERT INTO tasks (project_id, task_name, assigned_to, estimated_hours, complexity_score) VALUES (2, 'Integration Testing', 3, 40, 7);
ALTER TABLE users ALTER COLUMN experience_years SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Proposed';
ALTER TABLE tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE tasks ALTER COLUMN version_number SET DEFAULT 1;
ALTER TABLE task_comments ALTER COLUMN is_flagged SET DEFAULT FALSE;
UPDATE projects SET status = 'Active' WHERE project_name = 'Alpha Phase';
UPDATE tasks SET is_completed = TRUE WHERE task_id = 1;
UPDATE users SET experience_years = 5 WHERE username = 'bob_dev';
DELETE FROM task_comments WHERE comment_text = 'Invalid entry';
INSERT INTO users (username, email) VALUES ('temp_user', 'temp@example.com');
DELETE FROM users WHERE username = 'temp_user';
INSERT INTO projects (project_name, budget) VALUES ('Legacy Migration', 10000.00);
UPDATE projects SET budget = 12000.00 WHERE project_name = 'Legacy Migration';
DELETE FROM projects WHERE project_name = 'Legacy Migration';
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 3, 'Found a bug in login module.');
UPDATE task_comments SET is_flagged = TRUE WHERE comment_text LIKE '%bug%';
ALTER TABLE users ADD COLUMN nickname VARCHAR(30);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN environment VARCHAR(20);
UPDATE tasks SET environment = 'Staging' WHERE task_id = 2;
UPDATE tasks SET environment = 'Production' WHERE task_id = 1;
INSERT INTO project_assignments (project_id, user_id, role_name, assigned_date) VALUES (2, 1, 'Manager', CURRENT_DATE);
UPDATE project_assignments SET allocation_percentage = 100 WHERE role_name = 'Lead Developer';
UPDATE project_assignments SET allocation_percentage = 50 WHERE role_name = 'Manager';
COMMIT;