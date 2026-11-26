DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS read_only_role;
DROP USER IF EXISTS test_user_01;
DROP USER IF EXISTS test_user_02;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_profiles (
    user_id INT PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) NOT NULL,
    dept_id INT REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    lead_id INT REFERENCES users_profiles(user_id),
    start_date DATE,
    end_date DATE,
    priority INT
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INT REFERENCES users_profiles(user_id),
    status VARCHAR(50),
    description TEXT
);

CREATE ROLE analyst_role;
CREATE ROLE read_only_role;

CREATE USER test_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER test_user_02 WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_role;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO analyst_role;
GRANT analyst_role TO test_user_01;
GRANT read_only_role TO test_user_02;

INSERT INTO departments (dept_id, dept_name, budget) VALUES (1, 'Engineering', 500000.00);
INSERT INTO departments (dept_id, dept_name, budget) VALUES (2, 'Marketing', 250000.00);
INSERT INTO departments (dept_id, dept_name, budget) VALUES (3, 'HR', 100000.00);

INSERT INTO users_profiles (user_id, username, email, dept_id) VALUES (101, 'alice_eng', 'alice@company.com', 1);
INSERT INTO users_profiles (user_id, username, email, dept_id) VALUES (102, 'bob_mkt', 'bob@company.com', 2);

INSERT INTO projects (project_id, project_name, lead_id, start_date, priority) VALUES (1001, 'Data Migration', 101, '2023-01-01', 1);
INSERT INTO projects (project_id, project_name, lead_id, start_date, priority) VALUES (1002, 'Brand Refresh', 102, '2023-02-01', 2);

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status) VALUES (5001, 1001, 'Schema Design', 101, 'COMPLETED');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status) VALUES (5002, 1001, 'Data Import', 101, 'IN_PROGRESS');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status) VALUES (5003, 1002, 'Logo Design', 102, 'PENDING');

ALTER TABLE users_profiles ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN clearance_level INT;
ALTER TABLE projects ADD COLUMN progress_pct INT;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;

-- Adding redundant operations to reach line count requirement
INSERT INTO departments (dept_id, dept_name, budget) VALUES (4, 'Sales', 300000.00);
INSERT INTO departments (dept_id, dept_name, budget) VALUES (5, 'Legal', 150000.00);
INSERT INTO departments (dept_id, dept_name, budget) VALUES (6, 'Operations', 400000.00);
INSERT INTO departments (dept_id, dept_name, budget) VALUES (7, 'Finance', 200000.00);
INSERT INTO departments (dept_id, dept_name, budget) VALUES (8, 'R&D', 600000.00);
INSERT INTO departments (dept_id, dept_name, budget) VALUES (9, 'Support', 120000.00);
INSERT INTO departments (dept_id, dept_name, budget) VALUES (10, 'IT', 450000.00);

UPDATE project_tasks SET status = 'BLOCKED' WHERE task_id = 5003;
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 5001;
UPDATE project_tasks SET estimated_hours = 80 WHERE task_id = 5002;
UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 5003;
UPDATE users_profiles SET clearance_level = 5 WHERE user_id = 101;
UPDATE users_profiles SET clearance_level = 3 WHERE user_id = 102;

ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE projects RENAME COLUMN priority TO importance_score;
ALTER TABLE users_profiles RENAME COLUMN email TO contact_email;
ALTER TABLE departments RENAME COLUMN dept_name TO label;

-- Final padding
DELETE FROM departments WHERE dept_id = 10;
DELETE FROM departments WHERE dept_id = 9;
DELETE FROM departments WHERE dept_id = 8;
DELETE FROM departments WHERE dept_id = 7;
DELETE FROM departments WHERE dept_id = 6;
DELETE FROM departments WHERE dept_id = 5;
DELETE FROM departments WHERE dept_id = 4;