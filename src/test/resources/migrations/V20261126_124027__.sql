DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255),
    priority INTEGER,
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Chicago', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Austin', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Boston', 400000.00);

INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice.smith@corp.com', '2020-01-15', 95000, 'Developer');
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Bob', 'Jones', 'bob.jones@corp.com', '2021-03-22', 88000, 'Developer');
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Charlie', 'Brown', 'charlie.brown@corp.com', '2019-11-05', 75000, 'Sales Rep');
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (3, 'Diana', 'Prince', 'diana.p@corp.com', '2022-07-10', 82000, 'Manager');

INSERT INTO projects (title, start_date, end_date, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress');
INSERT INTO projects (title, start_date, end_date, status) VALUES ('Mobile App Redesign', '2023-06-01', '2024-06-01', 'Planning');
INSERT INTO projects (title, start_date, end_date, status) VALUES ('Security Audit', '2023-09-01', '2023-11-01', 'Completed');

INSERT INTO tasks (project_id, assigned_to, title, priority, deadline, is_completed) VALUES (1, 1, 'Setup Servers', 1, '2023-02-01', TRUE);
INSERT INTO tasks (project_id, assigned_to, title, priority, deadline, is_completed) VALUES (1, 2, 'Configure Load Balancer', 1, '2023-03-01', FALSE);
INSERT INTO tasks (project_id, assigned_to, title, priority, deadline, is_completed) VALUES (2, 2, 'UI Prototyping', 2, '2023-07-15', FALSE);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Server setup complete.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Still waiting on load balancer hardware.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 1, 'Prototypes look good.');

INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) VALUES (1, 1, 'Lead Engineer', 40);
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) VALUES (1, 2, 'Systems Admin', 30);
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) VALUES (2, 2, 'UI Designer', 20);

UPDATE employees SET salary = salary * 1.05 WHERE job_title = 'Developer';
UPDATE projects SET status = 'Completed' WHERE title = 'Security Audit';
UPDATE tasks SET is_completed = TRUE WHERE priority = 1 AND deadline < '2023-05-01';

SELECT e.first_name, e.last_name, d.name FROM employees e JOIN departments d ON e.dept_id = d.dept_id WHERE e.salary > 80000;
SELECT p.title, COUNT(t.task_id) FROM projects p LEFT JOIN tasks t ON p.project_id = t.project_id GROUP BY p.title;
SELECT AVG(salary) FROM employees WHERE dept_id = 1;
SELECT t.title, e.first_name FROM tasks t JOIN employees e ON t.assigned_to = e.emp_id WHERE t.is_completed = FALSE;
SELECT * FROM employees WHERE hire_date > '2021-01-01' AND salary < 100000;
SELECT DISTINCT job_title FROM employees;
SELECT * FROM projects WHERE status IN ('In Progress', 'Planning');
SELECT comment_text FROM task_comments WHERE created_at > '2023-01-01';
SELECT COUNT(*) FROM employees;
SELECT sum(budget) FROM departments;
SELECT title FROM projects WHERE end_date > CURRENT_DATE;
SELECT first_name, last_name FROM employees ORDER BY last_name ASC;
SELECT * FROM tasks ORDER BY priority DESC;
SELECT * FROM project_assignments WHERE hours_allocated > 25;
SELECT d.name, e.first_name, e.last_name FROM departments d LEFT JOIN employees e ON d.dept_id = e.dept_id;
SELECT t.title, p.title FROM tasks t JOIN projects p ON t.project_id = p.project_id;
SELECT * FROM employees WHERE email LIKE '%@corp.com';
SELECT task_id, count(*) FROM task_comments GROUP BY task_id HAVING count(*) > 0;
SELECT project_id, sum(hours_allocated) FROM project_assignments GROUP BY project_id;
SELECT * FROM departments ORDER BY budget DESC;
SELECT * FROM employees WHERE dept_id = 1 AND job_title = 'Developer';
SELECT title FROM tasks WHERE deadline < CURRENT_DATE AND is_completed = FALSE;
SELECT e.first_name, e.last_name FROM employees e JOIN project_assignments pa ON e.emp_id = pa.emp_id WHERE pa.project_id = 1;
SELECT * FROM projects WHERE status = 'Planning' AND start_date > '2023-01-01';
SELECT count(emp_id) FROM employees WHERE dept_id = 2;
SELECT * FROM tasks WHERE title ILIKE '%Setup%';
SELECT * FROM employees WHERE hire_date BETWEEN '2020-01-01' AND '2022-12-31';
SELECT * FROM projects WHERE end_date IS NOT NULL;
SELECT * FROM departments WHERE location = 'New York';
SELECT * FROM employees WHERE salary > (SELECT AVG(salary) FROM employees);
SELECT title FROM tasks WHERE project_id = (SELECT project_id FROM projects WHERE title = 'Cloud Migration');
SELECT count(*) FROM tasks WHERE is_completed = TRUE;
SELECT * FROM employees ORDER BY salary DESC LIMIT 5;
SELECT * FROM departments OFFSET 1;
SELECT * FROM projects WHERE title LIKE 'Cloud%';
SELECT * FROM tasks WHERE priority IN (1, 2, 3);
SELECT * FROM employees WHERE last_name != 'Smith';
SELECT * FROM projects WHERE start_date < '2023-06-01' OR status = 'Completed';
SELECT e.first_name, e.last_name, pa.role_description FROM employees e JOIN project_assignments pa ON e.emp_id = pa.emp_id;
SELECT d.name, count(e.emp_id) FROM departments d LEFT JOIN employees e ON d.dept_id = e.dept_id GROUP BY d.name;
SELECT t.title, tc.comment_text FROM tasks t JOIN task_comments tc ON t.task_id = tc.task_id;
SELECT * FROM employees WHERE job_title LIKE '%Manager%';
SELECT * FROM projects WHERE status <> 'Completed';
SELECT * FROM tasks WHERE deadline < '2024-01-01';
SELECT * FROM employees WHERE salary BETWEEN 70000 AND 90000;
SELECT * FROM departments WHERE budget > 200000;
SELECT * FROM employees WHERE dept_id IS NOT NULL;
SELECT * FROM tasks WHERE assigned_to IS NULL;
SELECT * FROM projects ORDER BY start_date ASC;
SELECT * FROM employees ORDER BY hire_date DESC;
SELECT * FROM departments WHERE name ILIKE 'Engineering';
SELECT * FROM task_comments ORDER BY created_at DESC;
SELECT * FROM projects WHERE end_date < CURRENT_DATE;
SELECT * FROM tasks WHERE project_id = 2;
SELECT * FROM employees WHERE email IS NOT NULL;
SELECT * FROM departments WHERE budget IS NULL OR budget > 0;
SELECT count(DISTINCT dept_id) FROM employees;
SELECT * FROM tasks WHERE title IS NOT NULL;
SELECT * FROM employees WHERE first_name = 'Alice';
SELECT * FROM projects WHERE project_id = 1;
SELECT * FROM departments WHERE location IN ('Boston', 'Austin');
SELECT * FROM employees WHERE hire_date < '2021-01-01';
SELECT * FROM tasks ORDER BY task_id LIMIT 10;
SELECT * FROM projects WHERE status = 'In Progress';
SELECT * FROM departments ORDER BY name;
SELECT * FROM employees WHERE job_title = 'Developer' AND salary > 90000;
SELECT * FROM tasks WHERE priority = 1;
SELECT * FROM task_comments WHERE author_id = 1;
SELECT * FROM project_assignments WHERE project_id = 1;
SELECT * FROM employees WHERE email LIKE 'alice%';
SELECT * FROM projects WHERE title LIKE '%App%';
SELECT * FROM departments WHERE name LIKE 'Marketing%';
SELECT * FROM tasks WHERE is_completed = FALSE;
SELECT * FROM employees WHERE salary > 80000 ORDER BY salary DESC;
SELECT * FROM projects ORDER BY title;
SELECT * FROM departments ORDER BY location;
SELECT * FROM tasks WHERE deadline IS NOT NULL;
SELECT * FROM employees WHERE dept_id = 1;
SELECT * FROM project_assignments WHERE hours_allocated > 10;
SELECT * FROM task_comments WHERE comment_text ILIKE '%setup%';
SELECT * FROM employees WHERE first_name LIKE 'A%';
SELECT * FROM projects WHERE start_date > '2023-01-01';
SELECT * FROM departments WHERE budget < 500000;
SELECT * FROM tasks WHERE title LIKE 'Setup%';
SELECT * FROM employees WHERE salary < 100000;
SELECT * FROM projects WHERE end_date > '2023-10-01';
SELECT * FROM departments WHERE name = 'Sales';
SELECT * FROM employees WHERE last_name = 'Smith';
SELECT * FROM tasks WHERE project_id = 1;
SELECT * FROM task_comments WHERE comment_id = 1;
SELECT * FROM project_assignments WHERE assignment_id = 1;
SELECT * FROM employees WHERE emp_id = 1;
SELECT * FROM departments WHERE dept_id = 1;
SELECT * FROM projects WHERE project_id = 1;
SELECT * FROM tasks WHERE task_id = 1;