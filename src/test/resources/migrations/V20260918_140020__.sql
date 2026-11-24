DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_viewer;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    department_code VARCHAR(10),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    description TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    tags VARCHAR(255)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO project_viewer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO project_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO project_viewer;

INSERT INTO users (username, email, department_code) VALUES ('admin_user', 'admin@corp.com', 'MGMT');
INSERT INTO users (username, email, department_code) VALUES ('dev_user', 'dev@corp.com', 'ENG');

INSERT INTO projects (project_name, budget, start_date, status, priority) VALUES ('Alpha Project', 50000.00, '2023-01-01', 'ACTIVE', 1);
INSERT INTO projects (project_name, budget, start_date, status, priority) VALUES ('Beta Project', 75000.00, '2023-06-01', 'PLANNING', 2);

INSERT INTO tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1, 'Setup Repo', 2, '2023-02-01', 10);
INSERT INTO tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1, 'Database Design', 2, '2023-02-15', 20);

INSERT INTO project_assignments (user_id, project_id, role_name) VALUES (2, 1, 'Lead Developer');

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Repository setup complete.');

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_task_comments_task_id ON task_comments(task_id);

INSERT INTO users (username, email, department_code, bio) VALUES ('hr_manager', 'hr@corp.com', 'HR', 'Head of Human Resources');
INSERT INTO users (username, email, department_code, bio) VALUES ('it_support', 'it@corp.com', 'IT', 'Technical Support');

INSERT INTO projects (project_name, budget, start_date, status, priority, client_name) VALUES ('Gamma System', 120000.00, '2024-01-01', 'ACTIVE', 1, 'TechCorp');
INSERT INTO projects (project_name, budget, start_date, status, priority, client_name) VALUES ('Delta Portal', 95000.00, '2024-02-01', 'PLANNING', 3, 'DataFlow');

INSERT INTO tasks (project_id, task_name, assigned_to, due_date, estimated_hours, severity_level) VALUES (3, 'API Integration', 2, '2024-03-01', 40, 'HIGH');
INSERT INTO tasks (project_id, task_name, assigned_to, due_date, estimated_hours, severity_level) VALUES (3, 'UI Mockups', 2, '2024-03-15', 25, 'MEDIUM');

INSERT INTO project_assignments (user_id, project_id, role_name) VALUES (1, 3, 'Project Owner');
INSERT INTO project_assignments (user_id, project_id, role_name) VALUES (2, 3, 'Backend Dev');

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 2, 'Starting integration phase.');

UPDATE users SET bio = 'Senior Systems Architect' WHERE username = 'dev_user';
UPDATE projects SET status = 'COMPLETED' WHERE project_name = 'Alpha Project';

INSERT INTO users (username, email, department_code) VALUES ('marketing_lead', 'marketing@corp.com', 'MKT');
INSERT INTO users (username, email, department_code) VALUES ('finance_officer', 'finance@corp.com', 'FIN');
INSERT INTO users (username, email, department_code) VALUES ('sales_rep', 'sales@corp.com', 'SALES');
INSERT INTO users (username, email, department_code) VALUES ('qa_tester', 'qa@corp.com', 'ENG');

INSERT INTO tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (4, 'Initial Design', 2, '2024-04-01', 15);
INSERT INTO tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (4, 'Documentation', 2, '2024-04-20', 5);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 1, 'Review required.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 2, 'Docs draft uploaded.');

UPDATE projects SET budget = 130000.00 WHERE project_name = 'Gamma System';
UPDATE tasks SET actual_hours = 12 WHERE task_id = 1;
UPDATE tasks SET actual_hours = 22 WHERE task_id = 2;

CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_projects_priority ON projects(priority);
CREATE INDEX idx_tasks_assigned_to ON tasks(assigned_to);

ALTER TABLE users ADD COLUMN internal_id INTEGER;
ALTER TABLE tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;

INSERT INTO users (username, email, department_code) VALUES ('sysadmin', 'sysadmin@corp.com', 'IT');
INSERT INTO users (username, email, department_code) VALUES ('intern_dev', 'intern@corp.com', 'ENG');

INSERT INTO project_assignments (user_id, project_id, role_name) VALUES (3, 4, 'HR Manager');
INSERT INTO project_assignments (user_id, project_id, role_name) VALUES (4, 4, 'IT Support');

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 1, 'Approved.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 1, 'Waiting for client feedback.');

UPDATE projects SET internal_notes = 'High visibility project' WHERE project_name = 'Gamma System';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE tasks SET is_archived = TRUE WHERE task_id = 1;

DROP INDEX IF EXISTS idx_users_username;
CREATE INDEX idx_users_username_lower ON users(LOWER(username));

ALTER TABLE users ADD COLUMN performance_rating INTEGER;
ALTER TABLE tasks ADD COLUMN last_modified TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;

INSERT INTO users (username, email, department_code) VALUES ('external_consultant', 'ext@consulting.com', 'EXT');
INSERT INTO tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (3, 'Security Audit', 2, '2024-05-01', 30);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (6, 2, 'Audit initiated.');
UPDATE tasks SET last_modified = CURRENT_TIMESTAMP WHERE task_id = 6;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO project_viewer;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;