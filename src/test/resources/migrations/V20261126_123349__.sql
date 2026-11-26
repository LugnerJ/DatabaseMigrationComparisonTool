DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_1;
DROP ROLE IF EXISTS app_user_2;

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER app_user_1 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_2 WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO app_user_1;
GRANT developer_role TO app_user_2;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hired_date DATE,
    salary NUMERIC(12, 2),
    bio TEXT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    department_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    priority SMALLINT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON users_profiles TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;

INSERT INTO departments VALUES (1, 'Engineering', 'ENG', CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Design', 'DSN', CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (3, 'Marketing', 'MKT', CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (4, 'Human Resources', 'HR', CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (5, 'Sales', 'SLS', CURRENT_TIMESTAMP, TRUE);

INSERT INTO users_profiles VALUES (101, 'john_doe', 'john@company.com', 1, '2020-01-15', 85000, 'Senior Engineer');
INSERT INTO users_profiles VALUES (102, 'jane_smith', 'jane@company.com', 1, '2021-03-22', 82000, 'Backend Developer');
INSERT INTO users_profiles VALUES (103, 'bob_wilson', 'bob@company.com', 2, '2019-06-10', 75000, 'Lead Designer');

INSERT INTO projects VALUES (1, 'Alpha', 150000, '2023-01-01', '2023-12-31', 'In Progress', 1);
INSERT INTO projects VALUES (2, 'Beta', 200000, '2023-02-01', '2024-01-01', 'Planned', 2);

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 101, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 102, 'Contributor');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 103, 'Lead');

INSERT INTO project_tasks (project_id, assigned_to, task_title, priority, estimated_hours) VALUES (1, 101, 'Refactor Auth', 1, 40);
INSERT INTO project_tasks (project_id, assigned_to, task_title, priority, estimated_hours) VALUES (1, 102, 'Implement API', 2, 80);
INSERT INTO project_tasks (project_id, assigned_to, task_title, priority, estimated_hours) VALUES (2, 103, 'UI Mockups', 1, 20);

ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE users_profiles ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(18, 2) DEFAULT 0.00;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;

UPDATE users_profiles SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET budget = budget + 10000 WHERE status = 'In Progress';
UPDATE project_tasks SET estimated_hours = estimated_hours + 5 WHERE priority < 2;
UPDATE departments SET budget_limit = 500000 WHERE dept_code = 'ENG';
UPDATE users_profiles SET bio = 'Updated Profile Information' WHERE user_id = 101;

INSERT INTO project_tasks (project_id, assigned_to, task_title, priority, estimated_hours) SELECT 1, 101, 'Task Copy ' || task_id, priority, estimated_hours FROM project_tasks WHERE project_id = 1;
INSERT INTO project_tasks (project_id, assigned_to, task_title, priority, estimated_hours) SELECT 2, 103, 'Design Task ' || task_id, priority, estimated_hours FROM project_tasks WHERE project_id = 2;

CREATE TABLE audit_log (log_id SERIAL PRIMARY KEY, action_desc TEXT, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
INSERT INTO audit_log (action_desc) VALUES ('Completed initial schema creation and data population.');
INSERT INTO audit_log (action_desc) VALUES ('Applied additional columns to primary tables.');
INSERT INTO audit_log (action_desc) VALUES ('Batch updated salaries and budgets.');
INSERT INTO audit_log (action_desc) VALUES ('Populated additional task records.');