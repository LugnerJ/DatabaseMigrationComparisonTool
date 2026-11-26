DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS analyst_user;
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    salary INT,
    hire_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(emp_id),
    title VARCHAR(200),
    priority INT,
    description TEXT
);
CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    change_description TEXT,
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_performance (
    perf_id SERIAL PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    review_date DATE,
    rating INT,
    comments TEXT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    project_id INT REFERENCES projects(project_id),
    role_name VARCHAR(50),
    assigned_date DATE
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO dev_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 5000000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 1000000, 'Building B');
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 95000);
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', 105000);
INSERT INTO projects (project_name, start_date, status) VALUES ('Cloud Migration', '2023-01-01', 'Active');
INSERT INTO projects (project_name, start_date, status) VALUES ('Mobile App', '2023-06-01', 'Planning');
INSERT INTO tasks (project_id, assigned_to, title, priority, description) VALUES (1, 1, 'Set up AWS', 1, 'Configure VPC and EC2');
INSERT INTO tasks (project_id, assigned_to, title, priority, description) VALUES (1, 2, 'Database Setup', 1, 'Install PostgreSQL cluster');
INSERT INTO task_history (task_id, change_description) VALUES (1, 'Task created');
INSERT INTO task_history (task_id, change_description) VALUES (2, 'Task created');
INSERT INTO employee_performance (emp_id, review_date, rating, comments) VALUES (1, '2023-12-01', 5, 'Excellent performance');
INSERT INTO project_assignments (emp_id, project_id, role_name, assigned_date) VALUES (1, 1, 'Lead Developer', '2023-01-05');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN department_id INT REFERENCES departments(dept_id);
ALTER TABLE projects ADD COLUMN manager_id INT REFERENCES employees(emp_id);
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE tasks ADD COLUMN complexity_level INT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employee_performance ADD COLUMN reviewer_id INT REFERENCES employees(emp_id);
ALTER TABLE project_assignments ADD COLUMN is_primary_project BOOLEAN;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(100);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE employee_performance ALTER COLUMN rating SET DEFAULT 3;
ALTER TABLE project_assignments ALTER COLUMN is_primary_project SET DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Sales', 2000000, 'Building C', 'SLS');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Marketing', 1500000, 'Building C', 'MKT');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, phone_number) VALUES (2, 'Alice', 'Brown', 'alice@corp.com', 80000, '555-0101');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, phone_number) VALUES (3, 'Bob', 'White', 'bob@corp.com', 75000, '555-0102');
INSERT INTO projects (project_name, start_date, status, department_id) VALUES ('Q4 Campaign', '2023-10-01', 'Started', 4);
INSERT INTO tasks (project_id, assigned_to, title, priority, description, complexity_level) VALUES (2, 1, 'UI Design', 2, 'Create wireframes', 4);
INSERT INTO employee_performance (emp_id, review_date, rating, comments, reviewer_id) VALUES (2, '2023-11-15', 4, 'Good work', 1);
INSERT INTO project_assignments (emp_id, project_id, role_name, assigned_date, is_primary_project) VALUES (2, 2, 'Designer', '2023-06-10', TRUE);
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN completion_percentage INT;
ALTER TABLE task_history ADD COLUMN author_id INT REFERENCES employees(emp_id);
ALTER TABLE employee_performance ADD COLUMN goals_met BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE tasks ALTER COLUMN complexity_level SET DEFAULT 1;
ALTER TABLE tasks ALTER COLUMN completion_percentage SET DEFAULT 0;
ALTER TABLE employee_performance ALTER COLUMN goals_met SET DEFAULT TRUE;
INSERT INTO departments (name, budget, location, internal_code, manager_email) VALUES ('Legal', 500000, 'Building D', 'LGL', 'legal@corp.com');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, phone_number) VALUES (4, 'Charlie', 'Davis', 'charlie@corp.com', 120000, '555-0103');
INSERT INTO projects (project_name, start_date, status, department_id, budget_estimate) VALUES ('Compliance', '2023-11-01', 'Initiated', 5, 250000);
INSERT INTO tasks (project_id, assigned_to, title, priority, description, complexity_level) VALUES (3, 3, 'Audit Review', 1, 'Review company policies', 5);
INSERT INTO employee_performance (emp_id, review_date, rating, comments, reviewer_id, goals_met) VALUES (3, '2023-12-10', 4, 'Solid effort', 1, TRUE);
INSERT INTO project_assignments (emp_id, project_id, role_name, assigned_date, is_primary_project, notes) VALUES (3, 3, 'Auditor', '2023-11-05', TRUE, 'Primary auditor');
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT INSERT ON task_history TO dev_user;
GRANT UPDATE(salary) ON employees TO dev_user;
REVOKE INSERT ON departments FROM dev_user;
GRANT SELECT, UPDATE ON ALL TABLES IN SCHEMA public TO dev_user;
SELECT COUNT(*) FROM employees;
SELECT SUM(salary) FROM employees;
SELECT AVG(budget) FROM departments;
SELECT name FROM departments WHERE budget > 1000000;
SELECT first_name, last_name FROM employees WHERE salary > 90000;
SELECT project_name FROM projects WHERE status = 'Active';
SELECT title FROM tasks WHERE priority = 1;
SELECT rating FROM employee_performance WHERE emp_id = 1;
SELECT role_name FROM project_assignments WHERE emp_id = 1;
SELECT COUNT(task_id) FROM tasks GROUP BY project_id;
SELECT dept_id, COUNT(emp_id) FROM employees GROUP BY dept_id;
SELECT status, COUNT(project_id) FROM projects GROUP BY status;
SELECT AVG(rating) FROM employee_performance GROUP BY emp_id;
SELECT * FROM departments ORDER BY name ASC;
SELECT * FROM employees ORDER BY last_name DESC;
SELECT * FROM tasks ORDER BY priority ASC;
SELECT * FROM projects ORDER BY start_date DESC;
SELECT * FROM employee_performance ORDER BY review_date DESC;
SELECT * FROM project_assignments ORDER BY assigned_date ASC;
SELECT * FROM task_history ORDER BY changed_at DESC;