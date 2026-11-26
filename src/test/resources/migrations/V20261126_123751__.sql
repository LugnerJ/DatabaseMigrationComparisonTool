DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    author_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    assigned_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (dept_name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (dept_name, budget, location) VALUES ('Marketing', 250000.00, 'London');
INSERT INTO departments (dept_name, budget, location) VALUES ('Human Resources', 100000.00, 'Berlin');
INSERT INTO departments (dept_name, budget, location) VALUES ('Finance', 300000.00, 'Tokyo');
INSERT INTO departments (dept_name, budget, location) VALUES ('Operations', 400000.00, 'Paris');

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, '2021-03-22', 92000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2019-06-10', 70000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Diana', 'Prince', 'diana@company.com', 3, '2022-09-01', 65000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Eve', 'Davis', 'eve@company.com', 4, '2023-02-14', 95000.00);

INSERT INTO projects (project_name, start_date, end_date, priority, status) VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 1, 'In Progress');
INSERT INTO projects (project_name, start_date, end_date, priority, status) VALUES ('AI Initiative', '2024-03-01', '2025-03-01', 1, 'Planned');
INSERT INTO projects (project_name, start_date, end_date, priority, status) VALUES ('Office Renovation', '2024-05-01', '2024-08-01', 3, 'Completed');
INSERT INTO projects (project_name, start_date, end_date, priority, status) VALUES ('Budget Audit', '2024-06-01', '2024-07-01', 2, 'In Progress');
INSERT INTO projects (project_name, start_date, end_date, priority, status) VALUES ('Recruitment Drive', '2024-04-01', '2024-10-01', 2, 'In Progress');

INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (1, 'Refactor Database Schema', 1, '2024-04-01', 40);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (1, 'Setup CI/CD Pipeline', 2, '2024-05-01', 80);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (2, 'Data Cleaning', 3, '2024-06-01', 120);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (4, 'Verify Fiscal Docs', 5, '2024-06-15', 20);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (5, 'Conduct Interviews', 4, '2024-07-01', 60);

INSERT INTO task_comments (task_id, comment_body, author_id) VALUES (1, 'Initial refactoring completed.', 1);
INSERT INTO task_comments (task_id, comment_body, author_id) VALUES (1, 'Reviewing the changes now.', 2);
INSERT INTO task_comments (task_id, comment_body, author_id) VALUES (2, 'Waiting for approvals.', 1);
INSERT INTO task_comments (task_id, comment_body, author_id) VALUES (4, 'Auditing in progress.', 5);
INSERT INTO task_comments (task_id, comment_body, author_id) VALUES (5, 'Shortlisted 5 candidates.', 4);

INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (1, 2, 'DevOps Lead');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (2, 3, 'Data Analyst');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (4, 5, 'Financial Auditor');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (5, 4, 'HR Specialist');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN sponsor VARCHAR(100);
ALTER TABLE projects ADD COLUMN total_budget NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN department_head INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE project_tasks ALTER COLUMN task_description SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_body SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN role_description SET DEFAULT 'General Support';
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN status_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
ALTER TABLE task_comments ADD COLUMN last_edited TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN regulatory_compliance BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN is_automated BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(20) DEFAULT 'public';
ALTER TABLE task_comments ADD COLUMN source_ip VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN primary_responsibility BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN secondary_responsibility BOOLEAN DEFAULT FALSE;