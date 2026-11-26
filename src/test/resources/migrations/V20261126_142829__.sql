DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS audit_logs;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    title VARCHAR(200) NOT NULL,
    start_date DATE,
    estimated_end_date DATE,
    priority_level SMALLINT
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_description TEXT,
    assigned_employee_id INTEGER REFERENCES employees(id),
    due_date DATE,
    status VARCHAR(50)
);
CREATE TABLE employee_performance (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    review_date DATE,
    rating SMALLINT,
    reviewer_name VARCHAR(100),
    comments TEXT
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    log_time TIMESTAMP WITH TIME ZONE,
    action_type VARCHAR(50),
    target_table VARCHAR(50),
    username VARCHAR(100)
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assignment_start DATE,
    role_name VARCHAR(100)
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT ON audit_logs TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON employee_performance TO analyst_user;
INSERT INTO departments (department_name, location, budget_limit) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (department_name, location, budget_limit) VALUES ('HR', 'Chicago', 150000.00);
INSERT INTO departments (department_name, location, budget_limit) VALUES ('Sales', 'San Francisco', 300000.00);
INSERT INTO departments (department_name, location, budget_limit) VALUES ('Marketing', 'Austin', 200000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('John', 'Doe', 'john.doe@example.com', 1, '2020-01-15', 95000, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, '2021-03-22', 88000, 'Software Developer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Alice', 'Johnson', 'alice.johnson@example.com', 2, '2019-06-10', 75000, 'HR Specialist');
INSERT INTO projects (project_code, title, start_date, priority_level) VALUES ('P001', 'Database Migration', '2023-01-01', 1);
INSERT INTO projects (project_code, title, start_date, priority_level) VALUES ('P002', 'Cloud Transition', '2023-02-15', 2);
INSERT INTO projects (project_code, title, start_date, priority_level) VALUES ('P003', 'Security Audit', '2023-04-01', 1);
INSERT INTO project_tasks (project_id, task_description, assigned_employee_id, status) VALUES (1, 'Schema design', 1, 'In Progress');
INSERT INTO project_tasks (project_id, task_description, assigned_employee_id, status) VALUES (1, 'Data migration testing', 2, 'Pending');
INSERT INTO project_tasks (project_id, task_description, assigned_employee_id, status) VALUES (2, 'AWS setup', 1, 'Completed');
INSERT INTO project_tasks (project_id, task_description, assigned_employee_id, status) VALUES (3, 'Log review', 3, 'In Progress');
INSERT INTO employee_performance (employee_id, review_date, rating, reviewer_name) VALUES (1, '2023-12-01', 5, 'Manager A');
INSERT INTO employee_performance (employee_id, review_date, rating, reviewer_name) VALUES (2, '2023-12-01', 4, 'Manager A');
INSERT INTO employee_performance (employee_id, review_date, rating, reviewer_name) VALUES (3, '2023-12-01', 5, 'Manager B');
INSERT INTO audit_logs (log_time, action_type, target_table, username) VALUES (CURRENT_TIMESTAMP, 'INSERT', 'employees', 'admin');
INSERT INTO audit_logs (log_time, action_type, target_table, username) VALUES (CURRENT_TIMESTAMP, 'INSERT', 'projects', 'admin');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours DECIMAL(5, 2);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE projects SET client_name = 'Alpha Corp' WHERE id = 1;
UPDATE projects SET client_name = 'Beta Solutions' WHERE id = 2;
UPDATE projects SET client_name = 'Gamma Ind' WHERE id = 3;
UPDATE project_tasks SET priority_score = 10 WHERE id = 1;
UPDATE project_tasks SET priority_score = 8 WHERE id = 2;
UPDATE project_tasks SET priority_score = 9 WHERE id = 3;
UPDATE project_tasks SET priority_score = 5 WHERE id = 4;
UPDATE departments SET manager_email = 'eng.lead@example.com' WHERE id = 1;
UPDATE departments SET manager_email = 'hr.lead@example.com' WHERE id = 2;
UPDATE departments SET manager_email = 'sales.lead@example.com' WHERE id = 3;
UPDATE departments SET manager_email = 'marketing.lead@example.com' WHERE id = 4;