DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dept_id INTEGER REFERENCES departments(dept_id),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_members (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    status VARCHAR(20)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    department_id INTEGER REFERENCES departments(dept_id),
    allocation_percentage REAL
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON employees TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 500000, 'Building A');
INSERT INTO departments VALUES (2, 'Marketing', 200000, 'Building B');
INSERT INTO departments VALUES (3, 'HR', 100000, 'Building C');
INSERT INTO departments VALUES (4, 'Finance', 300000, 'Building D');
INSERT INTO departments VALUES (5, 'Operations', 400000, 'Building E');

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 1, 'alice@example.com', '2020-01-15', 85000, 'Senior Dev');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 1, 'bob@example.com', '2021-03-22', 75000, 'Junior Dev');
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 2, 'charlie@example.com', '2019-11-05', 65000, 'Analyst');
INSERT INTO employees VALUES (104, 'Diana', 'Prince', 3, 'diana@example.com', '2022-07-12', 70000, 'Manager');
INSERT INTO employees VALUES (105, 'Edward', 'Norton', 4, 'edward@example.com', '2018-09-30', 95000, 'Director');

INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects VALUES (2, 'Data Warehouse', '2023-02-01', '2023-11-30', 2);
INSERT INTO projects VALUES (3, 'Mobile App', '2023-04-01', '2024-03-31', 3);
INSERT INTO projects VALUES (4, 'Security Audit', '2023-05-01', '2023-08-31', 1);
INSERT INTO projects VALUES (5, 'Website Redesign', '2023-06-01', '2023-12-31', 2);

INSERT INTO tasks VALUES (1, 1, 'Set up AWS', 101, '2023-02-01', 'Done');
INSERT INTO tasks VALUES (2, 1, 'Migrate RDS', 102, '2023-03-01', 'In Progress');
INSERT INTO tasks VALUES (3, 2, 'Design Schema', 103, '2023-03-15', 'Done');
INSERT INTO tasks VALUES (4, 3, 'Wireframes', 101, '2023-05-01', 'Pending');
INSERT INTO tasks VALUES (5, 4, 'Pen Test', 102, '2023-06-01', 'In Progress');

INSERT INTO project_members VALUES (1, 1, 101, 'Lead');
INSERT INTO project_members VALUES (2, 1, 102, 'Support');
INSERT INTO project_members VALUES (3, 2, 103, 'Analyst');
INSERT INTO project_members VALUES (4, 3, 101, 'Developer');
INSERT INTO project_members VALUES (5, 4, 102, 'Security Engineer');

INSERT INTO project_assignments VALUES (1, 1, 1, 50.0);
INSERT INTO project_assignments VALUES (2, 2, 1, 30.0);
INSERT INTO project_assignments VALUES (3, 3, 2, 20.0);
INSERT INTO project_assignments VALUES (4, 4, 1, 20.0);
INSERT INTO project_assignments VALUES (5, 5, 2, 40.0);

INSERT INTO task_comments VALUES (1, 1, 'Looks good', 101, CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (2, 2, 'Blocked by network', 102, CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (3, 3, 'Documentation pending', 103, CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (4, 4, 'Ready to start', 101, CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (5, 5, 'Waiting for feedback', 102, CURRENT_TIMESTAMP);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN email_alias VARCHAR(100);
ALTER TABLE project_members ADD COLUMN join_date DATE;
ALTER TABLE project_members ADD COLUMN weekly_hours INTEGER;

UPDATE employees SET phone_number = '555-0101', office_building = 'Building A' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102', office_building = 'Building A' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103', office_building = 'Building B' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104', office_building = 'Building C' WHERE emp_id = 104;
UPDATE employees SET phone_number = '555-0105', office_building = 'Building D' WHERE emp_id = 105;

UPDATE projects SET client_name = 'Alpha Corp', budget_estimate = 50000 WHERE project_id = 1;
UPDATE projects SET client_name = 'Beta Inc', budget_estimate = 75000 WHERE project_id = 2;
UPDATE projects SET client_name = 'Gamma Ltd', budget_estimate = 100000 WHERE project_id = 3;
UPDATE projects SET client_name = 'Delta Group', budget_estimate = 25000 WHERE project_id = 4;
UPDATE projects SET client_name = 'Epsilon Co', budget_estimate = 40000 WHERE project_id = 5;

UPDATE tasks SET severity_score = 5, estimated_hours = 40 WHERE task_id = 1;
UPDATE tasks SET severity_score = 8, estimated_hours = 80 WHERE task_id = 2;
UPDATE tasks SET severity_score = 3, estimated_hours = 20 WHERE task_id = 3;
UPDATE tasks SET severity_score = 9, estimated_hours = 120 WHERE task_id = 4;
UPDATE tasks SET severity_score = 4, estimated_hours = 60 WHERE task_id = 5;

UPDATE departments SET department_head_id = 101, email_alias = 'eng@co.com' WHERE dept_id = 1;
UPDATE departments SET department_head_id = 103, email_alias = 'mkt@co.com' WHERE dept_id = 2;
UPDATE departments SET department_head_id = 104, email_alias = 'hr@co.com' WHERE dept_id = 3;
UPDATE departments SET department_head_id = 105, email_alias = 'fin@co.com' WHERE dept_id = 4;
UPDATE departments SET department_head_id = 102, email_alias = 'ops@co.com' WHERE dept_id = 5;

UPDATE project_members SET join_date = '2023-01-01', weekly_hours = 40 WHERE assignment_id = 1;
UPDATE project_members SET join_date = '2023-02-01', weekly_hours = 30 WHERE assignment_id = 2;
UPDATE project_members SET join_date = '2023-02-15', weekly_hours = 20 WHERE assignment_id = 3;
UPDATE project_members SET join_date = '2023-04-10', weekly_hours = 25 WHERE assignment_id = 4;
UPDATE project_members SET join_date = '2023-06-05', weekly_hours = 35 WHERE assignment_id = 5;