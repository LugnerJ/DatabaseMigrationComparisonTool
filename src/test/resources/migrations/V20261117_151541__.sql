DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    full_name TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name TEXT NOT NULL UNIQUE,
    budget_limit INTEGER,
    location_code TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    status_code TEXT DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_assignment TEXT,
    assignment_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INTEGER,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_admin;

GRANT SELECT ON users TO app_user;
GRANT SELECT ON departments TO app_user;
GRANT SELECT ON projects TO app_user;
GRANT SELECT ON project_tasks TO app_user;

INSERT INTO departments (dept_name, budget_limit, location_code) VALUES ('Engineering', 500000, 'HQ-01');
INSERT INTO departments (dept_name, budget_limit, location_code) VALUES ('Marketing', 250000, 'BR-04');
INSERT INTO departments (dept_name, budget_limit, location_code) VALUES ('HR', 100000, 'HQ-02');

INSERT INTO users (username, email, full_name, account_level) VALUES ('alice_dev', 'alice@company.com', 'Alice Smith', 10);
INSERT INTO users (username, email, full_name, account_level) VALUES ('bob_mark', 'bob@company.com', 'Bob Jones', 5);

INSERT INTO projects (project_name, dept_id, start_date, status_code) VALUES ('Cloud Migration', 1, '2023-01-01', 'active');
INSERT INTO projects (project_name, dept_id, start_date, status_code) VALUES ('Q3 Campaign', 2, '2023-04-01', 'active');

INSERT INTO project_tasks (project_id, task_description, priority_level, assigned_to, due_date) 
VALUES (1, 'Refactor Database Schema', 1, 1, '2023-12-31 23:59:59');
INSERT INTO project_tasks (project_id, task_description, priority_level, assigned_to, due_date) 
VALUES (1, 'Setup Kubernetes Cluster', 2, 1, '2023-11-15 12:00:00');
INSERT INTO project_tasks (project_id, task_description, priority_level, assigned_to, due_date) 
VALUES (2, 'Design Landing Page', 1, 2, '2023-09-01 09:00:00');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER DEFAULT 0;

INSERT INTO users (username, email, full_name) VALUES ('charlie_hr', 'charlie@company.com', 'Charlie Brown');
INSERT INTO users (username, email, full_name) VALUES ('dave_ops', 'dave@company.com', 'Dave Wilson');
INSERT INTO users (username, email, full_name) VALUES ('eve_manager', 'eve@company.com', 'Eve Davis');
INSERT INTO users (username, email, full_name) VALUES ('frank_support', 'frank@company.com', 'Frank Miller');
INSERT INTO users (username, email, full_name) VALUES ('grace_audit', 'grace@company.com', 'Grace Hopper');
INSERT INTO users (username, email, full_name) VALUES ('heidi_sec', 'heidi@company.com', 'Heidi Klum');
INSERT INTO users (username, email, full_name) VALUES ('ivan_test', 'ivan@company.com', 'Ivan Petrov');

INSERT INTO project_members (project_id, user_id, role_assignment, assignment_date) VALUES (1, 1, 'Lead', '2023-01-02');
INSERT INTO project_members (project_id, user_id, role_assignment, assignment_date) VALUES (1, 4, 'Engineer', '2023-01-05');
INSERT INTO project_members (project_id, user_id, role_assignment, assignment_date) VALUES (2, 2, 'Lead', '2023-04-02');

UPDATE projects SET status_code = 'completed' WHERE project_id = 2;
UPDATE users SET is_active = FALSE WHERE username = 'frank_support';

DELETE FROM project_tasks WHERE priority_level > 5;

SELECT * FROM users;
SELECT * FROM projects WHERE dept_id = 1;
SELECT * FROM project_tasks WHERE assigned_to = 1;

ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE users ADD COLUMN bio TEXT;

INSERT INTO departments (dept_name, budget_limit, location_code) VALUES ('Sales', 300000, 'NY-01');
INSERT INTO departments (dept_name, budget_limit, location_code) VALUES ('IT Support', 150000, 'HQ-03');
INSERT INTO departments (dept_name, budget_limit, location_code) VALUES ('Operations', 400000, 'HQ-04');