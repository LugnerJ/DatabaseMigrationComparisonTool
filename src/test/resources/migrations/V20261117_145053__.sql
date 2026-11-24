DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS app_user;
CREATE ROLE analyst_role;
CREATE ROLE manager_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT analyst_role TO app_user;
GRANT manager_role TO app_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    manager_id INTEGER
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    description TEXT
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    completion_percentage INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    hours_allocated INTEGER,
    start_date DATE,
    end_date DATE
);
GRANT SELECT, INSERT, UPDATE ON departments TO analyst_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_user;
GRANT SELECT ON project_assignments TO analyst_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_role;
INSERT INTO departments (dept_id, dept_name, dept_code, location, budget) VALUES (1, 'Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, dept_code, location, budget) VALUES (2, 'Marketing', 'MKT', 'Building B', 250000.00);
INSERT INTO departments (dept_id, dept_name, dept_code, location, budget) VALUES (3, 'HR', 'HRM', 'Building C', 150000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-10', 85000.00, 1, 'Lead Dev');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-15', 72000.00, 1, 'Developer');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, budget_allocated) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1, 100000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, budget_allocated) VALUES (2, 'New Website', '2023-06-01', '2023-11-30', 'Planning', 2, 50000.00);
INSERT INTO tasks (task_id, project_id, task_name, assigned_to, due_date, completion_percentage, notes) VALUES (501, 1, 'Architecture Design', 101, '2023-02-01', 100, 'Completed on time');
INSERT INTO tasks (task_id, project_id, task_name, assigned_to, due_date, completion_percentage, notes) VALUES (502, 1, 'Database Schema', 102, '2023-03-01', 80, 'Almost done');
INSERT INTO task_comments (comment_id, task_id, emp_id, comment_text) VALUES (1001, 501, 101, 'All clear');
INSERT INTO task_comments (comment_id, task_id, emp_id, comment_text) VALUES (1002, 502, 102, 'Waiting for peer review');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (1, 1, 101, 'Technical Lead', 400);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (2, 1, 102, 'Developer', 800);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (3, 2, 101, 'Consultant', 50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN urgency_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_email VARCHAR(100);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE departments ADD COLUMN site_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER DEFAULT 0;