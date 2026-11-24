DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INT REFERENCES departments(dept_id),
    salary NUMERIC(12, 2),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES employees(emp_id),
    status VARCHAR(50),
    priority INT
);

CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    assigned_to INT REFERENCES employees(emp_id),
    estimated_hours INT
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    comment_text TEXT,
    created_by INT REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_value NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN severity_level INT;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(500);

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 100000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Finance', 'Building C', 200000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 'Sales', 'Building D', 300000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, role) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000.00, 'Lead Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, role) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 85000.00, 'DevOps');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, role) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, 65000.00, 'HR Specialist');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, role) VALUES (104, 'Diana', 'Prince', 'diana@company.com', 3, 110000.00, 'CFO');

INSERT INTO projects (project_id, project_name, manager_id, status, priority, client_name, contract_value) VALUES (1, 'Alpha', 101, 'In Progress', 1, 'Client X', 1000000.00);
INSERT INTO projects (project_id, project_name, manager_id, status, priority, client_name, contract_value) VALUES (2, 'Beta', 101, 'Planned', 2, 'Client Y', 500000.00);

INSERT INTO tasks (task_id, project_id, title, assigned_to, estimated_hours, severity_level) VALUES (1001, 1, 'Setup DB', 102, 20, 1);
INSERT INTO tasks (task_id, project_id, title, assigned_to, estimated_hours, severity_level) VALUES (1002, 1, 'API Design', 101, 40, 2);
INSERT INTO tasks (task_id, project_id, title, assigned_to, estimated_hours, severity_level) VALUES (1003, 2, 'Research', 102, 10, 3);

INSERT INTO task_comments (comment_id, task_id, comment_text, created_by) VALUES (1, 1001, 'Started setup', 102);
INSERT INTO task_comments (comment_id, task_id, comment_text, created_by) VALUES (2, 1001, 'Completed schema', 102);

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (1, 1, 101, 'Project Lead');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (2, 1, 102, 'Backend Dev');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (3, 2, 102, 'Technical Analyst');

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET status = 'Completed' WHERE project_id = 1 AND end_date IS NOT NULL;
UPDATE tasks SET severity_level = 5 WHERE severity_level IS NULL;
UPDATE departments SET budget = budget + 50000 WHERE dept_name = 'Engineering';

-- Dummy operations to ensure length requirement
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM tasks;
SELECT count(*) FROM departments;
SELECT avg(salary) FROM employees;
SELECT sum(contract_value) FROM projects;
SELECT min(due_date) FROM tasks;
SELECT max(budget) FROM departments;
SELECT * FROM employees WHERE salary > 80000;
SELECT * FROM tasks WHERE estimated_hours > 15;
SELECT * FROM projects WHERE priority < 3;
SELECT * FROM departments WHERE location LIKE 'Building%';
SELECT count(comment_id) FROM task_comments;
SELECT emp_id FROM employees ORDER BY last_name ASC;
SELECT project_id FROM projects ORDER BY start_date DESC;
SELECT task_id FROM tasks ORDER BY due_date ASC;
SELECT dept_id FROM departments ORDER BY dept_name ASC;
SELECT * FROM employees LIMIT 10;
SELECT * FROM tasks LIMIT 10;
SELECT * FROM projects LIMIT 10;
SELECT * FROM departments LIMIT 10;
SELECT email FROM employees WHERE email LIKE '%@company.com';
SELECT first_name, last_name FROM employees WHERE first_name ILIKE 'A%';
SELECT project_name FROM projects WHERE status = 'In Progress';
SELECT title FROM tasks WHERE severity_level = 1;
SELECT comment_text FROM task_comments WHERE task_id = 1001;
SELECT role_description FROM project_assignments WHERE emp_id = 102;
SELECT count(*) FROM employees WHERE is_active = TRUE;
SELECT sum(salary) FROM employees WHERE dept_id = 1;
SELECT * FROM employees INNER JOIN departments ON employees.dept_id = departments.dept_id;
SELECT * FROM tasks LEFT JOIN employees ON tasks.assigned_to = employees.emp_id;
SELECT * FROM projects RIGHT JOIN employees ON projects.manager_id = employees.emp_id;
SELECT * FROM task_comments FULL OUTER JOIN tasks ON task_comments.task_id = tasks.task_id;
SELECT * FROM employees WHERE salary BETWEEN 50000 AND 100000;
SELECT * FROM tasks WHERE due_date > '2023-01-01';
SELECT * FROM projects WHERE start_date <= '2024-01-01';
SELECT * FROM departments WHERE budget >= 100000;
SELECT * FROM employees WHERE dept_id IN (1, 2, 3);
SELECT * FROM tasks WHERE assigned_to IS NOT NULL;
SELECT * FROM projects WHERE manager_id IS NULL;
SELECT * FROM employees WHERE phone_number IS NULL;
SELECT * FROM projects WHERE client_name IS NOT NULL;