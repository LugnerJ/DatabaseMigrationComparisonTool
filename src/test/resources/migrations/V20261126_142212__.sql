DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_manager;
CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);
CREATE TABLE employee_profiles (
    profile_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    bio TEXT,
    skills TEXT[],
    last_login TIMESTAMP
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100),
    location_code VARCHAR(5),
    budget NUMERIC(18, 2)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assignment VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id),
    deadline DATE
);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_profiles TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO application_manager;
INSERT INTO departments (dept_name, location_code, budget) VALUES ('Engineering', 'NYC01', 5000000.00);
INSERT INTO departments (dept_name, location_code, budget) VALUES ('Human Resources', 'NYC02', 1200000.00);
INSERT INTO departments (dept_name, location_code, budget) VALUES ('Marketing', 'LA01', 3000000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) 
VALUES (101, 'John', 'Doe', 'jdoe@corp.com', '2020-01-15', 85000.00, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) 
VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', '2021-03-22', 92000.00, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) 
VALUES (103, 'Alice', 'Brown', 'abrown@corp.com', '2019-07-10', 78000.00, 'MKT');
INSERT INTO projects (project_name, start_date, end_date, dept_id, status) 
VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO projects (project_name, start_date, end_date, dept_id, status) 
VALUES ('Brand Overhaul', '2023-06-01', '2024-06-01', 3, 'Planning');
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to, deadline) 
VALUES (1, 'Setup Terraform modules', 1, 101, '2023-03-01');
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to, deadline) 
VALUES (1, 'Migrate RDS instances', 2, 102, '2023-05-01');
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to, deadline) 
VALUES (2, 'Design new logo', 1, 103, '2023-08-01');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_phone_ext VARCHAR(10);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE departments ALTER COLUMN dept_name SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(250);
ALTER TABLE project_tasks ALTER COLUMN task_description SET DATA TYPE VARCHAR(500);
ALTER TABLE employee_profiles ALTER COLUMN bio SET DATA TYPE VARCHAR(2000);
ALTER TABLE employees ALTER COLUMN email SET DATA TYPE VARCHAR(300);
ALTER TABLE project_members ALTER COLUMN role_assignment SET DATA TYPE VARCHAR(100);
ALTER TABLE departments ALTER COLUMN location_code SET DATA TYPE VARCHAR(10);
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(20, 2);
ALTER TABLE departments ALTER COLUMN budget TYPE NUMERIC(20, 2);
UPDATE employees SET salary = salary * 1.05 WHERE department_code = 'ENG';
UPDATE projects SET status = 'Completed' WHERE end_date < CURRENT_DATE;
UPDATE departments SET budget = budget + 100000.00 WHERE dept_name = 'Engineering';
DELETE FROM project_tasks WHERE priority = 5;
DELETE FROM project_members WHERE role_assignment = 'Observer';
VACUUM ANALYZE employees;
VACUUM ANALYZE projects;
VACUUM ANALYZE departments;
SELECT COUNT(*) FROM employees;
SELECT SUM(salary) FROM employees;
SELECT AVG(budget) FROM departments;
SELECT * FROM projects WHERE status = 'In Progress';
SELECT * FROM employee_profiles WHERE last_login > '2023-01-01';
SELECT * FROM project_tasks ORDER BY deadline ASC;
SELECT first_name, last_name, email FROM employees WHERE is_active = TRUE;
SELECT dept_name, budget FROM departments WHERE budget > 1000000;
SELECT project_name, start_date FROM projects ORDER BY start_date DESC;
SELECT * FROM employees JOIN departments ON employees.department_code::text = departments.dept_name;
SELECT * FROM projects LEFT JOIN project_tasks ON projects.project_id = project_tasks.project_id;
SELECT * FROM employees WHERE email LIKE '%@corp.com';
SELECT * FROM departments WHERE location_code LIKE 'NYC%';
SELECT * FROM project_tasks WHERE task_description ILIKE '%migrate%';
SELECT COALESCE(middle_name, 'N/A') FROM employees;
SELECT NULLIF(location_code, 'TBD') FROM departments;
SELECT CASE WHEN salary > 80000 THEN 'High' ELSE 'Standard' END AS salary_tier FROM employees;
SELECT CURRENT_DATE;
SELECT CURRENT_TIMESTAMP;
SELECT EXTRACT(YEAR FROM hire_date) FROM employees;
SELECT AGE(hire_date) FROM employees;
SELECT 1;