DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    status VARCHAR(20) DEFAULT 'active',
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    lead_id INTEGER REFERENCES user_profiles(user_id),
    priority INTEGER,
    description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    assignee_id INTEGER REFERENCES user_profiles(user_id),
    deadline DATE,
    progress_percent INTEGER DEFAULT 0
);

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Data Science', 'Building B', 300000.00);
INSERT INTO user_profiles (username, email, dept_id) VALUES ('alice_dev', 'alice@company.com', 1);
INSERT INTO user_profiles (username, email, dept_id) VALUES ('bob_analyst', 'bob@company.com', 2);
INSERT INTO projects (project_name, lead_id, priority) VALUES ('Cloud Migration', 1, 1);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);

INSERT INTO project_tasks (project_id, task_title, assignee_id) VALUES (1, 'Setup CI/CD', 1);
INSERT INTO project_tasks (project_id, task_title, assignee_id) VALUES (1, 'Refactor Database', 1);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Contributor');

UPDATE projects SET description = 'Migrating legacy monolith to microservices architecture' WHERE project_id = 1;
UPDATE user_profiles SET is_admin = TRUE WHERE username = 'alice_dev';
UPDATE departments SET budget = budget + 50000.00 WHERE name = 'Engineering';

-- Dummy rows to expand query length and complexity
INSERT INTO project_tasks (project_id, task_title, assignee_id, progress_percent) VALUES (1, 'Integration Test', 1, 10);
INSERT INTO project_tasks (project_id, task_title, assignee_id, progress_percent) VALUES (1, 'Unit Test', 1, 20);
INSERT INTO project_tasks (project_id, task_title, assignee_id, progress_percent) VALUES (1, 'Security Review', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assignee_id, progress_percent) VALUES (1, 'Performance Tuning', 1, 5);

-- Additional constraints/logic prep
ALTER TABLE projects ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);

-- Finalizing setup
CREATE INDEX idx_user_dept ON user_profiles(dept_id);
CREATE INDEX idx_project_lead ON projects(lead_id);
CREATE INDEX idx_task_assignee ON project_tasks(assignee_id);

-- Ensuring data integrity markers
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'HQ', 100000.00);
INSERT INTO user_profiles (username, email, dept_id) VALUES ('charlie_fin', 'charlie@company.com', 3);
INSERT INTO projects (project_name, lead_id, priority) VALUES ('Audit Report', 1, 2);

-- Final permissions update
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO manager_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO analyst_user;