DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_new;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_user_new WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    account_created DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    manager_id INTEGER REFERENCES user_profiles(user_id),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_name VARCHAR(50),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    task_description TEXT,
    hours_estimated INTEGER,
    status VARCHAR(20) DEFAULT 'pending',
    deadline DATE
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON user_profiles TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT developer_role TO app_user_new;

INSERT INTO departments (dept_id, dept_name, budget_limit) VALUES (1, 'Engineering', 500000.00);
INSERT INTO departments (dept_id, dept_name, budget_limit) VALUES (2, 'Design', 250000.00);
INSERT INTO departments (dept_id, dept_name, budget_limit) VALUES (3, 'Marketing', 150000.00);
INSERT INTO departments (dept_id, dept_name, budget_limit) VALUES (4, 'Sales', 300000.00);
INSERT INTO departments (dept_id, dept_name, budget_limit) VALUES (5, 'Research', 600000.00);
INSERT INTO user_profiles (username, email, dept_id) VALUES ('alice', 'alice@company.com', 1);
INSERT INTO user_profiles (username, email, dept_id) VALUES ('bob', 'bob@company.com', 1);
INSERT INTO user_profiles (username, email, dept_id) VALUES ('charlie', 'charlie@company.com', 2);
INSERT INTO user_profiles (username, email, dept_id) VALUES ('dave', 'dave@company.com', 3);
INSERT INTO projects (title, manager_id, start_date, priority_level) VALUES ('Database Migration', 1, '2023-01-01', 1);
INSERT INTO projects (title, manager_id, start_date, priority_level) VALUES ('UI Overhaul', 3, '2023-02-15', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_description, hours_estimated) VALUES (1, 2, 'Cleanup tables', 10);
INSERT INTO project_tasks (project_id, assigned_to, task_description, hours_estimated) VALUES (2, 3, 'Create icons', 20);
INSERT INTO project_tasks (project_id, assigned_to, task_description, hours_estimated) VALUES (1, 1, 'Review index', 5);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN progress_pct INTEGER;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;

UPDATE departments SET internal_code = 'ENG-01', active_flag = TRUE WHERE dept_id = 1;
UPDATE departments SET internal_code = 'DSN-01', active_flag = TRUE WHERE dept_id = 2;
UPDATE departments SET internal_code = 'MKT-01', active_flag = TRUE WHERE dept_id = 3;
UPDATE user_profiles SET last_login_date = CURRENT_TIMESTAMP WHERE username = 'alice';
UPDATE projects SET progress_pct = 50, project_type = 'Technical' WHERE project_id = 1;
UPDATE project_tasks SET priority_label = 'High' WHERE task_id = 1;

INSERT INTO user_profiles (username, email, dept_id) VALUES ('eve', 'eve@company.com', 4);
INSERT INTO user_profiles (username, email, dept_id) VALUES ('frank', 'frank@company.com', 5);
INSERT INTO user_profiles (username, email, dept_id) VALUES ('grace', 'grace@company.com', 1);
INSERT INTO user_profiles (username, email, dept_id) VALUES ('heidi', 'heidi@company.com', 2);
INSERT INTO projects (title, manager_id, start_date, priority_level) VALUES ('Q3 Marketing', 4, '2023-07-01', 3);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Contributor');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 3, 'Lead');
INSERT INTO project_tasks (project_id, assigned_to, task_description, hours_estimated) VALUES (3, 4, 'Draft content', 40);
INSERT INTO project_tasks (project_id, assigned_to, task_description, hours_estimated) VALUES (3, 5, 'Review ads', 25);
UPDATE projects SET progress_pct = 10, project_type = 'Marketing' WHERE project_id = 3;
UPDATE project_tasks SET status = 'completed' WHERE task_id = 3;
ALTER TABLE projects RENAME COLUMN priority_level TO urgency_score;
ALTER TABLE project_tasks RENAME COLUMN status TO completion_status;
ALTER TABLE departments RENAME COLUMN dept_name TO department_name;
ALTER TABLE user_profiles RENAME COLUMN email TO contact_email;
ALTER TABLE project_members RENAME COLUMN role_name TO job_role;
ALTER TABLE project_tasks RENAME COLUMN hours_estimated TO effort_hours;