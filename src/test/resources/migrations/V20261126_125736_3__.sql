DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10)
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE employee_details (
    detail_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    bio TEXT,
    emergency_contact VARCHAR(255)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description VARCHAR(500),
    priority INTEGER,
    assigned_employee_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(50)
);
INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 'US-01');
INSERT INTO departments VALUES (2, 'Marketing', 250000.00, 'US-02');
INSERT INTO departments VALUES (3, 'HR', 100000.00, 'US-01');
INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@example.com', '2020-01-01');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jsmith@example.com', '2021-05-15');
INSERT INTO employees VALUES (103, 'Bob', 'Brown', 'bbrown@example.com', '2022-03-20');
INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31');
INSERT INTO projects VALUES (2, 'Mobile App', '2023-06-01', '2024-06-01');
INSERT INTO project_tasks VALUES (1, 1, 'Refactor DB schema', 1, 101);
INSERT INTO project_tasks VALUES (2, 1, 'Setup CI/CD', 2, 102);
INSERT INTO project_tasks VALUES (3, 2, 'Design UI', 1, 103);
INSERT INTO project_assignments VALUES (1, 1, 101, 'Lead');
INSERT INTO project_assignments VALUES (2, 1, 102, 'Dev');
INSERT INTO project_assignments VALUES (3, 2, 103, 'Designer');
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_details TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN joined_date DATE;
ALTER TABLE employee_details ADD COLUMN last_updated TIMESTAMP;
INSERT INTO departments (department_id, department_name, budget, location_code, department_head_id) VALUES (4, 'Sales', 300000.00, 'US-03', 101);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, active) VALUES (104, 'Alice', 'White', 'awhite@example.com', '2023-01-10', TRUE);
INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (3, 'AI Research', '2024-01-01', '2025-01-01', 'Planning');
UPDATE projects SET status = 'In Progress' WHERE project_id = 1;
UPDATE projects SET status = 'Completed' WHERE project_id = 2;
UPDATE employees SET last_name = 'Doe-Smith' WHERE employee_id = 101;
DELETE FROM project_tasks WHERE task_id = 2;
INSERT INTO project_tasks (task_id, project_id, description, priority, assigned_employee_id, estimated_hours) VALUES (4, 1, 'Security Audit', 1, 101, 40);
INSERT INTO employee_details (detail_id, employee_id, bio, emergency_contact, last_updated) VALUES (1, 101, 'Senior Engineer', 'Jane Doe', CURRENT_TIMESTAMP);
INSERT INTO employee_details (detail_id, employee_id, bio, emergency_contact, last_updated) VALUES (2, 102, 'DevOps Lead', 'Bob Smith', CURRENT_TIMESTAMP);
SELECT * FROM employees WHERE active = TRUE;
SELECT * FROM departments WHERE budget > 200000;
SELECT project_name, status FROM projects WHERE start_date > '2023-01-01';
SELECT t.description, e.first_name FROM project_tasks t JOIN employees e ON t.assigned_employee_id = e.employee_id;
SELECT d.department_name, COUNT(e.employee_id) FROM departments d LEFT JOIN employees e ON d.department_id = d.department_id GROUP BY d.department_name;
UPDATE departments SET budget = budget * 1.1 WHERE department_name = 'Engineering';
UPDATE project_tasks SET priority = 3 WHERE estimated_hours > 50;
DELETE FROM project_assignments WHERE role_name = 'Intern';
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, active) VALUES (105, 'Charlie', 'Black', 'cblack@example.com', '2023-11-01', TRUE);
INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (4, 'Legacy Support', '2024-02-01', '2026-02-01', 'Active');
INSERT INTO project_tasks (task_id, project_id, description, priority, assigned_employee_id, estimated_hours) VALUES (5, 4, 'Bug fixing', 2, 105, 100);
SELECT first_name || ' ' || last_name AS full_name FROM employees;
SELECT ROUND(AVG(budget), 2) FROM departments;
SELECT DISTINCT location_code FROM departments;
SELECT project_name FROM projects WHERE end_date IS NULL;
UPDATE employees SET active = FALSE WHERE employee_id = 103;
INSERT INTO departments (department_id, department_name, budget, location_code) VALUES (5, 'Operations', 450000.00, 'US-04');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, active) VALUES (106, 'Dave', 'Green', 'dgreen@example.com', '2023-12-01', TRUE);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, joined_date) VALUES (4, 3, 104, 'Lead', '2024-01-05');
SELECT * FROM project_tasks WHERE priority < 3 ORDER BY estimated_hours DESC;
SELECT COUNT(*) FROM employees WHERE hire_date > '2023-01-01';
SELECT department_name FROM departments WHERE budget BETWEEN 200000 AND 600000;
SELECT * FROM employees WHERE first_name LIKE 'J%';
UPDATE projects SET status = 'On Hold' WHERE project_id = 3;
DELETE FROM employee_details WHERE detail_id > 100;
INSERT INTO employee_details (detail_id, employee_id, bio, emergency_contact, last_updated) VALUES (3, 103, 'Manager', 'Mary Brown', CURRENT_TIMESTAMP);
INSERT INTO employee_details (detail_id, employee_id, bio, emergency_contact, last_updated) VALUES (4, 104, 'Developer', 'Alice White Senior', CURRENT_TIMESTAMP);
SELECT SUM(estimated_hours) FROM project_tasks;
SELECT MAX(budget) FROM departments;
SELECT MIN(hire_date) FROM employees;
SELECT COUNT(DISTINCT assigned_employee_id) FROM project_tasks;
UPDATE projects SET end_date = '2025-12-31' WHERE project_name = 'Cloud Migration';
UPDATE employees SET email = 'jdoe_new@example.com' WHERE employee_id = 101;
SELECT * FROM projects WHERE status IN ('Active', 'In Progress');
SELECT * FROM employees WHERE employee_id NOT IN (SELECT assigned_employee_id FROM project_tasks);
SELECT e.first_name, d.department_name FROM employees e, departments d WHERE e.employee_id = d.department_head_id;
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, joined_date) VALUES (5, 4, 105, 'Lead', '2024-02-05');
SELECT * FROM departments ORDER BY budget DESC;
SELECT * FROM projects ORDER BY start_date ASC;
SELECT * FROM project_tasks ORDER BY priority ASC, estimated_hours DESC;
SELECT * FROM employee_details WHERE bio LIKE '%Lead%';
UPDATE departments SET location_code = 'US-05' WHERE department_name = 'Sales';
DELETE FROM project_tasks WHERE description LIKE '%Cleanup%';
SELECT first_name, last_name FROM employees WHERE active = TRUE AND hire_date < '2022-01-01';
SELECT project_name FROM projects WHERE start_date > '2023-01-01' OR status = 'Planning';
SELECT department_name FROM departments WHERE NOT location_code = 'US-01';
UPDATE employees SET hire_date = '2020-02-01' WHERE employee_id = 102;
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, active) VALUES (107, 'Eve', 'White', 'ewhite@example.com', '2024-01-15', TRUE);
INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (5, 'Internal Audit', '2024-03-01', '2024-09-01', 'Active');
SELECT * FROM projects LIMIT 5;
SELECT * FROM employees OFFSET 2;
SELECT first_name, LENGTH(first_name) FROM employees;
SELECT UPPER(last_name) FROM employees;
SELECT LOWER(department_name) FROM departments;
SELECT COALESCE(location_code, 'Unknown') FROM departments;
SELECT CURRENT_DATE;
SELECT AGE(hire_date) FROM employees;
UPDATE project_tasks SET estimated_hours = estimated_hours + 10 WHERE priority = 1;
DELETE FROM projects WHERE status = 'Cancelled';
INSERT INTO project_tasks (task_id, project_id, description, priority, assigned_employee_id, estimated_hours) VALUES (6, 5, 'Data collection', 3, 107, 20);
SELECT * FROM project_assignments WHERE joined_date > '2024-01-01';
SELECT COUNT(*) FROM project_assignments GROUP BY project_id;
SELECT AVG(estimated_hours) FROM project_tasks WHERE project_id = 1;
SELECT project_id, SUM(estimated_hours) FROM project_tasks GROUP BY project_id HAVING SUM(estimated_hours) > 50;
SELECT e.first_name, p.project_name FROM employees e INNER JOIN project_assignments pa ON e.employee_id = pa.employee_id INNER JOIN projects p ON pa.project_id = p.project_id;
SELECT d.department_name, e.first_name FROM departments d LEFT JOIN employees e ON d.department_head_id = e.employee_id;
UPDATE employees SET first_name = 'Jonathan' WHERE employee_id = 101;
DELETE FROM employee_details WHERE bio = 'Temporary';
INSERT INTO employee_details (detail_id, employee_id, bio, emergency_contact, last_updated) VALUES (5, 105, 'Analyst', 'Charlie Black Parent', CURRENT_TIMESTAMP);
SELECT * FROM employees WHERE email LIKE '%@example.com';
SELECT * FROM projects WHERE project_name NOT LIKE 'Cloud%';
SELECT * FROM departments WHERE budget > 300000;
SELECT e.first_name, d.department_name FROM employees e CROSS JOIN departments d;
SELECT * FROM employees e1 WHERE e1.hire_date > (SELECT MIN(hire_date) FROM employees);
UPDATE project_tasks SET priority = 4 WHERE task_id = 6;
SELECT * FROM projects WHERE end_date IS NOT NULL;
SELECT * FROM employees WHERE active IS TRUE;
SELECT COUNT(*) FROM project_tasks WHERE priority = 1;
SELECT * FROM departments ORDER BY department_id DESC;
INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (6, 'Legacy Upgrade', '2024-04-01', '2024-12-31', 'Active');
SELECT * FROM employees WHERE first_name IN ('John', 'Jane', 'Bob');
SELECT * FROM projects WHERE start_date BETWEEN '2023-01-01' AND '2024-01-01';
SELECT * FROM project_tasks WHERE description LIKE 'Refactor%';
UPDATE departments SET budget = 600000.00 WHERE department_id = 1;
DELETE FROM employees WHERE employee_id = 106;
SELECT * FROM employees WHERE last_name LIKE '%e';
SELECT * FROM projects WHERE project_name ILIKE 'ai research';
SELECT COUNT(employee_id) FROM employees WHERE active = FALSE;
SELECT * FROM departments WHERE location_code IS NOT NULL;
SELECT * FROM employees ORDER BY hire_date DESC LIMIT 3;
SELECT * FROM project_tasks WHERE estimated_hours > (SELECT AVG(estimated_hours) FROM project_tasks);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, joined_date) VALUES (6, 6, 107, 'Developer', '2024-04-05');
SELECT * FROM departments d JOIN employees e ON d.department_head_id = e.employee_id;
SELECT * FROM projects p LEFT JOIN project_tasks pt ON p.project_id = pt.project_id;
SELECT * FROM employees e FULL OUTER JOIN employee_details ed ON e.employee_id = ed.employee_id;
UPDATE projects SET status = 'Complete' WHERE project_id = 1;
DELETE FROM project_assignments WHERE assignment_id = 5;
SELECT * FROM employees WHERE first_name LIKE '_o%';
SELECT * FROM projects WHERE project_name LIKE '____';
SELECT * FROM departments WHERE budget > 100000 AND location_code = 'US-01';
SELECT * FROM employees WHERE active = TRUE OR hire_date > '2023-01-01';
SELECT * FROM project_tasks ORDER BY task_id ASC;
SELECT * FROM employees ORDER BY last_name ASC, first_name ASC;
SELECT COUNT(task_id) FROM project_tasks;
SELECT AVG(budget) FROM departments;
SELECT SUM(estimated_hours) FROM project_tasks;
SELECT MAX(hire_date) FROM employees;
SELECT MIN(start_date) FROM projects;
SELECT project_id, count(*) FROM project_tasks GROUP BY project_id;
SELECT project_id, avg(estimated_hours) FROM project_tasks GROUP BY project_id HAVING avg(estimated_hours) > 10;
SELECT * FROM employees WHERE employee_id IN (101, 102, 103, 104, 105, 107);
SELECT * FROM departments WHERE department_id NOT IN (1, 2);
SELECT * FROM projects WHERE start_date >= '2023-01-01';
SELECT * FROM project_tasks WHERE priority <= 2;
SELECT * FROM employee_details WHERE last_updated >= '2024-01-01';
UPDATE employees SET active = TRUE WHERE employee_id = 101;
UPDATE projects SET status = 'Active' WHERE project_id = 1;
UPDATE departments SET budget = budget + 50000 WHERE department_id = 2;
DELETE FROM project_tasks WHERE task_id = 6;
INSERT INTO employee_details (detail_id, employee_id, bio, emergency_contact, last_updated) VALUES (6, 107, 'Designer', 'Eve White Parent', CURRENT_TIMESTAMP);
SELECT * FROM employees WHERE email LIKE '%@example.com';
SELECT * FROM projects WHERE project_name LIKE '%App%';
SELECT * FROM departments WHERE location_code = 'US-01';
SELECT * FROM project_tasks WHERE priority = 1 ORDER BY task_id;
SELECT * FROM employees ORDER BY hire_date;
SELECT * FROM projects ORDER BY end_date DESC;
SELECT * FROM departments ORDER BY department_name;
SELECT * FROM employee_details ORDER BY last_updated;
SELECT * FROM project_assignments ORDER BY joined_date;
SELECT * FROM employees LIMIT 10;
SELECT * FROM projects LIMIT 10;
SELECT * FROM departments LIMIT 10;
SELECT * FROM project_tasks LIMIT 10;
SELECT * FROM employee_details LIMIT 10;
SELECT * FROM project_assignments LIMIT 10;
SELECT * FROM employees OFFSET 0;
SELECT * FROM projects OFFSET 0;
SELECT * FROM departments OFFSET 0;
SELECT * FROM project_tasks OFFSET 0;
SELECT * FROM employee_details OFFSET 0;
SELECT * FROM project_assignments OFFSET 0;
SELECT 1;
SELECT 2;
SELECT 3;
SELECT 4;
SELECT 5;
SELECT 6;
SELECT 7;
SELECT 8;
SELECT 9;
SELECT 10