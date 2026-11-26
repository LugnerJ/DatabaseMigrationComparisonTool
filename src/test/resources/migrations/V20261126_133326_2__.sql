DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS system_auditor;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER system_auditor WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget_limit NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_role VARCHAR(50),
    reports_to INTEGER REFERENCES employees(emp_id),
    is_manager BOOLEAN DEFAULT FALSE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150),
    manager_id INTEGER REFERENCES employees(emp_id),
    start_date DATE,
    end_date DATE,
    project_status VARCHAR(20),
    priority_level INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline TIMESTAMP,
    created_by INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    user_id INTEGER REFERENCES employees(emp_id),
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    allocation_percentage INTEGER,
    assignment_start DATE,
    assignment_end DATE
);
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO system_auditor;
INSERT INTO departments (dept_name, location_code, budget_limit) VALUES ('Engineering', 'HQ', 500000.00);
INSERT INTO departments (dept_name, location_code, budget_limit) VALUES ('Human Resources', 'B1', 100000.00);
INSERT INTO employees (dept_id, first_name, last_name, email, salary, job_role) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 85000.00, 'Lead Engineer');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, job_role) VALUES (1, 'Bob', 'Johnson', 'bob@company.com', 75000.00, 'Software Developer');
INSERT INTO projects (project_name, manager_id, start_date, project_status, priority_level) VALUES ('System Overhaul', 1, '2023-01-01', 'In-Progress', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_description, estimated_hours, created_by) VALUES (1, 2, 'Refactor Database Schema', 40, 1);
INSERT INTO project_tasks (project_id, assigned_to, task_description, estimated_hours, created_by) VALUES (1, 2, 'Optimize Queries', 20, 1);
INSERT INTO task_comments (task_id, comment_text, user_id) VALUES (1, 'Started working on the indexes.', 2);
INSERT INTO project_assignments (project_id, employee_id, allocation_percentage, assignment_start) VALUES (1, 2, 100, '2023-01-01');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN department_head INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(15);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN classification VARCHAR(30);
ALTER TABLE project_assignments ADD COLUMN role_description VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN severity_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN billable BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN regional_office_id INTEGER;
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;