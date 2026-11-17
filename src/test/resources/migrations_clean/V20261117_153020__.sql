DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users(user_id),
    start_date DATE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date DATE,
    assigned_to INTEGER REFERENCES users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN deadline_date DATE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN milestone_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN edit_history TEXT;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
INSERT INTO users (username, email, employee_id) VALUES ('admin_user', 'admin@company.com', 'EMP001');
INSERT INTO projects (project_name, start_date, budget) VALUES ('Migration Alpha', '2023-01-01', 50000.00);
INSERT INTO tasks (title, project_id) VALUES ('Init Schema', 1);
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Manager');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Starting database migration project.');
INSERT INTO users (username, email, employee_id) VALUES ('dev_one', 'dev1@company.com', 'EMP002');
INSERT INTO projects (project_name, start_date, budget) VALUES ('Cloud Shift', '2023-06-01', 120000.00);
INSERT INTO tasks (title, project_id) VALUES ('Setup RDS', 2);
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 2, 'Developer');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Setting up primary instances.');
INSERT INTO users (username, email, employee_id) VALUES ('dev_two', 'dev2@company.com', 'EMP003');
INSERT INTO projects (project_name, start_date, budget) VALUES ('Legacy Cleanup', '2023-03-15', 25000.00);
INSERT INTO tasks (title, project_id) VALUES ('Data Scrub', 3);
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (3, 3, 'Analyst');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 3, 'Initial data export completed.');
INSERT INTO users (username, email, employee_id) VALUES ('qa_tester', 'qa@company.com', 'EMP004');
INSERT INTO projects (project_name, start_date, budget) VALUES ('Integration Test', '2023-09-10', 45000.00);
INSERT INTO tasks (title, project_id) VALUES ('Unit Test Coverage', 4);
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (4, 4, 'QA Engineer');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 4, 'Testing coverage at 80 percent.');
INSERT INTO users (username, email, employee_id) VALUES ('architect_lead', 'lead@company.com', 'EMP005');
INSERT INTO projects (project_name, start_date, budget) VALUES ('Infrastructure Revamp', '2023-11-01', 200000.00);
INSERT INTO tasks (title, project_id) VALUES ('System Arch Review', 5);
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (5, 5, 'Lead Architect');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (5, 5, 'Reviewing core modules for scalability.');