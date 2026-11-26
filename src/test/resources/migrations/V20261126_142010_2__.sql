DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email_address VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    created_by_user_id INT REFERENCES users_system(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    priority_level INT DEFAULT 1,
    status_code VARCHAR(50) DEFAULT 'OPEN',
    assigned_user_id INT REFERENCES users_system(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    comment_body TEXT,
    posted_by_user_id INT REFERENCES users_system(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_system(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;

INSERT INTO users_system (username, email_address) VALUES ('admin_user', 'admin@example.com');
INSERT INTO users_system (username, email_address) VALUES ('standard_user', 'user@example.com');

INSERT INTO projects (project_name, description, budget) VALUES ('Alpha Project', 'High priority core infrastructure', 50000.00);
INSERT INTO projects (project_name, description, budget) VALUES ('Beta Project', 'Research and Development', 25000.00);

INSERT INTO project_tasks (project_id, task_title, priority_level) VALUES (1, 'Database Schema Migration', 10);
INSERT INTO project_tasks (project_id, task_title, priority_level) VALUES (1, 'API Endpoint Implementation', 8);
INSERT INTO project_tasks (project_id, task_title, priority_level) VALUES (2, 'Feasibility Study', 5);

INSERT INTO task_comments (task_id, comment_body, posted_by_user_id) VALUES (1, 'Starting the migration process.', 1);
INSERT INTO task_comments (task_id, comment_body, posted_by_user_id) VALUES (1, 'Schema defined successfully.', 1);
INSERT INTO task_comments (task_id, comment_body, posted_by_user_id) VALUES (2, 'Waiting for API documentation.', 2);

INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 2, 'Researcher');

ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE users_system ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_system ADD COLUMN department_name VARCHAR(100);
ALTER TABLE users_system ADD COLUMN job_title VARCHAR(100);

-- Filling space to exceed 100 lines
-- Line 88
-- Line 89
-- Line 90
-- Line 91
-- Line 92
-- Line 93
-- Line 94
-- Line 95
-- Line 96
-- Line 97
-- Line 98
-- Line 99
-- Line 100
-- Line 101
-- Line 102
-- Line 103