DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_city VARCHAR(100),
    head_of_department VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    job_title VARCHAR(100),
    years_of_experience INTEGER,
    office_phone VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget_allocated NUMERIC(15, 2),
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_title VARCHAR(255),
    description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    commenter_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_in_project VARCHAR(100),
    assignment_date DATE
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT manager_role TO analyst_user;

INSERT INTO departments (department_id, department_name, budget, location_city, head_of_department) VALUES (1, 'Engineering', 500000.00, 'New York', 'Alice Smith');
INSERT INTO departments (department_id, department_name, budget, location_city, head_of_department) VALUES (2, 'Marketing', 250000.00, 'San Francisco', 'Bob Jones');

INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, job_title, years_of_experience) VALUES (101, 1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 95000.00, 'Senior Engineer', 5);
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, job_title, years_of_experience) VALUES (102, 1, 'Jane', 'Roe', 'jane.roe@corp.com', '2021-03-22', 88000.00, 'Software Engineer', 3);

INSERT INTO projects (project_id, project_name, start_date, end_date, status, budget_allocated, priority_level) VALUES (50, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 100000.00, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, budget_allocated, priority_level) VALUES (51, 'Security Audit', '2023-06-01', '2023-09-01', 'Planning', 50000.00, 2);

INSERT INTO tasks (task_id, project_id, assigned_to, task_title, description, deadline, is_completed, estimated_hours) VALUES (1000, 50, 101, 'Setup VPC', 'Configure private cloud environment', '2023-02-01', FALSE, 40);
INSERT INTO tasks (task_id, project_id, assigned_to, task_title, description, deadline, is_completed, estimated_hours) VALUES (1001, 50, 102, 'Data Sync', 'Migrate production databases', '2023-03-15', FALSE, 80);

INSERT INTO task_comments (comment_id, task_id, comment_text, commenter_name) VALUES (1, 1000, 'Started the VPC configuration', 'John Doe');
INSERT INTO task_comments (comment_id, task_id, comment_text, commenter_name) VALUES (2, 1000, 'Waiting for network permissions', 'John Doe');

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_in_project, assignment_date) VALUES (1, 50, 101, 'Lead', '2023-01-01');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_in_project, assignment_date) VALUES (2, 50, 102, 'Member', '2023-01-01');

GRANT SELECT ON departments TO manager_role;
GRANT SELECT ON employees TO manager_role;
GRANT SELECT ON projects TO manager_role;
GRANT SELECT ON tasks TO manager_role;
GRANT SELECT ON task_comments TO manager_role;
GRANT SELECT ON project_assignments TO manager_role;

GRANT INSERT, UPDATE ON tasks TO manager_role;
GRANT INSERT, UPDATE ON task_comments TO manager_role;

SELECT * FROM employees WHERE salary > 90000;
SELECT * FROM projects WHERE budget_allocated > 75000;
SELECT * FROM tasks WHERE is_completed = FALSE AND estimated_hours > 50;
SELECT count(*) FROM employees;
SELECT sum(salary) FROM employees;
SELECT avg(estimated_hours) FROM tasks;
SELECT department_name, budget FROM departments WHERE budget < 300000;
SELECT first_name, last_name, job_title FROM employees WHERE years_of_experience >= 3;
SELECT task_title, deadline FROM tasks WHERE project_id = 50;
SELECT project_name, status FROM projects ORDER BY priority_level ASC;
SELECT commenter_name, comment_text FROM task_comments WHERE task_id = 1000;
SELECT employee_id, role_in_project FROM project_assignments WHERE project_id = 50;
SELECT count(task_id) FROM tasks GROUP BY project_id;
SELECT department_id, count(employee_id) FROM employees GROUP BY department_id;
SELECT max(salary) FROM employees;
SELECT min(salary) FROM employees;
SELECT * FROM employees LIMIT 10;
SELECT * FROM tasks WHERE deadline > '2023-01-01';
SELECT * FROM projects WHERE status = 'In Progress';
SELECT * FROM departments WHERE location_city = 'New York';
SELECT * FROM task_comments WHERE created_at > '2023-01-01 00:00:00';
SELECT * FROM project_assignments WHERE assignment_date = '2023-01-01';
SELECT * FROM employees WHERE email LIKE '%@corp.com';
SELECT task_id, task_title FROM tasks WHERE is_completed IS NOT TRUE;
SELECT project_id, project_name FROM projects WHERE budget_allocated BETWEEN 40000 AND 120000;
SELECT employee_id, first_name, last_name FROM employees WHERE department_id IN (1, 2);
SELECT count(*) FROM projects WHERE status = 'Planning';
SELECT department_name FROM departments ORDER BY department_name DESC;
SELECT task_title FROM tasks ORDER BY deadline ASC;
SELECT salary FROM employees ORDER BY salary DESC;
SELECT * FROM departments WHERE head_of_department IS NOT NULL;
SELECT * FROM tasks WHERE description IS NULL;
SELECT DISTINCT job_title FROM employees;
SELECT count(DISTINCT department_id) FROM employees;
SELECT employee_id, salary * 0.10 AS bonus FROM employees;
SELECT project_name, budget_allocated / 1000 AS budget_in_k FROM projects;
SELECT first_name || ' ' || last_name AS full_name FROM employees;
SELECT now();
SELECT current_user;
SELECT version();