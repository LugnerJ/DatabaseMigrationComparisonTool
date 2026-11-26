DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hiring_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    estimated_hours INTEGER,
    due_date TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(100),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 100000, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 250000, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 150000, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000, 'Building E');

INSERT INTO employees (department_id, first_name, last_name, email, salary, hiring_date) VALUES (1, 'Alice', 'Smith', 'alice.s@corp.com', 85000, '2020-01-15');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hiring_date) VALUES (1, 'Bob', 'Jones', 'bob.j@corp.com', 75000, '2021-03-22');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hiring_date) VALUES (2, 'Charlie', 'Brown', 'charlie.b@corp.com', 60000, '2019-06-10');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hiring_date) VALUES (3, 'David', 'Miller', 'david.m@corp.com', 70000, '2022-02-01');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hiring_date) VALUES (4, 'Eve', 'Davis', 'eve.d@corp.com', 65000, '2023-01-10');

INSERT INTO projects (name, start_date, end_date, status, priority) VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 'Active', 1);
INSERT INTO projects (name, start_date, end_date, status, priority) VALUES ('Mobile App', '2024-02-01', '2024-08-01', 'Planning', 2);
INSERT INTO projects (name, start_date, end_date, status, priority) VALUES ('Web Redesign', '2024-03-01', '2024-10-01', 'Active', 3);
INSERT INTO projects (name, start_date, end_date, status, priority) VALUES ('Security Audit', '2024-04-01', '2024-06-01', 'Active', 1);
INSERT INTO projects (name, start_date, end_date, status, priority) VALUES ('Data Warehouse', '2024-05-01', '2025-05-01', 'Planning', 2);

INSERT INTO tasks (project_id, title, description, estimated_hours, due_date) VALUES (1, 'Setup AWS', 'Configure VPC and subnets', 40, '2024-02-01');
INSERT INTO tasks (project_id, title, description, estimated_hours, due_date) VALUES (1, 'Data Sync', 'Migrate production database', 120, '2024-05-01');
INSERT INTO tasks (project_id, title, description, estimated_hours, due_date) VALUES (2, 'UX Wireframes', 'Create UI flow', 80, '2024-03-15');
INSERT INTO tasks (project_id, title, description, estimated_hours, due_date) VALUES (3, 'Component Library', 'Build base UI components', 60, '2024-04-15');
INSERT INTO tasks (project_id, title, description, estimated_hours, due_date) VALUES (4, 'Pen Test', 'Full security penetration test', 200, '2024-05-20');

INSERT INTO project_assignments (employee_id, project_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (2, 1, 'DevOps Engineer');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (1, 4, 'Security Lead');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (2, 2, 'Backend Developer');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (4, 3, 'Sales Liaison');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN completed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN hourly_rate INTEGER;
ALTER TABLE employees ALTER COLUMN salary TYPE INTEGER;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE tasks ALTER COLUMN due_date SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Main Office';
ALTER TABLE project_assignments ALTER COLUMN role SET DEFAULT 'Contributor';

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE employee_id = 5;

UPDATE projects SET manager_id = 1 WHERE project_id = 1;
UPDATE projects SET manager_id = 2 WHERE project_id = 2;
UPDATE projects SET manager_id = 2 WHERE project_id = 3;
UPDATE projects SET manager_id = 1 WHERE project_id = 4;
UPDATE projects SET manager_id = 1 WHERE project_id = 5;

UPDATE tasks SET completed = TRUE WHERE task_id = 1;
UPDATE tasks SET completed = FALSE WHERE task_id = 2;
UPDATE tasks SET completed = FALSE WHERE task_id = 3;
UPDATE tasks SET completed = FALSE WHERE task_id = 4;
UPDATE tasks SET completed = FALSE WHERE task_id = 5;

UPDATE departments SET internal_code = 'ENG' WHERE department_id = 1;
UPDATE departments SET internal_code = 'HR' WHERE department_id = 2;
UPDATE departments SET internal_code = 'SLS' WHERE department_id = 3;
UPDATE departments SET internal_code = 'MKT' WHERE department_id = 4;
UPDATE departments SET internal_code = 'FIN' WHERE department_id = 5;

UPDATE project_assignments SET hourly_rate = 100 WHERE assignment_id = 1;
UPDATE project_assignments SET hourly_rate = 80 WHERE assignment_id = 2;
UPDATE project_assignments SET hourly_rate = 90 WHERE assignment_id = 3;
UPDATE project_assignments SET hourly_rate = 75 WHERE assignment_id = 4;
UPDATE project_assignments SET hourly_rate = 70 WHERE assignment_id = 5;

SELECT * FROM employees WHERE salary > 70000;
SELECT * FROM projects WHERE status = 'Active';
SELECT * FROM tasks WHERE completed = FALSE AND estimated_hours > 50;
SELECT * FROM departments WHERE budget > 200000;
SELECT * FROM project_assignments WHERE hourly_rate >= 90;

SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM tasks;
SELECT count(*) FROM departments;
SELECT count(*) FROM project_assignments;

SELECT avg(salary) FROM employees;
SELECT sum(budget) FROM departments;
SELECT min(estimated_hours) FROM tasks;
SELECT max(hourly_rate) FROM project_assignments;
SELECT count(project_id) FROM projects WHERE status = 'Planning';

SELECT e.first_name, e.last_name, d.name FROM employees e JOIN departments d ON e.department_id = d.department_id;
SELECT t.title, p.name FROM tasks t JOIN projects p ON t.project_id = p.project_id;
SELECT e.first_name, p.name FROM employees e JOIN project_assignments pa ON e.employee_id = pa.employee_id JOIN projects p ON pa.project_id = p.project_id;
SELECT d.name, sum(e.salary) FROM departments d JOIN employees e ON d.department_id = e.department_id GROUP BY d.name;
SELECT p.name, count(t.task_id) FROM projects p LEFT JOIN tasks t ON p.project_id = t.project_id GROUP BY p.name;

SELECT first_name FROM employees UNION SELECT name FROM departments;
SELECT name FROM projects WHERE project_id IN (SELECT project_id FROM tasks WHERE estimated_hours > 100);
SELECT name FROM departments WHERE department_id NOT IN (SELECT department_id FROM employees);
SELECT name FROM projects WHERE project_id = ANY (SELECT project_id FROM project_assignments WHERE hourly_rate > 95);
SELECT first_name FROM employees e WHERE EXISTS (SELECT 1 FROM project_assignments pa WHERE pa.employee_id = e.employee_id);

SELECT name, CASE WHEN budget > 200000 THEN 'High' ELSE 'Low' END as budget_tier FROM departments;
SELECT title, CASE WHEN completed THEN 'Done' ELSE 'Pending' END as state FROM tasks;
SELECT first_name, CASE WHEN salary > 80000 THEN 'Executive' ELSE 'Staff' END as role_category FROM employees;
SELECT name, CASE WHEN status = 'Active' THEN 1 ELSE 0 END as is_active FROM projects;
SELECT hourly_rate, CASE WHEN hourly_rate > 85 THEN 'Senior' ELSE 'Junior' END as rate_tier FROM project_assignments;

COMMIT;