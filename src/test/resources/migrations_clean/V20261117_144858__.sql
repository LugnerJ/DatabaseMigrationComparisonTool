DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline TIMESTAMP,
    assigned_to INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT NOT NULL,
    commenter_name VARCHAR(100),
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(150),
    department VARCHAR(100),
    hire_date DATE,
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT developer_role TO app_user;

INSERT INTO projects (name, description, start_date, budget) VALUES ('Alpha Project', 'Initial development phase', '2023-01-01', 50000.00);
INSERT INTO projects (name, description, start_date, budget) VALUES ('Beta Project', 'Refinement phase', '2023-06-01', 75000.00);
INSERT INTO projects (name, description, start_date, budget) VALUES ('Gamma Project', 'Final release phase', '2024-01-01', 120000.00);
INSERT INTO projects (name, description, start_date, budget) VALUES ('Delta Project', 'Infrastructure cleanup', '2024-03-01', 10000.00);
INSERT INTO projects (name, description, start_date, budget) VALUES ('Epsilon Project', 'Maintenance', '2024-05-01', 25000.00);

INSERT INTO users_profiles (username, email, full_name, department) VALUES ('alice', 'alice@company.com', 'Alice Smith', 'Engineering');
INSERT INTO users_profiles (username, email, full_name, department) VALUES ('bob', 'bob@company.com', 'Bob Jones', 'Engineering');
INSERT INTO users_profiles (username, email, full_name, department) VALUES ('charlie', 'charlie@company.com', 'Charlie Brown', 'Design');

INSERT INTO tasks (project_id, title, priority, status) VALUES (1, 'Database Schema Design', 1, 'In Progress');
INSERT INTO tasks (project_id, title, priority, status) VALUES (1, 'API Implementation', 2, 'Pending');
INSERT INTO tasks (project_id, title, priority, status) VALUES (2, 'Frontend Wireframes', 1, 'Completed');
INSERT INTO tasks (project_id, title, priority, status) VALUES (2, 'Security Audit', 3, 'Pending');

INSERT INTO task_comments (task_id, comment_text, commenter_name) VALUES (1, 'Starting schema work.', 'Alice');
INSERT INTO task_comments (task_id, comment_text, commenter_name) VALUES (1, 'Need to normalize tables.', 'Alice');
INSERT INTO task_comments (task_id, comment_text, commenter_name) VALUES (2, 'API endpoints defined.', 'Bob');

INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Backend Developer');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (2, 3, 'UI Designer');

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN internal_code VARCHAR(20);

UPDATE projects SET version_number = 2 WHERE id = 1;
UPDATE tasks SET severity_level = 'High' WHERE priority = 1;
UPDATE users_profiles SET internal_code = 'EMP-001' WHERE username = 'alice';

INSERT INTO projects (name, description, start_date, budget) VALUES ('Zeta', 'Exploratory', '2024-10-01', 5000.00);
INSERT INTO projects (name, description, start_date, budget) VALUES ('Eta', 'Research', '2024-11-01', 8000.00);
INSERT INTO tasks (project_id, title, priority, status) VALUES (3, 'Refactor code', 2, 'Pending');
INSERT INTO task_comments (task_id, comment_text, commenter_name) VALUES (3, 'Refactoring scheduled for next week.', 'Bob');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (3, 2, 'Contributor');

INSERT INTO tasks (project_id, title, priority, status) VALUES (4, 'Fix Bugs', 1, 'In Progress');
INSERT INTO task_comments (task_id, comment_text, commenter_name) VALUES (4, 'Identified memory leak.', 'Alice');
INSERT INTO task_comments (task_id, comment_text, commenter_name) VALUES (4, 'Patch applied.', 'Alice');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (4, 1, 'Maintainer');

INSERT INTO users_profiles (username, email, full_name, department) VALUES ('dave', 'dave@company.com', 'Dave Wilson', 'QA');
INSERT INTO projects (name, description, start_date, budget) VALUES ('Theta', 'Testing', '2024-12-01', 15000.00);

ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
UPDATE task_comments SET is_flagged = TRUE WHERE comment_text LIKE '%leak%';

CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INTEGER,
    log_entry TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO project_logs (project_id, log_entry) VALUES (1, 'Project initialization complete.');
INSERT INTO project_logs (project_id, log_entry) VALUES (2, 'Requirement gathering phase.');

ALTER TABLE project_logs ADD COLUMN severity INTEGER DEFAULT 0;
UPDATE project_logs SET severity = 1 WHERE log_entry LIKE '%initialization%';

INSERT INTO tasks (project_id, title, priority, status) VALUES (5, 'Clean workspace', 3, 'Pending');
INSERT INTO task_comments (task_id, comment_text, commenter_name) VALUES (5, 'Routine maintenance.', 'Charlie');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (5, 3, 'Manager');

GRANT USAGE ON SCHEMA public TO app_user;