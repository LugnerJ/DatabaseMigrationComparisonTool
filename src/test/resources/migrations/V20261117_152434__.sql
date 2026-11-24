DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    title VARCHAR(500) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(500) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    estimated_hours INTEGER,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_metadata (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    tag_list TEXT[],
    documentation_url VARCHAR(2048),
    security_level INTEGER DEFAULT 0,
    review_date TIMESTAMP WITH TIME ZONE
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description TEXT,
    allocation_percentage INTEGER DEFAULT 100,
    CONSTRAINT allocation_check CHECK (allocation_percentage > 0 AND allocation_percentage <= 100)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_metadata TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_metadata TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 100000.00);
INSERT INTO departments (name, code, budget) VALUES ('Data Science', 'DS', 300000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000, 'Senior Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 85000, 'Junior Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (4, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 105000, 'Data Scientist');
INSERT INTO projects (department_id, title, start_date, status) VALUES (1, 'System Migration', '2023-01-01', 'In Progress');
INSERT INTO projects (department_id, title, start_date, status) VALUES (4, 'Predictive Analytics Model', '2023-02-01', 'Planning');
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Database Schema Redesign', 1, 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'API Integration', 2, 80);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (2, 'Data Cleaning', 3, 120);
INSERT INTO project_metadata (project_id, tag_list, security_level) VALUES (1, ARRAY['infra', 'urgent'], 2);
INSERT INTO project_metadata (project_id, tag_list, security_level) VALUES (2, ARRAY['research', 'ai'], 1);
INSERT INTO project_assignments (employee_id, project_id, role_description, allocation_percentage) VALUES (1, 1, 'Lead Architect', 50);
INSERT INTO project_assignments (employee_id, project_id, role_description, allocation_percentage) VALUES (2, 1, 'Developer', 100);
INSERT INTO project_assignments (employee_id, project_id, role_description, allocation_percentage) VALUES (3, 2, 'Principal Scientist', 100);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_description TEXT;
UPDATE departments SET budget = budget * 1.10 WHERE name = 'Engineering';
UPDATE employees SET salary = salary + 5000 WHERE job_title = 'Senior Engineer';
UPDATE projects SET status = 'Completed' WHERE status = 'Finished';
UPDATE project_tasks SET is_completed = TRUE WHERE project_id = 1;
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Diana', 'Prince', 'diana@company.com', '2022-05-20', 92000, 'Marketing Lead');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (3, 'Edward', 'Norton', 'edward@company.com', '2021-08-12', 75000, 'HR Manager');
INSERT INTO projects (department_id, title, start_date, status) VALUES (2, 'Q4 Campaign', '2023-10-01', 'Planning');
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (3, 'Social Media Blast', 4, 20);
INSERT INTO project_metadata (project_id, tag_list, security_level) VALUES (3, ARRAY['marketing', 'public'], 0);
INSERT INTO project_assignments (employee_id, project_id, role_description, allocation_percentage) VALUES (4, 3, 'Campaign Manager', 100);
INSERT INTO projects (department_id, title, start_date, status) VALUES (3, 'Employee Wellness Initiative', '2023-09-01', 'Ongoing');
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (4, 'Survey Creation', 5, 10);
INSERT INTO project_metadata (project_id, tag_list, security_level) VALUES (4, ARRAY['internal', 'hr'], 1);
INSERT INTO project_assignments (employee_id, project_id, role_description, allocation_percentage) VALUES (5, 4, 'Program Lead', 30);
UPDATE employees SET job_title = 'Principal Engineer' WHERE first_name = 'Alice' AND last_name = 'Smith';
UPDATE departments SET budget = budget * 0.95 WHERE code = 'MKT';
UPDATE project_metadata SET security_level = security_level + 1 WHERE security_level < 3;
DELETE FROM project_tasks WHERE estimated_hours < 5;
DELETE FROM project_assignments WHERE allocation_percentage < 10;
DELETE FROM projects WHERE status = 'Cancelled';
INSERT INTO departments (name, code, budget) VALUES ('Finance', 'FIN', 400000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (5, 'Frank', 'Castle', 'frank@company.com', '2023-01-05', 110000, 'Financial Controller');
INSERT INTO projects (department_id, title, start_date, status) VALUES (5, 'Audit 2024', '2024-01-01', 'Planning');
INSERT INTO project_metadata (project_id, tag_list, security_level) VALUES (5, ARRAY['finance', 'confidential'], 3);