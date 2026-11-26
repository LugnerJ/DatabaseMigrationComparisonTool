DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    content TEXT,
    commented_by INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    assigned_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO manager_role;
GRANT SELECT ON employees TO manager_role;
GRANT SELECT ON projects TO manager_role;
GRANT SELECT ON tasks TO manager_role;
GRANT SELECT ON task_comments TO manager_role;
GRANT SELECT ON project_assignments TO manager_role;

GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, NOW());
INSERT INTO departments VALUES (2, 'Sales', 'Building B', 200000.00, NOW());
INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00, NOW());
INSERT INTO departments VALUES (4, 'Marketing', 'Building A', 150000.00, NOW());
INSERT INTO departments VALUES (5, 'Support', 'Building B', 80000.00, NOW());

INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, '2020-01-15', 85000, 'Developer');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 1, '2019-03-22', 95000, 'Senior Developer');
INSERT INTO employees VALUES (103, 'Bob', 'Brown', 'bbrown@corp.com', 2, '2021-06-10', 60000, 'Sales Rep');
INSERT INTO employees VALUES (104, 'Alice', 'White', 'awhite@corp.com', 3, '2018-11-05', 70000, 'HR Manager');
INSERT INTO employees VALUES (105, 'Charlie', 'Green', 'cgreen@corp.com', 4, '2022-02-14', 65000, 'Analyst');

INSERT INTO projects VALUES (1001, 'Migration V1', '2023-01-01', '2023-12-31', 'active');
INSERT INTO projects VALUES (1002, 'Cloud Expansion', '2023-05-01', '2024-05-01', 'active');
INSERT INTO projects VALUES (1003, 'Audit 2024', '2024-01-01', '2024-03-01', 'planned');

INSERT INTO tasks VALUES (5001, 1001, 'Setup DB', 'Initialize schema', 1, 101);
INSERT INTO tasks VALUES (5002, 1001, 'Migrate Data', 'Move records', 2, 102);
INSERT INTO tasks VALUES (5003, 1002, 'Network Config', 'AWS VPC setup', 1, 101);
INSERT INTO tasks VALUES (5004, 1002, 'Load Testing', 'Test throughput', 3, 102);
INSERT INTO tasks VALUES (5005, 1003, 'Initial Audit', 'Review docs', 2, 104);

INSERT INTO task_comments VALUES (1, 5001, 'Done', 101, NOW());
INSERT INTO task_comments VALUES (2, 5001, 'Needs review', 102, NOW());
INSERT INTO task_comments VALUES (3, 5002, 'In progress', 101, NOW());
INSERT INTO task_comments VALUES (4, 5003, 'Pending approval', 104, NOW());
INSERT INTO task_comments VALUES (5, 5005, 'Started', 104, NOW());

INSERT INTO project_assignments VALUES (1, 1001, 101, 'Lead', '2023-01-02');
INSERT INTO project_assignments VALUES (2, 1001, 102, 'Developer', '2023-01-02');
INSERT INTO project_assignments VALUES (3, 1002, 101, 'DevOps', '2023-05-02');
INSERT INTO project_assignments VALUES (4, 1003, 104, 'Manager', '2024-01-02');
INSERT INTO project_assignments VALUES (5, 1002, 105, 'Analyst', '2023-05-05');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN status VARCHAR(20) DEFAULT 'active';
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility VARCHAR(20) DEFAULT 'private';
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

UPDATE employees SET status = 'active' WHERE emp_id = 101;
UPDATE employees SET status = 'active' WHERE emp_id = 102;
UPDATE employees SET status = 'active' WHERE emp_id = 103;
UPDATE employees SET status = 'active' WHERE emp_id = 104;
UPDATE employees SET status = 'active' WHERE emp_id = 105;

UPDATE projects SET priority_level = 5 WHERE project_id = 1001;
UPDATE projects SET priority_level = 3 WHERE project_id = 1002;
UPDATE projects SET priority_level = 1 WHERE project_id = 1003;

UPDATE tasks SET estimated_hours = 40 WHERE task_id = 5001;
UPDATE tasks SET estimated_hours = 80 WHERE task_id = 5002;
UPDATE tasks SET estimated_hours = 20 WHERE task_id = 5003;
UPDATE tasks SET estimated_hours = 30 WHERE task_id = 5004;
UPDATE tasks SET estimated_hours = 15 WHERE task_id = 5005;

UPDATE task_comments SET visibility = 'public' WHERE comment_id = 1;
UPDATE task_comments SET visibility = 'public' WHERE comment_id = 3;
UPDATE task_comments SET visibility = 'private' WHERE comment_id = 5;

UPDATE project_assignments SET is_active = TRUE WHERE assignment_id = 1;
UPDATE project_assignments SET is_active = TRUE WHERE assignment_id = 2;
UPDATE project_assignments SET is_active = TRUE WHERE assignment_id = 3;
UPDATE project_assignments SET is_active = TRUE WHERE assignment_id = 4;
UPDATE project_assignments SET is_active = TRUE WHERE assignment_id = 5;

UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'SLS-01' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR-01' WHERE dept_id = 3;
UPDATE departments SET internal_code = 'MKT-01' WHERE dept_id = 4;
UPDATE departments SET internal_code = 'SUP-01' WHERE dept_id = 5;

SELECT * FROM employees WHERE salary > 70000;
SELECT * FROM tasks WHERE estimated_hours > 20;
SELECT COUNT(*) FROM project_assignments;
SELECT SUM(budget) FROM departments;
SELECT avg(salary) FROM employees;
SELECT project_name FROM projects WHERE status = 'active';
SELECT title FROM tasks WHERE priority = 1;
SELECT email FROM employees WHERE dept_id = 1;
SELECT dept_name FROM departments ORDER BY dept_name ASC;
SELECT content FROM task_comments WHERE visibility = 'public';