DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    effort_hours INTEGER DEFAULT 0,
    note VARCHAR(500)
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

INSERT INTO departments (dept_name, dept_code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (dept_name, dept_code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (dept_name, dept_code) VALUES ('Sales', 'SAL');
INSERT INTO departments (dept_name, dept_code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (dept_name, dept_code) VALUES ('Finance', 'FIN');
INSERT INTO departments (dept_name, dept_code) VALUES ('Operations', 'OPS');
INSERT INTO departments (dept_name, dept_code) VALUES ('Research', 'RND');
INSERT INTO departments (dept_name, dept_code) VALUES ('Legal', 'LEG');
INSERT INTO departments (dept_name, dept_code) VALUES ('Support', 'SUP');
INSERT INTO departments (dept_name, dept_code) VALUES ('IT', 'ITM');

INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('John', 'Doe', 'john@example.com', '2020-01-01', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Jane', 'Smith', 'jane@example.com', '2020-02-01', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Bob', 'Brown', 'bob@example.com', '2021-03-01', 2);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Alice', 'Davis', 'alice@example.com', '2021-04-01', 2);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Charlie', 'Miller', 'charlie@example.com', '2022-05-01', 3);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Diana', 'Wilson', 'diana@example.com', '2022-06-01', 3);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Edward', 'Moore', 'edward@example.com', '2023-07-01', 4);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Fiona', 'Taylor', 'fiona@example.com', '2023-08-01', 4);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('George', 'Anderson', 'george@example.com', '2024-09-01', 5);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Helen', 'Thomas', 'helen@example.com', '2024-10-01', 5);

INSERT INTO projects (project_name, status, priority) VALUES ('Cloud Migration', 'Active', 1);
INSERT INTO projects (project_name, status, priority) VALUES ('Mobile App', 'Planning', 2);
INSERT INTO projects (project_name, status, priority) VALUES ('Data Warehouse', 'Active', 1);
INSERT INTO projects (project_name, status, priority) VALUES ('Security Audit', 'Completed', 3);
INSERT INTO projects (project_name, status, priority) VALUES ('Website Redesign', 'Active', 2);
INSERT INTO projects (project_name, status, priority) VALUES ('API Gateway', 'On Hold', 3);
INSERT INTO projects (project_name, status, priority) VALUES ('CRM Integration', 'Active', 1);
INSERT INTO projects (project_name, status, priority) VALUES ('Employee Portal', 'Planning', 2);
INSERT INTO projects (project_name, status, priority) VALUES ('Budget Analysis', 'Active', 2);
INSERT INTO projects (project_name, status, priority) VALUES ('Legacy System Cleanup', 'Active', 3);

INSERT INTO project_tasks (project_id, task_name, description, assigned_to) VALUES (1, 'Task A', 'Desc A', 1);
INSERT INTO project_tasks (project_id, task_name, description, assigned_to) VALUES (1, 'Task B', 'Desc B', 2);
INSERT INTO project_tasks (project_id, task_name, description, assigned_to) VALUES (2, 'Task C', 'Desc C', 3);
INSERT INTO project_tasks (project_id, task_name, description, assigned_to) VALUES (2, 'Task D', 'Desc D', 4);
INSERT INTO project_tasks (project_id, task_name, description, assigned_to) VALUES (3, 'Task E', 'Desc E', 5);
INSERT INTO project_tasks (project_id, task_name, description, assigned_to) VALUES (3, 'Task F', 'Desc F', 6);
INSERT INTO project_tasks (project_id, task_name, description, assigned_to) VALUES (4, 'Task G', 'Desc G', 7);
INSERT INTO project_tasks (project_id, task_name, description, assigned_to) VALUES (4, 'Task H', 'Desc H', 8);
INSERT INTO project_tasks (project_id, task_name, description, assigned_to) VALUES (5, 'Task I', 'Desc I', 9);
INSERT INTO project_tasks (project_id, task_name, description, assigned_to) VALUES (5, 'Task J', 'Desc J', 10);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN driving_license VARCHAR(20);
ALTER TABLE employees ADD COLUMN bank_account VARCHAR(30);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);

ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN location VARCHAR(100);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE projects ADD COLUMN server_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_level INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(100);

ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocking_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN file_attachment_path TEXT;
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN version_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;

ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN website_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_phone_ext VARCHAR(10);
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE departments ADD COLUMN requires_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN room_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN primary_software VARCHAR(100)