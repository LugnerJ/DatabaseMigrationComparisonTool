DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    internal_code VARCHAR(20) UNIQUE,
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    full_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    dept_id INT REFERENCES departments(id),
    status VARCHAR(15),
    login_count INT DEFAULT 0
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES user_profiles(user_id),
    role_level INT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name TEXT,
    priority INT,
    due_date TIMESTAMP,
    assigned_to INT REFERENCES user_profiles(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    author_id INT REFERENCES user_profiles(user_id),
    body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    assignee_id INT REFERENCES user_profiles(user_id),
    hours_allocated REAL,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments, user_profiles, projects, project_members, project_tasks, task_comments, project_assignments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks, task_comments, project_assignments TO manager_user;

INSERT INTO departments (name, internal_code, budget_limit) VALUES ('Engineering', 'ENG-01', 500000.00);
INSERT INTO departments (name, internal_code, budget_limit) VALUES ('Design', 'DES-02', 250000.00);
INSERT INTO departments (name, internal_code, budget_limit) VALUES ('Marketing', 'MKT-03', 300000.00);

INSERT INTO user_profiles (full_name, email, dept_id, status) VALUES ('Alice Smith', 'alice@company.com', 1, 'active');
INSERT INTO user_profiles (full_name, email, dept_id, status) VALUES ('Bob Jones', 'bob@company.com', 2, 'active');
INSERT INTO user_profiles (full_name, email, dept_id, status) VALUES ('Charlie Day', 'charlie@company.com', 3, 'inactive');

INSERT INTO projects (title, description, start_date, end_date, status) VALUES ('Migration Project', 'Database migration to PG16', '2023-01-01', '2024-01-01', 'completed');
INSERT INTO projects (title, description, start_date, end_date, status) VALUES ('Cloud Deployment', 'Moving services to cloud', '2024-02-01', '2024-08-01', 'active');
INSERT INTO projects (title, description, start_date, end_date, status) VALUES ('UI Overhaul', 'Updating frontend components', '2024-05-01', '2024-12-01', 'planning');

INSERT INTO project_tasks (project_id, task_name, priority, due_date, assigned_to) VALUES (1, 'Schema Design', 1, '2023-02-01', 1);
INSERT INTO project_tasks (project_id, task_name, priority, due_date, assigned_to) VALUES (1, 'Data Cleaning', 2, '2023-03-01', 1);
INSERT INTO project_tasks (project_id, task_name, priority, due_date, assigned_to) VALUES (2, 'Security Audit', 1, '2024-03-01', 2);
INSERT INTO project_tasks (project_id, task_name, priority, due_date, assigned_to) VALUES (2, 'Load Testing', 3, '2024-04-01', 2);

INSERT INTO task_comments (task_id, author_id, body) VALUES (1, 1, 'Schema looks solid.');
INSERT INTO task_comments (task_id, author_id, body) VALUES (1, 1, 'Review completed.');
INSERT INTO task_comments (task_id, author_id, body) VALUES (2, 2, 'Data is messy, need more time.');
INSERT INTO task_comments (task_id, author_id, body) VALUES (3, 2, 'Security audit passed.');

ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE user_profiles ADD COLUMN hire_date DATE;
ALTER TABLE projects ADD COLUMN priority_rank INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN estimated_hours REAL;
ALTER TABLE task_comments ADD COLUMN importance_level INT DEFAULT 1;

UPDATE departments SET active_status = TRUE WHERE name = 'Engineering';
UPDATE user_profiles SET hire_date = '2020-01-01' WHERE user_id = 1;
UPDATE projects SET priority_rank = 1 WHERE status = 'active';
UPDATE project_tasks SET estimated_hours = 40.5 WHERE task_id = 1;
UPDATE task_comments SET importance_level = 5 WHERE body LIKE '%solid%';

ALTER TABLE departments ADD COLUMN region TEXT;
ALTER TABLE user_profiles ADD COLUMN office_location TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN status TEXT;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INT;

UPDATE departments SET region = 'North America' WHERE name = 'Engineering';
UPDATE user_profiles SET office_location = 'New York' WHERE user_id = 1;
UPDATE projects SET budget_estimate = 100000.00 WHERE project_id = 1;
UPDATE project_tasks SET status = 'in-progress' WHERE task_id = 1;
UPDATE project_assignments SET completion_percentage = 100 WHERE assignment_id = 1;

ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN manager_id INT;
ALTER TABLE projects ADD COLUMN project_lead TEXT;
ALTER TABLE project_tasks ADD COLUMN category TEXT;
ALTER TABLE project_assignments ADD COLUMN difficulty_rating INT;

UPDATE departments SET tax_id = 'TAX-001' WHERE name = 'Engineering';
UPDATE user_profiles SET manager_id = 1 WHERE user_id = 2;
UPDATE projects SET project_lead = 'Sarah Miller' WHERE project_id = 1;
UPDATE project_tasks SET category = 'Backend' WHERE task_id = 1;
UPDATE project_assignments SET difficulty_rating = 3 WHERE assignment_id = 1;