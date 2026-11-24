DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_read_user;
DROP ROLE IF EXISTS app_write_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    hire_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255),
    priority INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE USER app_read_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_write_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_write_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_write_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00), ('Marketing', 200000.00), ('Sales', 300000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 85000.00, '2022-01-15'), (1, 'Jane', 'Smith', 'jane.smith@corp.com', 92000.00, '2021-06-01'), (2, 'Bob', 'Johnson', 'bob.johnson@corp.com', 75000.00, '2023-03-10');
INSERT INTO projects (department_id, name, description, start_date, status) VALUES (1, 'Cloud Migration', 'Migrate on-prem servers to AWS', '2024-01-01', 'In Progress'), (1, 'Internal Portal', 'Build employee dashboard', '2024-02-01', 'Planned'), (2, 'Brand Refresh', 'Update marketing assets', '2024-03-01', 'In Progress');
INSERT INTO tasks (project_id, assigned_to, title, priority, deadline) VALUES (1, 1, 'Setup VPC', 1, '2024-04-01 17:00:00'), (1, 2, 'Configure IAM', 2, '2024-04-15 17:00:00'), (2, 2, 'Database Design', 1, '2024-05-01 17:00:00');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'VPC structure is ready'), (1, 1, 'Reviewing subnets now'), (2, 1, 'Started working on IAM roles');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Engineer'), (1, 2, 'Security Consultant'), (2, 2, 'Backend Developer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER REFERENCES departments(id);

UPDATE employees SET phone_number = '555-0101', office_location = 'Building A' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102', office_location = 'Building B' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103', office_location = 'Building C' WHERE id = 3;
UPDATE projects SET manager_id = 2 WHERE id = 1;
UPDATE projects SET manager_id = 1 WHERE id = 2;
UPDATE tasks SET estimated_hours = 40 WHERE id = 1;
UPDATE tasks SET estimated_hours = 20 WHERE id = 2;
UPDATE tasks SET estimated_hours = 80 WHERE id = 3;

DELETE FROM task_comments WHERE id > 100;
DELETE FROM project_assignments WHERE role_name = 'Intern';

SELECT * FROM employees WHERE salary > 80000;
SELECT p.name, e.first_name, e.last_name FROM projects p JOIN employees e ON p.manager_id = e.id;
SELECT t.title, p.name AS project_name FROM tasks t JOIN projects p ON t.project_id = p.id WHERE t.is_completed = FALSE;
SELECT d.name, SUM(e.salary) FROM departments d LEFT JOIN employees e ON d.id = e.department_id GROUP BY d.name;
SELECT e.first_name, count(pa.project_id) FROM employees e LEFT JOIN project_assignments pa ON e.id = pa.employee_id GROUP BY e.first_name;
SELECT count(*) FROM tasks WHERE deadline < CURRENT_TIMESTAMP;
SELECT * FROM departments WHERE budget > 250000;
SELECT * FROM employees WHERE hire_date > '2023-01-01';
SELECT avg(salary) FROM employees;
SELECT max(salary) FROM employees;
SELECT min(salary) FROM employees;
SELECT count(id) FROM projects WHERE status = 'In Progress';
SELECT * FROM task_comments ORDER BY created_at DESC LIMIT 10;
SELECT e.first_name, e.last_name FROM employees e WHERE e.id NOT IN (SELECT assigned_to FROM tasks);
SELECT p.name FROM projects p WHERE p.id IN (SELECT project_id FROM project_assignments WHERE employee_id = 1);
SELECT d.name FROM departments d WHERE d.id = (SELECT department_id FROM employees WHERE id = 1);
SELECT count(*) FROM employees WHERE is_active = TRUE;
SELECT sum(estimated_hours) FROM tasks WHERE project_id = 1;
SELECT e.first_name, e.last_name FROM employees e WHERE e.salary = (SELECT max(salary) FROM employees);
SELECT p.name FROM projects p LEFT JOIN tasks t ON p.id = t.project_id WHERE t.id IS NULL;
SELECT * FROM employees WHERE email LIKE '%@corp.com';
SELECT d.name, count(e.id) FROM departments d LEFT JOIN employees e ON d.id = e.department_id GROUP BY d.name HAVING count(e.id) > 0;
SELECT * FROM projects WHERE start_date BETWEEN '2024-01-01' AND '2024-03-31';
SELECT t.title, e.first_name FROM tasks t LEFT JOIN employees e ON t.assigned_to = e.id;
SELECT p.name, e.first_name AS manager_name FROM projects p JOIN employees e ON p.manager_id = e.id;
SELECT e.first_name, count(t.id) FROM employees e LEFT JOIN tasks t ON e.id = t.assigned_to GROUP BY e.first_name;
SELECT * FROM departments ORDER BY budget DESC;
SELECT * FROM projects ORDER BY start_date ASC;
SELECT DISTINCT role_name FROM project_assignments;
SELECT * FROM employees WHERE id = ANY(SELECT employee_id FROM project_assignments);
SELECT * FROM employees WHERE id = ALL(SELECT employee_id FROM project_assignments WHERE project_id = 1);
SELECT 'Total Budget' AS label, sum(budget) AS value FROM departments UNION SELECT 'Total Salary', sum(salary) FROM employees;
SELECT id, name, CASE WHEN budget > 400000 THEN 'High' WHEN budget > 200000 THEN 'Medium' ELSE 'Low' END AS budget_level FROM departments;
SELECT first_name, last_name, CASE WHEN salary > 90000 THEN 'Senior' ELSE 'Junior' END AS rank FROM employees;
SELECT title, CASE WHEN priority = 1 THEN 'Critical' WHEN priority = 2 THEN 'High' ELSE 'Normal' END AS urgency FROM tasks;
SELECT name, coalesce(description, 'No description provided') FROM projects;
SELECT first_name, coalesce(phone_number, 'N/A') FROM employees;
SELECT count(*) FROM tasks WHERE is_completed = TRUE;
SELECT count(*) FROM tasks WHERE is_completed = FALSE;
SELECT * FROM employees WHERE office_location IS NOT NULL;
SELECT * FROM projects WHERE end_date IS NULL;
SELECT * FROM employees WHERE salary IS NOT NULL;
SELECT * FROM tasks WHERE deadline > '2024-12-31 23:59:59';
SELECT * FROM employees WHERE hire_date < '2022-01-01';
SELECT * FROM projects WHERE status = 'Planned';
SELECT * FROM departments WHERE name ILIKE 'eng%';
SELECT * FROM employees WHERE last_name LIKE 'S%';
SELECT * FROM projects WHERE name NOT LIKE 'Test%';
SELECT id FROM employees ORDER BY id LIMIT 5 OFFSET 0;
SELECT * FROM tasks ORDER BY priority DESC LIMIT 5;
SELECT * FROM projects ORDER BY name ASC LIMIT 10;
SELECT * FROM departments LIMIT 3;
SELECT * FROM employees LIMIT 2;
SELECT * FROM tasks LIMIT 5;
SELECT * FROM project_assignments LIMIT 5;
SELECT * FROM task_comments LIMIT 5;
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM tasks;
SELECT count(*) FROM departments;
SELECT count(*) FROM project_assignments;
SELECT count(*) FROM task_comments;
SELECT sum(budget) FROM departments;
SELECT avg(salary) FROM employees;
SELECT min(start_date) FROM projects;
SELECT max(end_date) FROM projects;
SELECT now();
SELECT current_date;
SELECT current_user;
SELECT session_user;
SELECT version();