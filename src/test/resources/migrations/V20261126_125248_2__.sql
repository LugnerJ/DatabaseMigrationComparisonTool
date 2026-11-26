DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app_user;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    manager_id INT
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INT,
    dept_id INT REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INT REFERENCES departments(dept_id),
    priority INT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(emp_id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    assigned_to INT REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    description TEXT
);
GRANT SELECT, INSERT, UPDATE ON departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app_user;
INSERT INTO departments (name, location, budget, manager_id) VALUES ('Engineering', 'Building A', 500000.00, 1);
INSERT INTO departments (name, location, budget, manager_id) VALUES ('Sales', 'Building B', 250000.00, 2);
INSERT INTO departments (name, location, budget, manager_id) VALUES ('HR', 'Building A', 100000.00, 3);
INSERT INTO employees (first_name, last_name, email, salary, dept_id, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000, 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, salary, dept_id, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 92000, 1, 'Tech Lead');
INSERT INTO employees (first_name, last_name, email, salary, dept_id, job_title) VALUES ('Alice', 'Brown', 'alice.b@corp.com', 60000, 2, 'Account Manager');
INSERT INTO projects (project_name, start_date, end_date, status, department_id, priority) VALUES ('Cloud Migration', '2023-01-01', '2024-12-31', 'In Progress', 1, 1);
INSERT INTO projects (project_name, start_date, end_date, status, department_id, priority) VALUES ('Mobile App Redesign', '2023-06-01', '2023-12-31', 'Planning', 1, 2);
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Backend Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Architect');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, description) VALUES (1, 'Setup CI/CD', 1, '2023-05-01', 40, 'Configure Jenkins');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, description) VALUES (1, 'Database Schema Update', 2, '2023-06-01', 20, 'Add new indexes');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, description) VALUES (2, 'Design Mockups', 1, '2023-07-01', 15, 'Create Figma files');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, description) VALUES (2, 'API Integration', 2, '2023-08-01', 60, 'Connect front to back');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, description) VALUES (1, 'Security Review', 1, '2023-09-01', 10, 'Pentest audit');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, description) VALUES (2, 'QA Testing', 2, '2023-10-01', 30, 'Manual testing');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, description) VALUES (1, 'Deploy to Staging', 1, '2023-11-01', 5, 'Final environment deploy');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20) DEFAULT 'Normal';
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 3;
UPDATE projects SET budget_approved = TRUE WHERE project_id = 1;
UPDATE departments SET description = 'All software development activities' WHERE dept_id = 1;
UPDATE departments SET description = 'Revenue generation and customer success' WHERE dept_id = 2;
UPDATE departments SET description = 'Internal hiring and employee relations' WHERE dept_id = 3;
UPDATE project_tasks SET priority_level = 'High' WHERE estimated_hours > 50;
UPDATE project_tasks SET priority_level = 'Low' WHERE estimated_hours < 10;
SELECT * FROM employees WHERE salary > 70000;
SELECT * FROM projects WHERE status = 'In Progress';
SELECT * FROM project_tasks WHERE completed = FALSE;
SELECT * FROM departments ORDER BY name ASC;
SELECT count(*), dept_id FROM employees GROUP BY dept_id;
SELECT SUM(salary) FROM employees;
SELECT AVG(salary) FROM employees;
SELECT MIN(budget) FROM departments;
SELECT MAX(budget) FROM departments;
SELECT * FROM employees JOIN departments ON employees.dept_id = departments.dept_id;
SELECT * FROM projects p LEFT JOIN project_tasks pt ON p.project_id = pt.project_id;
SELECT * FROM projects RIGHT JOIN departments ON projects.department_id = departments.dept_id;
SELECT * FROM employees e INNER JOIN project_members pm ON e.emp_id = pm.employee_id;
SELECT * FROM project_tasks WHERE due_date < CURRENT_DATE AND completed = FALSE;
SELECT * FROM employees WHERE email LIKE '%@corp.com';
SELECT project_name, status FROM projects WHERE status IN ('Planning', 'In Progress');
SELECT * FROM project_tasks ORDER BY due_date DESC LIMIT 5;
SELECT * FROM employees OFFSET 1 LIMIT 2;
SELECT * FROM departments WHERE location = 'Building A' AND budget > 200000;
SELECT * FROM projects WHERE project_name ILIKE 'cloud%';
SELECT * FROM employees WHERE hire_date BETWEEN '2023-01-01' AND '2023-12-31';
SELECT DISTINCT job_title FROM employees;
SELECT UPPER(first_name), LOWER(last_name) FROM employees;
SELECT task_name, (estimated_hours - actual_hours) AS difference FROM project_tasks;
SELECT CONCAT(first_name, ' ', last_name) AS full_name FROM employees;
SELECT * FROM employees WHERE dept_id IS NOT NULL;
SELECT * FROM projects WHERE end_date IS NULL;
SELECT * FROM departments WHERE budget / 2 > 100000;
SELECT * FROM employees WHERE salary > (SELECT AVG(salary) FROM employees);
SELECT * FROM projects WHERE department_id IN (SELECT dept_id FROM departments WHERE location = 'Building A');
SELECT * FROM employees e WHERE EXISTS (SELECT 1 FROM project_members pm WHERE pm.employee_id = e.emp_id);
SELECT * FROM (SELECT * FROM employees) AS subquery;
CREATE TABLE audit_logs (log_id SERIAL PRIMARY KEY, action TEXT, log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
INSERT INTO audit_logs (action) VALUES ('System initialized');
INSERT INTO audit_logs (action) VALUES ('Tables created');
INSERT INTO audit_logs (action) VALUES ('Users granted permissions');
INSERT INTO audit_logs (action) VALUES ('Initial data seeded');
INSERT INTO audit_logs (action) VALUES ('Schema migrations performed');
SELECT * FROM audit_logs;