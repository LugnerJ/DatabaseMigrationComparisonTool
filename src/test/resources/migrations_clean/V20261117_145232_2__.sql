DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS reporting_user;
CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    account_status VARCHAR(50) DEFAULT 'active',
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITHOUT TIME ZONE,
    preferred_language VARCHAR(10) DEFAULT 'en'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    department_code VARCHAR(10),
    is_active BOOLEAN DEFAULT TRUE,
    priority_level INTEGER DEFAULT 1
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(500),
    task_description TEXT,
    due_date TIMESTAMP WITHOUT TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users_system(user_id),
    comment_text TEXT,
    created_on TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users_system(user_id),
    assigned_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE analyst_role;
CREATE ROLE manager_role;
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT analyst_role TO reporting_user;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS address_line_1 VARCHAR(255);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS address_line_2 VARCHAR(255);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS city VARCHAR(100);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS postal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS manager_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS contract_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blocker_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS milestone_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS category_tag VARCHAR(50);
INSERT INTO users_system (username, email) VALUES ('admin_sys', 'admin@company.com');
INSERT INTO projects (project_name, budget, start_date) VALUES ('Core Migration', 50000.00, '2023-01-01');
INSERT INTO projects (project_name, budget, start_date) VALUES ('Database Upgrade', 75000.00, '2023-06-01');
INSERT INTO projects (project_name, budget, start_date) VALUES ('Cloud Integration', 120000.00, '2023-09-15');
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Schema Design', 40);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Data Mapping', 80);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (2, 'Driver Testing', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (2, 'Performance Tuning', 60);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (3, 'Security Audit', 100);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (3, 'API Gateway Setup', 120);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (3, 'Logging Setup', 30);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (3, 'Monitoring Config', 40);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (2, 'Backup Verification', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Integrity Checks', 25);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial phase started.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Refined indices added.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Mapping logic confirmed.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (5, 1, 'Audit findings received.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (6, 1, 'Routing table defined.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (7, 1, 'Log rotation enabled.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (8, 1, 'Metrics collection active.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (9, 1, 'Backup successful.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (10, 1, 'Checks passed.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 1, 'Waiting for driver.');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (2, 1, 'Consultant');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (3, 1, 'Project Manager');
INSERT INTO project_assignments (task_id, user_id) VALUES (1, 1);
INSERT INTO project_assignments (task_id, user_id) VALUES (2, 1);
INSERT INTO project_assignments (task_id, user_id) VALUES (3, 1);
INSERT INTO project_assignments (task_id, user_id) VALUES (4, 1);
INSERT INTO project_assignments (task_id, user_id) VALUES (5, 1);
INSERT INTO project_assignments (task_id, user_id) VALUES (6, 1);
INSERT INTO project_assignments (task_id, user_id) VALUES (7, 1);
INSERT INTO project_assignments (task_id, user_id) VALUES (8, 1);
INSERT INTO project_assignments (task_id, user_id) VALUES (9, 1);
INSERT INTO project_assignments (task_id, user_id) VALUES (10, 1)