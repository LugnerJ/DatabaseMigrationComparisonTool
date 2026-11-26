DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_metadata;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE company_metadata (
    id SERIAL PRIMARY KEY,
    key_name VARCHAR(255) NOT NULL,
    key_value TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(20)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_manager BOOLEAN DEFAULT FALSE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50),
    priority INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assigned_role VARCHAR(50),
    join_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    difficulty_level INTEGER
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (dept_name, location, budget, internal_code) VALUES ('Engineering', 'New York', 5000000.00, 'ENG-01');
INSERT INTO departments (dept_name, location, budget, internal_code) VALUES ('Marketing', 'San Francisco', 2000000.00, 'MKT-02');
INSERT INTO departments (dept_name, location, budget, internal_code) VALUES ('Finance', 'Chicago', 3000000.00, 'FIN-03');
INSERT INTO departments (dept_name, location, budget, internal_code) VALUES ('HR', 'Austin', 1000000.00, 'HR-04');
INSERT INTO departments (dept_name, location, budget, internal_code) VALUES ('Research', 'Seattle', 4500000.00, 'RND-05');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000, 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES ('Bob', 'Johnson', 'bob@company.com', '2019-05-22', 85000, 1, 'Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES ('Charlie', 'Davis', 'charlie@company.com', '2021-03-10', 92000, 2, 'Marketing Lead');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES ('Diana', 'Evans', 'diana@company.com', '2018-11-05', 110000, 3, 'Finance Manager');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES ('Edward', 'Franklin', 'edward@company.com', '2022-07-20', 70000, 4, 'HR Specialist');

INSERT INTO projects (project_name, start_date, end_date, manager_id, status, priority) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress', 1);
INSERT INTO projects (project_name, start_date, end_date, manager_id, status, priority) VALUES ('Brand Refresh', '2023-02-01', '2023-06-30', 3, 'Planning', 2);
INSERT INTO projects (project_name, start_date, end_date, manager_id, status, priority) VALUES ('Q3 Financial Audit', '2023-07-01', '2023-09-30', 4, 'Upcoming', 1);
INSERT INTO projects (project_name, start_date, end_date, manager_id, status, priority) VALUES ('Employee Survey', '2023-08-01', '2023-08-31', 5, 'In Progress', 3);
INSERT INTO projects (project_name, start_date, end_date, manager_id, status, priority) VALUES ('API Development', '2023-05-01', '2024-05-01', 1, 'In Progress', 1);

INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, difficulty_level) VALUES (1, 'Set up AWS VPC', 1, '2023-02-01', 5);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, difficulty_level) VALUES (1, 'Migrate RDS Instance', 2, '2023-03-01', 4);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, difficulty_level) VALUES (2, 'Design new logos', 3, '2023-03-15', 3);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, difficulty_level) VALUES (3, 'Review expense reports', 4, '2023-07-15', 5);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, difficulty_level) VALUES (4, 'Send email to all staff', 5, '2023-08-05', 2);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, difficulty_level) VALUES (5, 'Auth module', 2, '2023-06-01', 4);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, difficulty_level) VALUES (5, 'Integration tests', 1, '2023-07-01', 3);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, difficulty_level) VALUES (2, 'Social media posts', 3, '2023-04-01', 2);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, difficulty_level) VALUES (3, 'Quarterly report', 4, '2023-08-15', 4);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, difficulty_level) VALUES (4, 'Analyze survey results', 5, '2023-08-20', 3);

INSERT INTO company_metadata (key_name, key_value) VALUES ('version', '1.0.0');
INSERT INTO company_metadata (key_name, key_value) VALUES ('environment', 'production');
INSERT INTO company_metadata (key_name, key_value) VALUES ('timezone', 'UTC');
INSERT INTO company_metadata (key_name, key_value) VALUES ('backup_enabled', 'true');
INSERT INTO company_metadata (key_name, key_value) VALUES ('admin_email', 'admin@company.com');

ALTER TABLE departments ADD COLUMN internal_tier INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN cost_estimate NUMERIC(15,2) DEFAULT 0.00;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE company_metadata ADD COLUMN last_updated_by VARCHAR(50) DEFAULT 'system';

UPDATE departments SET internal_tier = 2 WHERE dept_name = 'Engineering';
UPDATE employees SET phone_number = '555-0101' WHERE email = 'alice@company.com';
UPDATE projects SET cost_estimate = 50000.00 WHERE project_name = 'Cloud Migration';
UPDATE project_tasks SET estimated_hours = 40 WHERE difficulty_level = 5;
UPDATE company_metadata SET last_updated_by = 'admin' WHERE key_name = 'version';

INSERT INTO project_members (project_id, emp_id, assigned_role, join_date) VALUES (1, 1, 'Project Lead', '2023-01-01');
INSERT INTO project_members (project_id, emp_id, assigned_role, join_date) VALUES (1, 2, 'Engineer', '2023-01-02');
INSERT INTO project_members (project_id, emp_id, assigned_role, join_date) VALUES (2, 3, 'Manager', '2023-02-01');
INSERT INTO project_members (project_id, emp_id, assigned_role, join_date) VALUES (3, 4, 'Finance Expert', '2023-07-01');
INSERT INTO project_members (project_id, emp_id, assigned_role, join_date) VALUES (4, 5, 'Coordinator', '2023-08-01');

SELECT count(*) FROM departments;
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM project_members;

UPDATE employees SET salary = salary + 1000 WHERE salary < 80000;
UPDATE projects SET status = 'Completed' WHERE end_date < CURRENT_DATE;
UPDATE project_tasks SET is_completed = TRUE WHERE due_date < '2023-07-01';
UPDATE company_metadata SET key_value = '1.1.0' WHERE key_name = 'version';
UPDATE departments SET budget = budget * 1.05 WHERE dept_name = 'Engineering';

DELETE FROM project_tasks WHERE task_description = 'Placeholder';
DELETE FROM project_members WHERE assigned_role = 'Inactive';
DELETE FROM projects WHERE status = 'Archived';
DELETE FROM employees WHERE first_name = 'Temporary';
DELETE FROM company_metadata WHERE key_name = 'temp_config';

INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (1, 'Final cleanup', 1, '2023-12-01', 10);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Grace', 'Hopper', 'grace@company.com', '2023-09-01', 120000, 1);
INSERT INTO departments (dept_name, location, budget) VALUES ('Data Science', 'Boston', 2500000.00);
INSERT INTO projects (project_name, start_date, status) VALUES ('AI Initiative', '2023-10-01', 'Not Started');
INSERT INTO company_metadata (key_name, key_value) VALUES ('maintenance_mode', 'false');

UPDATE employees SET job_title = 'Lead Architect' WHERE email = 'grace@company.com';
UPDATE projects SET manager_id = 6 WHERE project_name = 'AI Initiative';
UPDATE departments SET internal_code = 'DS-06' WHERE dept_name = 'Data Science';
UPDATE project_tasks SET is_completed = FALSE WHERE task_id > 10;
UPDATE company_metadata SET last_updated_by = 'admin_user' WHERE key_name = 'maintenance_mode';

SELECT * FROM employees WHERE salary > 90000;
SELECT * FROM projects WHERE priority = 1;
SELECT * FROM departments WHERE budget > 2000000;
SELECT * FROM project_tasks WHERE estimated_hours > 20;
SELECT * FROM company_metadata;

COMMIT;