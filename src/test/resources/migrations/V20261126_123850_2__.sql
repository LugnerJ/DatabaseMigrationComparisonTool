DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20)
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_name VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline DATE,
    progress_pct INTEGER DEFAULT 0,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'London', 300000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, status) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 1, 'active');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, status) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 92000, 1, 'active');
INSERT INTO projects (proj_id, project_name, start_date, end_date, priority, manager_id, status) VALUES (1, 'Database Migration', '2023-06-01', '2023-12-31', 1, 101, 'in-progress');
INSERT INTO project_tasks (task_id, proj_id, task_name, assigned_to, deadline, progress_pct, is_completed) VALUES (1001, 1, 'Schema Design', 101, '2023-07-01', 100, TRUE);
INSERT INTO project_tasks (task_id, proj_id, task_name, assigned_to, deadline, progress_pct, is_completed) VALUES (1002, 1, 'Data Loading', 102, '2023-08-01', 50, FALSE);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN total_hours_budgeted INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Paris', 150000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Sales', 'Berlin', 250000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'IT Support', 'Tokyo', 200000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, status) VALUES (103, 'Alice', 'Brown', 'alice.b@corp.com', '2022-05-10', 70000, 2, 'active');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, status) VALUES (104, 'Bob', 'White', 'bob.w@corp.com', '2022-06-15', 65000, 3, 'active');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, status) VALUES (105, 'Charlie', 'Black', 'charlie.b@corp.com', '2023-01-10', 75000, 4, 'active');
INSERT INTO projects (proj_id, project_name, start_date, end_date, priority, manager_id, status) VALUES (2, 'Brand Overhaul', '2023-09-01', '2024-03-01', 2, 103, 'planned');
INSERT INTO project_tasks (task_id, proj_id, task_name, assigned_to, deadline, progress_pct, is_completed) VALUES (2001, 2, 'Market Research', 103, '2023-10-01', 10, FALSE);
INSERT INTO project_tasks (task_id, proj_id, task_name, assigned_to, deadline, progress_pct, is_completed) VALUES (2002, 2, 'Design Phase', 105, '2023-11-01', 0, FALSE);

ALTER TABLE employees RENAME COLUMN status TO employment_status;
ALTER TABLE projects RENAME COLUMN status TO project_status;
ALTER TABLE project_tasks RENAME COLUMN progress_pct TO completion_percentage;

UPDATE departments SET budget = budget * 1.05 WHERE dept_id IN (1, 2, 3, 4, 5);
UPDATE employees SET salary = salary + 5000 WHERE employment_status = 'active' AND dept_id = 1;

INSERT INTO project_members (proj_id, emp_id, role, joined_date) VALUES (1, 101, 'Manager', '2023-06-01');
INSERT INTO project_members (proj_id, emp_id, role, joined_date) VALUES (1, 102, 'Developer', '2023-06-01');
INSERT INTO project_members (proj_id, emp_id, role, joined_date) VALUES (2, 103, 'Lead', '2023-09-01');

SELECT count(*) FROM employees;
SELECT sum(salary) FROM employees;
SELECT avg(budget) FROM departments;
SELECT * FROM projects WHERE priority < 3;
SELECT * FROM project_tasks WHERE deadline < CURRENT_DATE + INTERVAL '30 days';
SELECT e.first_name, e.last_name, d.dept_name FROM employees e JOIN departments d ON e.dept_id = d.dept_id;
SELECT p.project_name, count(pm.member_id) FROM projects p LEFT JOIN project_members pm ON p.proj_id = pm.proj_id GROUP BY p.project_name;
SELECT task_name, completion_percentage FROM project_tasks WHERE is_completed = FALSE ORDER BY completion_percentage DESC;
SELECT e.first_name, e.last_name, count(t.task_id) FROM employees e LEFT JOIN project_tasks t ON e.emp_id = t.assigned_to GROUP BY e.first_name, e.last_name;
SELECT dept_name, sum(salary) FROM employees e JOIN departments d ON e.dept_id = d.dept_id GROUP BY dept_name;
SELECT project_name FROM projects WHERE manager_id IS NOT NULL;
SELECT * FROM employees WHERE hire_date > '2022-01-01';
SELECT * FROM departments ORDER BY budget DESC;
SELECT * FROM project_tasks WHERE assigned_to = 101;
SELECT * FROM project_members WHERE role = 'Developer';
SELECT * FROM projects WHERE project_status = 'in-progress';
SELECT count(task_id) FROM project_tasks WHERE is_completed = TRUE;
SELECT avg(salary) FROM employees WHERE dept_id = 1;
SELECT max(salary), min(salary) FROM employees;
SELECT * FROM projects WHERE start_date BETWEEN '2023-01-01' AND '2023-12-31';
SELECT * FROM employees WHERE last_name LIKE 'S%';
SELECT dept_name FROM departments WHERE location = 'New York';
SELECT count(*) FROM project_tasks WHERE deadline < '2024-01-01';
SELECT * FROM employees WHERE email LIKE '%@corp.com';
SELECT project_name, priority FROM projects ORDER BY priority ASC;