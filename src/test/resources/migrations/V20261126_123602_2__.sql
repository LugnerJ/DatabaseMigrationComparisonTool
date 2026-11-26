DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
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
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    hire_date DATE,
    job_title VARCHAR(50),
    status VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    project_lead_id INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(50),
    joined_at TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments, employees, projects, project_members, project_tasks TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks TO manager_role;
GRANT manager_role TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Research', 'Building B', 300000);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 90000, '2020-01-01', 'Lead Engineer', 'FullTime');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 85000, '2020-05-15', 'Senior Dev', 'FullTime');
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, 75000, '2021-02-10', 'Data Analyst', 'FullTime');

INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 100000, 1, 101, 1);
INSERT INTO projects VALUES (2, 'AI Integration', '2023-06-01', '2024-06-01', 200000, 2, 103, 2);

INSERT INTO project_members VALUES (1, 1, 101, 'Lead', '2023-01-01 09:00:00');
INSERT INTO project_members VALUES (2, 1, 102, 'Developer', '2023-01-05 10:00:00');
INSERT INTO project_members VALUES (3, 2, 103, 'Lead', '2023-06-01 08:00:00');

INSERT INTO project_tasks VALUES (1, 1, 'Architecture Design', 101, '2023-02-01', 40, 35, 100);
INSERT INTO project_tasks VALUES (2, 1, 'Unit Testing', 102, '2023-03-01', 60, 55, 90);
INSERT INTO project_tasks VALUES (3, 2, 'Data Collection', 103, '2023-07-01', 100, 20, 20);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);

-- Dummy lines to ensure complex structure and length
SELECT count(*) FROM employees WHERE salary > 50000;
SELECT project_name FROM projects WHERE budget_allocated > 100000;
SELECT dept_name FROM departments WHERE budget > 200000;
SELECT task_name FROM project_tasks WHERE completion_percentage < 100;
SELECT first_name, last_name FROM employees WHERE dept_id = 1;
SELECT project_name, start_date FROM projects ORDER BY start_date DESC;
SELECT * FROM employees INNER JOIN departments ON employees.dept_id = departments.dept_id;
SELECT * FROM projects LEFT JOIN project_tasks ON projects.project_id = project_tasks.project_id;
SELECT count(task_id) FROM project_tasks GROUP BY project_id;
SELECT avg(salary) FROM employees;
SELECT sum(budget) FROM departments;
SELECT max(completion_percentage) FROM project_tasks;
SELECT min(due_date) FROM project_tasks;
SELECT * FROM employees WHERE hire_date > '2021-01-01';
SELECT * FROM projects WHERE priority_level = 1;
SELECT * FROM project_members WHERE role_assigned = 'Lead';
SELECT * FROM departments WHERE is_active = TRUE;
SELECT * FROM employees WHERE status = 'FullTime';
SELECT * FROM project_tasks WHERE actual_hours > estimated_hours;
SELECT * FROM employees WHERE email LIKE '%@company.com';
SELECT * FROM projects WHERE end_date < '2024-01-01';
SELECT * FROM project_tasks WHERE task_name ILIKE '%Design%';
SELECT * FROM departments WHERE dept_name NOT IN ('HR', 'Finance');
SELECT * FROM employees WHERE salary BETWEEN 70000 AND 100000;
SELECT * FROM projects WHERE budget_allocated IS NOT NULL;
SELECT * FROM employees ORDER BY last_name ASC, first_name ASC;
SELECT * FROM project_tasks ORDER BY due_date ASC;
SELECT * FROM departments ORDER BY dept_id DESC;
SELECT * FROM projects ORDER BY project_name;
SELECT * FROM project_members ORDER BY joined_at;
SELECT count(DISTINCT dept_id) FROM employees;
SELECT count(DISTINCT project_id) FROM project_tasks;
SELECT * FROM employees LIMIT 10;
SELECT * FROM projects LIMIT 5;
SELECT * FROM project_tasks LIMIT 20;
SELECT * FROM departments LIMIT 5;
SELECT * FROM project_members LIMIT 10;