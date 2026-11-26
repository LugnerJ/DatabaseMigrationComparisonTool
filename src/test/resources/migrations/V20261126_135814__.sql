DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS task_editor;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department VARCHAR(100),
    job_title VARCHAR(150),
    phone_number VARCHAR(20),
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    client_name VARCHAR(255),
    status VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    priority_level INTEGER DEFAULT 1,
    lead_developer_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    task_description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    status VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_logged INTEGER DEFAULT 0
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER task_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO project_manager;
GRANT SELECT, UPDATE ON TABLE tasks TO task_editor;
GRANT SELECT, INSERT ON TABLE task_comments TO task_editor;
GRANT SELECT ON TABLE projects TO task_editor;
INSERT INTO users (username, email, full_name, department) VALUES ('admin', 'admin@corp.com', 'System Admin', 'IT');
INSERT INTO projects (project_name, description, status, priority_level) VALUES ('Alpha', 'Core infrastructure migration', 'In-Progress', 1);
INSERT INTO tasks (project_id, title, task_description, status) VALUES (1, 'Setup DB', 'Initialize Postgres tables', 'Open');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 1, 'Initial migration script prepared');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Owner');
INSERT INTO project_assignments (task_id, user_id, hours_logged) VALUES (1, 1, 5);
INSERT INTO users (username, email, full_name, department) VALUES ('dev1', 'dev1@corp.com', 'Junior Dev', 'Engineering');
INSERT INTO users (username, email, full_name, department) VALUES ('dev2', 'dev2@corp.com', 'Senior Dev', 'Engineering');
INSERT INTO users (username, email, full_name, department) VALUES ('manager1', 'manager1@corp.com', 'Team Lead', 'Management');
INSERT INTO users (username, email, full_name, department) VALUES ('analyst1', 'analyst1@corp.com', 'Data Analyst', 'Operations');
INSERT INTO projects (project_name, description, status) VALUES ('Beta', 'Market research analysis', 'Planning');
INSERT INTO projects (project_name, description, status) VALUES ('Gamma', 'Client portal upgrade', 'Testing');
INSERT INTO tasks (project_id, title, task_description, status) VALUES (2, 'Gather metrics', 'Collect market data', 'Backlog');
INSERT INTO tasks (project_id, title, task_description, status) VALUES (3, 'UI Fixes', 'Resolve CSS bugs', 'In-Progress');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Researcher');
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 3, 'Designer');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (2, 4, 'Metric collection started');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (3, 3, 'CSS fixes in progress');
INSERT INTO project_assignments (task_id, user_id, hours_logged) VALUES (2, 2, 2);
INSERT INTO project_assignments (task_id, user_id, hours_logged) VALUES (3, 3, 10);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(50);