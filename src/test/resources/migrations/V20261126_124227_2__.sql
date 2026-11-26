DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(200),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(emp_id),
    priority INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0,
    is_critical BOOLEAN DEFAULT FALSE,
    comments TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT manager_role TO app_user;

INSERT INTO departments (dept_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('HR', 'Building C', 100000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Finance', 'Building E', 200000.00);

INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000, 'Developer');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 60000, 'Coordinator');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('David', 'Wilson', 'david@company.com', 3, 70000, 'Recruiter');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Eve', 'Davis', 'eve@company.com', 4, 75000, 'Sales Rep');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Frank', 'Miller', 'frank@company.com', 5, 80000, 'Analyst');

INSERT INTO projects (project_name, status, manager_id, priority) VALUES ('Cloud Migration', 'In Progress', 1, 1);
INSERT INTO projects (project_name, status, manager_id, priority) VALUES ('Annual Review', 'Planning', 4, 2);
INSERT INTO projects (project_name, status, manager_id, priority) VALUES ('Quarterly Sales', 'Active', 6, 1);

INSERT INTO project_tasks (project_id, task_name, assigned_to, completion_percentage, is_critical) VALUES (1, 'Define Architecture', 1, 100, TRUE);
INSERT INTO project_tasks (project_id, task_name, assigned_to, completion_percentage, is_critical) VALUES (1, 'Database Migration', 2, 50, TRUE);
INSERT INTO project_tasks (project_id, task_name, assigned_to, completion_percentage, is_critical) VALUES (1, 'Documentation', 2, 0, FALSE);
INSERT INTO project_tasks (project_id, task_name, assigned_to, completion_percentage, is_critical) VALUES (2, 'Draft Reviews', 4, 20, FALSE);
INSERT INTO project_tasks (project_id, task_name, assigned_to, completion_percentage, is_critical) VALUES (3, 'Sales Forecast', 6, 80, TRUE);
INSERT INTO project_tasks (project_id, task_name, assigned_to, completion_percentage, is_critical) VALUES (3, 'Client Outreach', 6, 10, TRUE);
INSERT INTO project_tasks (project_id, task_name, assigned_to, completion_percentage, is_critical) VALUES (2, 'Schedule Meetings', 4, 0, FALSE);
INSERT INTO project_tasks (project_id, task_name, assigned_to, completion_percentage, is_critical) VALUES (1, 'Test Connectivity', 1, 90, TRUE);
INSERT INTO project_tasks (project_id, task_name, assigned_to, completion_percentage, is_critical) VALUES (1, 'Optimize Queries', 2, 40, FALSE);
INSERT INTO project_tasks (project_id, task_name, assigned_to, completion_percentage, is_critical) VALUES (3, 'Regional Report', 6, 30, FALSE);
INSERT INTO project_tasks (project_id, task_name, assigned_to, completion_percentage, is_critical) VALUES (3, 'Lead Generation', 6, 60, FALSE);
INSERT INTO project_tasks (project_id, task_name, assigned_to, completion_percentage, is_critical) VALUES (2, 'Compliance Check', 4, 10, TRUE);
INSERT INTO project_tasks (project_id, task_name, assigned_to, completion_percentage, is_critical) VALUES (1, 'Security Review', 1, 20, TRUE);
INSERT INTO project_tasks (project_id, task_name, assigned_to, completion_percentage, is_critical) VALUES (3, 'Finalize Budget', 6, 50, TRUE);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100)