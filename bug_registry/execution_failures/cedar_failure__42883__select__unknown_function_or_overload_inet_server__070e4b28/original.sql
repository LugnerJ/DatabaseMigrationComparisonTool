DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS work_logs;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget_code INTEGER,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary NUMERIC(15, 2),
    hire_date DATE,
    years_of_service INTEGER,
    performance_score INTEGER
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    department_id INTEGER,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    estimated_hours INTEGER,
    status VARCHAR(50)
);
CREATE TABLE work_logs (
    log_id INTEGER PRIMARY KEY,
    employee_id INTEGER,
    project_id INTEGER,
    task_description TEXT,
    hours_worked NUMERIC(10, 2),
    log_date DATE,
    verified BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER,
    project_id INTEGER,
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON work_logs TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT manager_role TO analyst_user;
INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 1001, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 1002, CURRENT_TIMESTAMP, TRUE);
INSERT INTO employees VALUES (101, 1, 'John', 'Doe', 'john.doe@corp.com', 85000.00, '2020-01-15', 4, 95);
INSERT INTO employees VALUES (102, 1, 'Jane', 'Smith', 'jane.smith@corp.com', 92000.00, '2019-03-22', 5, 98);
INSERT INTO employees VALUES (103, 2, 'Alice', 'Brown', 'alice.brown@corp.com', 70000.00, '2021-06-01', 3, 88);
INSERT INTO projects VALUES (500, 1, 'Cloud Migration', '2023-01-01', '2023-12-31', 2000, 'In Progress');
INSERT INTO projects VALUES (501, 1, 'Data Warehouse', '2023-02-01', '2024-01-01', 1500, 'Planning');
INSERT INTO work_logs VALUES (1000, 101, 500, 'API integration', 8.5, '2023-05-10', TRUE);
INSERT INTO work_logs VALUES (1001, 102, 500, 'Infrastructure setup', 7.0, '2023-05-10', TRUE);
INSERT INTO project_assignments VALUES (1, 101, 500, 'Backend Lead', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (2, 102, 500, 'DevOps Lead', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (3, 103, 501, 'Resource Manager', CURRENT_TIMESTAMP);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(18, 2);
ALTER TABLE work_logs ADD COLUMN overtime_hours NUMERIC(10, 2);
ALTER TABLE work_logs ADD COLUMN approved_by VARCHAR(255);
ALTER TABLE work_logs ADD COLUMN location_code INTEGER;
ALTER TABLE departments ADD COLUMN internal_mail_index VARCHAR(10);
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary_role BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN note TEXT;
UPDATE employees SET middle_name = 'Middle' WHERE employee_id = 101;
UPDATE projects SET priority_level = 1 WHERE project_id = 500;
UPDATE work_logs SET overtime_hours = 0.0 WHERE log_id = 1000;
UPDATE departments SET internal_mail_index = 'A1' WHERE department_id = 1;
UPDATE project_assignments SET is_primary_role = TRUE WHERE assignment_id = 1;
DELETE FROM work_logs WHERE hours_worked < 0;
DELETE FROM project_assignments WHERE allocation_percentage = 0;
INSERT INTO work_logs (log_id, employee_id, project_id, task_description, hours_worked, log_date, verified, overtime_hours, approved_by, location_code) 
VALUES (2000, 103, 501, 'Admin overhead', 2.0, '2023-05-11', FALSE, 0.0, 'Manager', 10);
INSERT INTO projects (project_id, department_id, project_name, start_date, end_date, estimated_hours, status, priority_level, client_name, budget_estimate)
VALUES (502, 2, 'Policy Update', '2023-06-01', '2023-07-01', 100, 'Draft', 3, 'Internal', 5000.00);
SELECT * FROM employees WHERE salary > 80000;
SELECT * FROM projects WHERE status = 'In Progress';
SELECT * FROM work_logs WHERE verified = TRUE;
SELECT d.name, e.first_name, e.last_name FROM departments d JOIN employees e ON d.department_id = e.department_id;
SELECT p.project_name, pa.role_description FROM projects p JOIN project_assignments pa ON p.project_id = pa.project_id;
SELECT * FROM employees WHERE hire_date > '2020-01-01';
SELECT * FROM work_logs ORDER BY log_date DESC;
SELECT * FROM departments WHERE budget_code > 1000;
SELECT count(*) FROM employees;
SELECT sum(salary) FROM employees;
SELECT avg(estimated_hours) FROM projects;
SELECT max(hours_worked) FROM work_logs;
SELECT min(hire_date) FROM employees;
SELECT * FROM employees WHERE performance_score > 90;
SELECT * FROM projects WHERE budget_estimate < 10000;
SELECT * FROM work_logs WHERE approved_by IS NOT NULL;
SELECT * FROM departments WHERE location LIKE 'Building%';
SELECT * FROM project_assignments WHERE note IS NOT NULL;
SELECT e.first_name, e.last_name, w.task_description FROM employees e LEFT JOIN work_logs w ON e.employee_id = w.employee_id;
SELECT d.name, p.project_name FROM departments d RIGHT JOIN projects p ON d.department_id = p.department_id;
SELECT * FROM employees WHERE employee_id IN (SELECT employee_id FROM project_assignments);
SELECT * FROM projects WHERE project_id NOT IN (SELECT project_id FROM project_assignments);
SELECT * FROM employees WHERE email LIKE '%corp.com';
SELECT * FROM projects WHERE start_date BETWEEN '2023-01-01' AND '2023-06-01';
SELECT * FROM work_logs WHERE log_date = CURRENT_DATE;
SELECT * FROM employees WHERE salary IS NOT NULL;
SELECT department_id, count(*) FROM employees GROUP BY department_id;
SELECT project_id, sum(hours_worked) FROM work_logs GROUP BY project_id;
SELECT department_id, avg(salary) FROM employees GROUP BY department_id;
SELECT status, count(*) FROM projects GROUP BY status;
SELECT department_id, max(budget_code) FROM departments GROUP BY department_id;
SELECT employee_id, count(*) FROM work_logs GROUP BY employee_id HAVING count(*) > 1;
SELECT project_id, sum(hours_worked) FROM work_logs GROUP BY project_id HAVING sum(hours_worked) > 10;
SELECT department_id, avg(salary) FROM employees GROUP BY department_id HAVING avg(salary) > 75000;
SELECT status, count(*) FROM projects GROUP BY status HAVING count(*) >= 1;
SELECT employee_id, min(log_date) FROM work_logs GROUP BY employee_id HAVING min(log_date) < '2023-06-01';
SELECT * FROM employees LIMIT 10;
SELECT * FROM projects OFFSET 1;
SELECT DISTINCT status FROM projects;
SELECT DISTINCT department_id FROM employees;
SELECT DISTINCT location FROM departments;
SELECT DISTINCT role_description FROM project_assignments;
SELECT DISTINCT approved_by FROM work_logs;
SELECT CASE WHEN salary > 80000 THEN 'High' ELSE 'Standard' END AS salary_category FROM employees;
SELECT CASE WHEN status = 'In Progress' THEN 'Active' ELSE 'Inactive' END AS status_category FROM projects;
SELECT CASE WHEN verified = TRUE THEN 'Done' ELSE 'Pending' END AS log_status FROM work_logs;
SELECT CASE WHEN performance_score >= 95 THEN 'Exceeds' WHEN performance_score >= 80 THEN 'Meets' ELSE 'Needs Improvement' END AS rating FROM employees;
SELECT CASE WHEN budget_estimate > 10000 THEN 'Large' ELSE 'Small' END AS project_size FROM projects;
SELECT e.first_name || ' ' || e.last_name AS full_name FROM employees e;
SELECT upper(name) FROM departments;
SELECT lower(email) FROM employees;
SELECT length(task_description) FROM work_logs;
SELECT extract(year from hire_date) FROM employees;
SELECT now();
SELECT current_user;
SELECT version();
SELECT user;
SELECT session_user;
SELECT current_database();
SELECT current_schema();
SELECT inet_server_addr();
SELECT pg_sleep(0.01);
SELECT current_setting('datestyle');
SELECT count(employee_id) AS total_staff FROM employees;
SELECT count(project_id) AS total_projects FROM projects;
SELECT count(log_id) AS total_logs FROM work_logs;
SELECT count(assignment_id) AS total_assignments FROM project_assignments;
SELECT count(department_id) AS total_depts FROM departments;
SELECT * FROM employees WHERE middle_name IS NULL;
SELECT * FROM projects WHERE client_name IS NOT NULL;
SELECT * FROM work_logs WHERE overtime_hours > 0;
SELECT * FROM departments WHERE parent_department_id IS NULL;
SELECT * FROM project_assignments WHERE is_primary_role = TRUE;
SELECT * FROM employees ORDER BY salary DESC;
SELECT * FROM projects ORDER BY estimated_hours ASC;
SELECT * FROM work_logs ORDER BY hours_worked DESC;
SELECT * FROM departments ORDER BY name ASC;
SELECT * FROM project_assignments ORDER BY assigned_at DESC;
SELECT * FROM employees WHERE email ILIKE 'J%';
SELECT * FROM projects WHERE project_name ILIKE '%cloud%';
SELECT * FROM work_logs WHERE task_description ILIKE '%api%';
SELECT * FROM departments WHERE location ILIKE '%building%';
SELECT * FROM project_assignments WHERE role_description ILIKE '%lead%';
SELECT e.first_name, d.name FROM employees e INNER JOIN departments d ON e.department_id = d.department_id;
SELECT p.project_name, w.task_description FROM projects p INNER JOIN work_logs w ON p.project_id = w.project_id;
SELECT e.first_name, pa.role_description FROM employees e INNER JOIN project_assignments pa ON e.employee_id = pa.employee_id;
SELECT d.name, p.project_name FROM departments d INNER JOIN projects p ON d.department_id = p.department_id;
SELECT w.task_description, e.last_name FROM work_logs w INNER JOIN employees e ON w.employee_id = e.employee_id;
SELECT count(*) FROM employees WHERE performance_score > 90 AND salary > 50000;
SELECT count(*) FROM projects WHERE status = 'Planning' OR status = 'Draft';
SELECT count(*) FROM work_logs WHERE verified = TRUE AND hours_worked > 5.0;
SELECT count(*) FROM departments WHERE location = 'Building A' AND is_active = TRUE;
SELECT count(*) FROM project_assignments WHERE is_primary_role = TRUE AND allocation_percentage > 50;
SELECT now() AS migration_execution_time;