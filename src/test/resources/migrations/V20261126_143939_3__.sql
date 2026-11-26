DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    role_type VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    manager_id INTEGER REFERENCES users_profiles(user_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    hours_allocated INTEGER,
    role_description TEXT
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON users_profiles TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

GRANT developer_role TO app_user;

INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (2, 'Design', 'Building B', 200000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (3, 'Management', 'Building C', 800000.00);

INSERT INTO users_profiles (user_id, username, email, dept_id, role_type) VALUES (101, 'alice_eng', 'alice@company.com', 1, 'Developer');
INSERT INTO users_profiles (user_id, username, email, dept_id, role_type) VALUES (102, 'bob_design', 'bob@company.com', 2, 'Designer');
INSERT INTO users_profiles (user_id, username, email, dept_id, role_type) VALUES (103, 'charlie_mgr', 'charlie@company.com', 3, 'Manager');

INSERT INTO projects (project_id, project_name, manager_id, start_date, status) VALUES (501, 'Alpha Migration', 103, '2023-01-01', 'Active');
INSERT INTO projects (project_id, project_name, manager_id, start_date, status) VALUES (502, 'Beta Refactor', 103, '2023-02-01', 'Planning');

INSERT INTO tasks (task_id, project_id, task_name, description, priority, assigned_to) VALUES (1001, 501, 'Setup DB', 'Initialize base schema', 1, 101);
INSERT INTO tasks (task_id, project_id, task_name, description, priority, assigned_to) VALUES (1002, 501, 'User Auth', 'Implement login logic', 2, 101);
INSERT INTO tasks (task_id, project_id, task_name, description, priority, assigned_to) VALUES (1003, 502, 'CSS cleanup', 'Optimize styles', 3, 102);

INSERT INTO task_comments (comment_id, task_id, user_id, comment_text) VALUES (9001, 1001, 101, 'Migration script completed.');
INSERT INTO task_comments (comment_id, task_id, user_id, comment_text) VALUES (9002, 1001, 103, 'Great work.');

INSERT INTO project_assignments (assignment_id, project_id, user_id, hours_allocated) VALUES (8001, 501, 101, 40);
INSERT INTO project_assignments (assignment_id, project_id, user_id, hours_allocated) VALUES (8002, 502, 102, 20);

ALTER TABLE tasks ADD COLUMN IF NOT EXISTS severity VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS hire_date DATE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_level INTEGER;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS floor_number INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS estimated_hours INTEGER;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS objective TEXT;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS is_active BOOLEAN DEFAULT TRUE;

UPDATE users_profiles SET hire_date = '2022-01-01' WHERE user_id = 101;
UPDATE users_profiles SET hire_date = '2022-06-01' WHERE user_id = 102;
UPDATE users_profiles SET hire_date = '2021-03-15' WHERE user_id = 103;

UPDATE projects SET priority_level = 1 WHERE project_id = 501;
UPDATE projects SET priority_level = 2 WHERE project_id = 502;

UPDATE departments SET floor_number = 1 WHERE dept_id = 1;
UPDATE departments SET floor_number = 2 WHERE dept_id = 2;
UPDATE departments SET floor_number = 3 WHERE dept_id = 3;

UPDATE tasks SET severity = 'Critical' WHERE task_id = 1001;
UPDATE tasks SET severity = 'Medium' WHERE task_id = 1002;
UPDATE tasks SET severity = 'Low' WHERE task_id = 1003;

UPDATE project_assignments SET is_lead = TRUE WHERE assignment_id = 8001;
UPDATE project_assignments SET is_lead = FALSE WHERE assignment_id = 8002;

UPDATE tasks SET estimated_hours = 10 WHERE task_id = 1001;
UPDATE tasks SET estimated_hours = 20 WHERE task_id = 1002;
UPDATE tasks SET estimated_hours = 5 WHERE task_id = 1003;

UPDATE projects SET objective = 'Complete DB migration by Q1' WHERE project_id = 501;
UPDATE projects SET objective = 'Reduce codebase complexity' WHERE project_id = 502;

UPDATE task_comments SET edited = FALSE WHERE comment_id = 9001;
UPDATE task_comments SET edited = FALSE WHERE comment_id = 9002;