DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'member'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    pa_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assignment_role VARCHAR(50)
);

CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO dev_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

INSERT INTO users (username, email, role) VALUES ('admin', 'admin@example.com', 'admin');
INSERT INTO users (username, email, role) VALUES ('dev1', 'dev1@example.com', 'developer');
INSERT INTO users (username, email, role) VALUES ('analyst1', 'analyst1@example.com', 'analyst');

INSERT INTO projects (project_name, budget, status) VALUES ('Alpha Project', 50000.00, 'in-progress');
INSERT INTO projects (project_name, budget, status) VALUES ('Beta Project', 75000.00, 'planned');

INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Database Schema', 'Design core tables', 1);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'API Integration', 'Connect REST services', 2);
INSERT INTO tasks (project_id, title, description, priority) VALUES (2, 'Frontend Mockup', 'Draft UI prototypes', 1);

INSERT INTO task_assignments (task_id, user_id) VALUES (1, 2);
INSERT INTO task_assignments (task_id, user_id) VALUES (2, 2);
INSERT INTO task_assignments (task_id, user_id) VALUES (3, 3);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Initial schema drafted successfully.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Still waiting on API documentation.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'Design phase requires feedback from stakeholders.');

INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (2, 3, 'Data Analyst');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(100)[];
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN urgency_score INTEGER;
ALTER TABLE task_comments ADD COLUMN is_resolved BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE task_assignments ADD COLUMN note TEXT;
ALTER TABLE projects ADD COLUMN location VARCHAR(100);
ALTER TABLE users ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE projects ADD COLUMN currency_type VARCHAR(10);
ALTER TABLE tasks ADD COLUMN audit_trail TEXT;

INSERT INTO users (username, email, role, department) VALUES ('qa_tester', 'qa@example.com', 'qa', 'Quality Assurance');
INSERT INTO tasks (project_id, title, description, priority, estimated_hours) VALUES (1, 'Regression Test', 'Run full suite', 3, 20);
INSERT INTO projects (project_name, budget, client_name) VALUES ('Gamma Project', 120000.00, 'Global Corp');

UPDATE tasks SET actual_hours = 5 WHERE task_id = 1;
UPDATE projects SET urgency_score = 5 WHERE project_id = 1;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin';
UPDATE task_comments SET is_resolved = TRUE WHERE comment_id = 1;

ALTER TABLE users ADD COLUMN preference_theme VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependency_list TEXT;
ALTER TABLE task_assignments ADD COLUMN status_update VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE users ADD COLUMN subscription_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE task_assignments ADD COLUMN completion_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_comments ADD COLUMN edit_history TEXT;