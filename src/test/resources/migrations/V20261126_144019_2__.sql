DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200),
    description TEXT,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    hours_logged INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO departments VALUES (1, 'Engineering', 500000, 'Building A');
INSERT INTO departments VALUES (2, 'Design', 200000, 'Building B');
INSERT INTO departments VALUES (3, 'HR', 100000, 'Building C');
INSERT INTO departments VALUES (4, 'Sales', 300000, 'Building D');
INSERT INTO departments VALUES (5, 'Marketing', 250000, 'Building E');

INSERT INTO employees VALUES (101, 1, 'John', 'Doe', 'jdoe@corp.com', '2020-01-15', 85000, 'Lead Dev');
INSERT INTO employees VALUES (102, 1, 'Jane', 'Smith', 'jsmith@corp.com', '2021-03-22', 75000, 'Backend Dev');
INSERT INTO employees VALUES (103, 2, 'Alice', 'Brown', 'abrown@corp.com', '2019-11-10', 70000, 'UI Designer');
INSERT INTO employees VALUES (104, 3, 'Bob', 'White', 'bwhite@corp.com', '2022-05-05', 60000, 'HR Specialist');
INSERT INTO employees VALUES (105, 4, 'Charlie', 'Green', 'cgreen@corp.com', '2023-01-10', 55000, 'Sales Rep');

INSERT INTO projects VALUES (5001, 'Cloud Migration', '2024-01-01', '2024-12-31', 100000);
INSERT INTO projects VALUES (5002, 'Mobile App', '2024-02-01', '2024-09-30', 80000);
INSERT INTO projects VALUES (5003, 'Internal Portal', '2024-03-01', '2024-06-30', 50000);

INSERT INTO tasks VALUES (9001, 5001, 'Setup RDS', 'Configure Postgre instance', 1, 'Open');
INSERT INTO tasks VALUES (9002, 5001, 'Data Migration', 'Move data from S3', 2, 'In Progress');
INSERT INTO tasks VALUES (9003, 5002, 'UI Mockups', 'Draft wireframes', 1, 'Open');
INSERT INTO tasks VALUES (9004, 5003, 'Auth Implementation', 'Integrate OIDC', 3, 'Open');

INSERT INTO task_comments VALUES (10001, 9001, 'Need more storage', 101, CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (10002, 9002, 'Looking good so far', 102, CURRENT_TIMESTAMP);

INSERT INTO project_assignments VALUES (1, 5001, 101, 'Lead Architect', 160);
INSERT INTO project_assignments VALUES (2, 5001, 102, 'Developer', 120);
INSERT INTO project_assignments VALUES (3, 5002, 103, 'Designer', 80);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN status_code INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (6, 'R&D', 999999, 'Building F');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (106, 'Dave', 'Black', 'dblack@corp.com', '2024-02-01', 95000, 'Researcher');
INSERT INTO projects (project_id, project_name, start_date, end_date, budget_allocated) VALUES (5004, 'AI Research', '2024-04-01', '2025-04-01', 500000);
INSERT INTO tasks (task_id, project_id, title, description, priority, status) VALUES (9005, 5004, 'Train LLM', 'Use internal dataset', 1, 'Open');
INSERT INTO task_comments (comment_id, task_id, comment_text, author_id) VALUES (10003, 9005, 'Initial run successful', 106);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_logged) VALUES (4, 5004, 106, 'Senior Researcher', 40);

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET budget_allocated = budget_allocated + 10000 WHERE project_name = 'Mobile App';
UPDATE tasks SET status = 'Completed' WHERE task_id = 9001;
UPDATE task_comments SET comment_text = 'Update: RDS is ready' WHERE comment_id = 10001;
UPDATE project_assignments SET hours_logged = hours_logged + 10 WHERE assignment_id = 1;

ALTER TABLE employees RENAME COLUMN middle_name TO middle_initial;
ALTER TABLE projects RENAME COLUMN priority_level TO importance;
ALTER TABLE tasks RENAME COLUMN estimated_hours TO time_budget;

INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (7, 'Security', 400000, 'Building G');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (107, 'Eve', 'White', 'ewhite@corp.com', '2024-03-01', 88000, 'Sec Analyst');
INSERT INTO projects (project_id, project_name, start_date, end_date, budget_allocated) VALUES (5005, 'Encryption', '2024-05-01', '2024-11-01', 150000);
INSERT INTO tasks (task_id, project_id, title, description, priority, status) VALUES (9006, 5005, 'Key Rotation', 'Automate keys', 1, 'Open');
INSERT INTO task_comments (comment_id, task_id, comment_text, author_id) VALUES (10004, 9006, 'Start rotation now', 107);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_logged) VALUES (5, 5005, 107, 'Security Lead', 20);

UPDATE tasks SET due_date = '2024-12-01' WHERE task_id = 9006;
UPDATE projects SET status_code = 1 WHERE project_id = 5001;
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE departments SET manager_id = 101 WHERE dept_id = 1;
UPDATE departments SET manager_id = 103 WHERE dept_id = 2;
UPDATE departments SET manager_id = 104 WHERE dept_id = 3;
UPDATE departments SET manager_id = 105 WHERE dept_id = 4;
UPDATE departments SET manager_id = 107 WHERE dept_id = 7;

ALTER TABLE employees ALTER COLUMN salary TYPE BIGINT;
ALTER TABLE projects ALTER COLUMN budget_allocated TYPE BIGINT;
ALTER TABLE departments ALTER COLUMN budget TYPE NUMERIC(20, 2);

SELECT * FROM employees WHERE salary > 70000;
SELECT * FROM projects WHERE budget_allocated > 90000;
SELECT * FROM tasks WHERE status = 'Open';
SELECT * FROM task_comments ORDER BY created_at DESC;
SELECT * FROM project_assignments WHERE is_active = TRUE;

INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (8, 'Finance', 350000, 'Building H');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (108, 'Frank', 'Blue', 'fblue@corp.com', '2024-04-01', 72000, 'Accountant');
INSERT INTO projects (project_id, project_name, start_date, end_date, budget_allocated) VALUES (5006, 'Audit', '2024-06-01', '2024-12-01', 50000);
INSERT INTO tasks (task_id, project_id, title, description, priority, status) VALUES (9007, 5006, 'Tax Review', 'Annual filing', 2, 'Open');
INSERT INTO task_comments (comment_id, task_id, comment_text, author_id) VALUES (10005, 9007, 'Waiting for docs', 108);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_logged) VALUES (6, 5006, 108, 'Auditor', 10);

GRANT ALL PRIVILEGES ON TABLE departments TO manager_role;
GRANT ALL PRIVILEGES ON TABLE employees TO manager_role;
GRANT ALL PRIVILEGES ON TABLE projects TO manager_role;
GRANT ALL PRIVILEGES ON TABLE tasks TO manager_role;
GRANT ALL PRIVILEGES ON TABLE task_comments TO manager_role;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO manager_role;

REVOKE ALL PRIVILEGES ON TABLE task_comments FROM developer_user;
GRANT SELECT ON TABLE tasks TO developer_user;
GRANT SELECT ON TABLE project_assignments TO developer_user;

SELECT 'Migration complete' AS status;