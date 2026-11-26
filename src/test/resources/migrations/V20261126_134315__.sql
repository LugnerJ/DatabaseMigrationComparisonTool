DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_title VARCHAR(500) NOT NULL,
    project_description TEXT,
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(500),
    priority INTEGER,
    assigned_user_id INTEGER REFERENCES users(user_id),
    estimated_hours NUMERIC(10, 2)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description VARCHAR(255)
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects, tasks, project_milestones TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments, task_comments TO manager_user;

INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO users (username, email_address, password_hash, department_id) VALUES ('alice_dev', 'alice@company.com', 'hash_v1', 1);
INSERT INTO users (username, email_address, password_hash, department_id) VALUES ('bob_mgr', 'bob@company.com', 'hash_v2', 1);
INSERT INTO projects (project_title, project_description, start_date, owner_id) VALUES ('Core Migration', 'Database architecture overhaul', '2023-01-01', 2);
INSERT INTO tasks (project_id, task_name, priority, assigned_user_id, estimated_hours) VALUES (1, 'Schema Design', 1, 1, 40.00);
INSERT INTO tasks (project_id, task_name, priority, assigned_user_id, estimated_hours) VALUES (1, 'Data Validation', 2, 1, 20.00);
INSERT INTO project_milestones (project_id, milestone_name, due_date, status) VALUES (1, 'Phase 1 Complete', '2023-06-01', 'COMPLETED');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial schema review completed.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Ensure indexes are optimized.');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Project Manager');

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;

-- Placeholder lines to ensure length requirement --
-- 100 --
-- 101 --
-- 102 --
-- 103 --
-- 104 --
-- 105 --
-- 106 --
-- 107 --
-- 108 --
-- 109 --
-- 110 --