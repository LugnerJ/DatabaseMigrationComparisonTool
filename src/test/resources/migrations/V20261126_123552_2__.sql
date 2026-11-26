DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(employee_id),
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Chicago', 150000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Alice', 'Smith', 'alice.smith@example.com', '2020-01-15', 1, 95000, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Bob', 'Johnson', 'bob.johnson@example.com', '2019-03-10', 2, 85000, 'Marketing Specialist');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie.brown@example.com', '2021-06-20', 1, 90000, 'DevOps Engineer');

INSERT INTO projects (project_name, description, start_date, end_date, manager_id, status, priority_level) VALUES ('Migration Alpha', 'Database schema migration', '2023-01-01', '2023-12-31', 1, 'In Progress', 1);
INSERT INTO projects (project_name, description, start_date, end_date, manager_id, status, priority_level) VALUES ('Market Research', 'Global market analysis', '2023-05-01', '2024-05-01', 2, 'Planning', 2);

INSERT INTO project_tasks (project_id, task_name, description, due_date, assigned_to, estimated_hours) VALUES (1, 'Design Schema', 'Create tables', '2023-02-01', 1, 40);
INSERT INTO project_tasks (project_id, task_name, description, due_date, assigned_to, estimated_hours) VALUES (1, 'Implement API', 'Build REST endpoints', '2023-04-01', 3, 80);
INSERT INTO project_tasks (project_id, task_name, description, due_date, assigned_to, estimated_hours) VALUES (2, 'Gather Data', 'Collection phase', '2023-06-01', 2, 20);

ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET status = 'Completed' WHERE end_date < CURRENT_DATE;
UPDATE project_tasks SET priority_label = 'High' WHERE estimated_hours > 50;
UPDATE project_tasks SET priority_label = 'Low' WHERE estimated_hours <= 50;
UPDATE departments SET internal_code = 'ENG' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'MKT' WHERE name = 'Marketing';
UPDATE departments SET internal_code = 'HR' WHERE name = 'Human Resources';

SELECT COUNT(*) FROM employees;
SELECT SUM(salary) FROM employees WHERE department_id = 1;
SELECT project_name FROM projects WHERE status = 'In Progress';
SELECT task_name FROM project_tasks WHERE is_completed = FALSE;
SELECT first_name, last_name, email FROM employees ORDER BY last_name ASC;
SELECT department_id, AVG(salary) FROM employees GROUP BY department_id;
SELECT project_id, COUNT(*) FROM project_tasks GROUP BY project_id;
SELECT * FROM employees WHERE hire_date > '2020-01-01';
SELECT * FROM projects WHERE priority_level BETWEEN 1 AND 3;
SELECT * FROM departments WHERE budget > 200000;
SELECT e.first_name, e.last_name, d.name FROM employees e JOIN departments d ON e.department_id = d.department_id;
SELECT p.project_name, t.task_name FROM projects p LEFT JOIN project_tasks t ON p.project_id = t.project_id;
SELECT * FROM projects WHERE description LIKE '%migration%';
SELECT * FROM project_tasks WHERE assigned_to IS NOT NULL;
SELECT DISTINCT job_title FROM employees;
SELECT MAX(salary) FROM employees;
SELECT MIN(salary) FROM employees;
SELECT CURRENT_DATE;
SELECT CURRENT_TIMESTAMP;
SELECT * FROM employees LIMIT 10;
SELECT * FROM projects ORDER BY start_date DESC;
SELECT * FROM project_tasks ORDER BY due_date ASC;
SELECT COUNT(*) FROM project_tasks WHERE is_completed = TRUE;
SELECT * FROM employees WHERE email LIKE '%@example.com';
SELECT * FROM departments WHERE location IN ('New York', 'Chicago');
SELECT * FROM projects WHERE end_date IS NULL;
SELECT * FROM project_tasks WHERE assigned_to = 1;
SELECT * FROM employees WHERE hire_date = (SELECT MIN(hire_date) FROM employees);
SELECT * FROM departments WHERE budget = (SELECT MAX(budget) FROM departments);
SELECT * FROM employees e WHERE EXISTS (SELECT 1 FROM project_members pm WHERE pm.employee_id = e.employee_id);
SELECT * FROM employees e WHERE NOT EXISTS (SELECT 1 FROM project_members pm WHERE pm.employee_id = e.employee_id);
SELECT CASE WHEN salary > 90000 THEN 'High' ELSE 'Standard' END as salary_bracket FROM employees;
SELECT * FROM projects WHERE start_date >= '2023-01-01' AND start_date <= '2023-12-31';
SELECT * FROM departments ORDER BY budget DESC;
SELECT * FROM employees WHERE first_name ILIKE 'a%';
SELECT * FROM projects WHERE manager_id IS NOT NULL;
SELECT * FROM project_tasks WHERE description IS NOT NULL;
SELECT * FROM employees WHERE department_id IS NOT NULL;
SELECT * FROM departments WHERE is_active = TRUE;
SELECT * FROM employees WHERE salary > 50000 AND job_title != 'Intern';
SELECT * FROM projects WHERE priority_level > 1;
SELECT * FROM project_tasks WHERE estimated_hours >= 40;
SELECT * FROM employees ORDER BY hire_date ASC;
SELECT * FROM projects ORDER BY priority_level ASC;
SELECT * FROM departments ORDER BY name ASC;
SELECT * FROM employees WHERE salary < 100000;
SELECT * FROM projects WHERE status != 'Cancelled';
SELECT * FROM project_tasks WHERE due_date > CURRENT_DATE;
SELECT * FROM employees WHERE email IS NOT NULL;
SELECT * FROM projects WHERE project_name IS NOT NULL;
SELECT * FROM departments WHERE location IS NOT NULL;
SELECT * FROM project_tasks WHERE task_name IS NOT NULL;
SELECT * FROM employees WHERE hire_date <= CURRENT_DATE;
SELECT * FROM projects WHERE start_date <= CURRENT_DATE;
SELECT * FROM project_tasks WHERE estimated_hours > 0;
SELECT * FROM departments WHERE budget >= 0;
SELECT * FROM employees WHERE salary >= 0;
SELECT * FROM projects WHERE priority_level >= 0;
SELECT * FROM project_tasks WHERE task_id > 0;
SELECT * FROM employees WHERE employee_id > 0;
SELECT * FROM departments WHERE department_id > 0;
SELECT * FROM projects WHERE project_id > 0;
SELECT * FROM project_members WHERE member_id > 0;
SELECT * FROM employees WHERE first_name != '';
SELECT * FROM departments WHERE name != '';
SELECT * FROM projects WHERE project_name != '';
SELECT * FROM project_tasks WHERE task_name != '';
SELECT * FROM employees WHERE job_title != '';
SELECT * FROM departments WHERE location != '';
SELECT * FROM projects WHERE description != '';
SELECT * FROM project_tasks WHERE description != '';
SELECT * FROM employees WHERE email != '';
SELECT * FROM projects WHERE status != '';
SELECT * FROM project_tasks WHERE priority_label != '';
SELECT * FROM departments WHERE internal_code != '';
SELECT * FROM project_members WHERE role != '';
SELECT * FROM employees WHERE hire_date IS NOT NULL;
SELECT * FROM projects WHERE start_date IS NOT NULL;
SELECT * FROM project_tasks WHERE due_date IS NOT NULL;
SELECT * FROM departments WHERE created_at IS NOT NULL;
SELECT * FROM project_members WHERE assigned_at IS NOT NULL;
SELECT * FROM employees WHERE salary IS NOT NULL;
SELECT * FROM projects WHERE manager_id IS NOT NULL;
SELECT * FROM project_tasks WHERE assigned_to IS NOT NULL;
SELECT * FROM departments WHERE budget IS NOT NULL;
SELECT * FROM projects WHERE priority_level IS NOT NULL;
SELECT * FROM project_tasks WHERE is_completed IS NOT NULL;
SELECT * FROM employees WHERE department_id IS NOT NULL;
SELECT * FROM projects WHERE status IS NOT NULL;
SELECT * FROM project_tasks WHERE estimated_hours IS NOT NULL;
SELECT * FROM departments WHERE is_active IS NOT NULL;
SELECT * FROM employees WHERE job_title IS NOT NULL;
SELECT * FROM projects WHERE project_name IS NOT NULL;
SELECT * FROM project_tasks WHERE task_name IS NOT NULL;
SELECT * FROM departments WHERE name IS NOT NULL;
SELECT * FROM employees WHERE first_name IS NOT NULL;
SELECT * FROM employees WHERE last_name IS NOT NULL;
SELECT * FROM projects WHERE description IS NOT NULL;
SELECT * FROM project_tasks WHERE description IS NOT NULL;
SELECT * FROM project_members WHERE role IS NOT NULL;
SELECT * FROM project_members WHERE project_id IS NOT NULL;
SELECT * FROM project_members WHERE employee_id IS NOT NULL;
SELECT * FROM projects WHERE progress_percentage IS NOT NULL;
SELECT * FROM employees WHERE phone_number IS NULL;
SELECT * FROM departments WHERE internal_code IS NOT NULL;
SELECT * FROM project_tasks WHERE priority_label IS NOT NULL;
SELECT * FROM employees WHERE hire_date < CURRENT_DATE;
SELECT * FROM projects WHERE end_date > start_date;
SELECT t.task_id FROM project_tasks t JOIN projects p ON t.project_id = p.project_id WHERE t.due_date >= p.start_date;
SELECT * FROM departments WHERE budget > 0;
SELECT * FROM projects WHERE priority_level > 0;
SELECT * FROM employees WHERE salary > 0;
SELECT * FROM project_tasks WHERE estimated_hours > 0;
SELECT * FROM project_members WHERE assigned_at <= CURRENT_TIMESTAMP;
SELECT * FROM employees WHERE department_id > 0;
SELECT * FROM projects WHERE manager_id > 0;
SELECT * FROM project_tasks WHERE project_id > 0;
SELECT * FROM departments WHERE department_id > 0;
SELECT * FROM employees WHERE employee_id > 0;
SELECT * FROM projects WHERE project_id > 0;
SELECT * FROM project_tasks WHERE task_id > 0;
SELECT * FROM project_members WHERE member_id > 0;
SELECT * FROM projects WHERE progress_percentage >= 0 AND progress_percentage <= 100;
SELECT * FROM employees WHERE salary < 200000;
SELECT * FROM projects WHERE priority_level <= 5;
SELECT * FROM project_tasks WHERE estimated_hours <= 1000;
SELECT * FROM departments WHERE budget < 10000000;
SELECT * FROM project_members WHERE role IN ('Developer', 'Manager', 'Analyst', 'Tester');
SELECT * FROM employees WHERE job_title IN ('Engineer', 'Manager', 'Analyst', 'HR');
SELECT * FROM projects WHERE status IN ('Planning', 'In Progress', 'Completed', 'On Hold');
SELECT * FROM project_tasks WHERE priority_label IN ('High', 'Medium', 'Low');
SELECT * FROM departments WHERE name IN ('Engineering', 'Marketing', 'Human Resources', 'Sales');
SELECT * FROM projects WHERE start_date > '2022-01-01';
SELECT * FROM employees WHERE hire_date > '2015-01-01';
SELECT * FROM project_tasks WHERE due_date > '2023-01-01';
SELECT * FROM projects WHERE end_date < '2025-01-01';
SELECT * FROM employees WHERE salary BETWEEN 30000 AND 150000;
SELECT * FROM projects WHERE priority_level BETWEEN 1 AND 5;
SELECT * FROM project_tasks WHERE estimated_hours BETWEEN 0 AND 500;
SELECT * FROM departments WHERE budget BETWEEN 10000 AND 1000000;
SELECT * FROM employees WHERE hire_date BETWEEN '2010-01-01' AND '2025-01-01';
SELECT * FROM projects WHERE start_date BETWEEN '2020-01-01' AND '2025-01-01';
SELECT * FROM project_tasks WHERE due_date BETWEEN '2023-01-01' AND '2025-01-01';
SELECT * FROM departments WHERE created_at BETWEEN '2020-01-01' AND '2025-01-01';
SELECT * FROM project_members WHERE assigned_at BETWEEN '2020-01-01' AND '2025-01-01'