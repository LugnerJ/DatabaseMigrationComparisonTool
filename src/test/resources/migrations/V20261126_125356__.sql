DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation DECIMAL(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary DECIMAL(12, 2),
    employment_status VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    total_budget DECIMAL(15, 2),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    deadline TIMESTAMP,
    estimated_hours INTEGER
);

CREATE TABLE task_history (
    history_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    status_update VARCHAR(50),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    modified_by VARCHAR(50)
);

CREATE TABLE employee_performance (
    perf_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    performance_rating INTEGER,
    feedback TEXT,
    bonus_eligible BOOLEAN
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(100),
    assigned_date DATE
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_factor DECIMAL(3, 2);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN progress_percentage INTEGER;
ALTER TABLE task_history ADD COLUMN comment_text TEXT;
ALTER TABLE task_history ADD COLUMN severity_level INTEGER;
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN training_recommendation TEXT;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage DECIMAL(5, 2);

INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 5000000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (2, 'Human Resources', 'Building B', 1000000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (3, 'Marketing', 'Building C', 2500000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary) VALUES (101, 1, 'Alice', 'Smith', 'alice@company.com', 95000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary) VALUES (102, 1, 'Bob', 'Johnson', 'bob@company.com', 88000.00);
INSERT INTO projects (project_id, project_name, start_date, total_budget) VALUES (500, 'Cloud Migration', '2023-01-01', 100000.00);
INSERT INTO projects (project_id, project_name, start_date, total_budget) VALUES (501, 'Data Warehouse', '2023-02-01', 150000.00);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours) VALUES (1001, 500, 'Set up AWS VPC', 40);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours) VALUES (1002, 500, 'Database Schema Import', 20);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours) VALUES (1003, 501, 'Define Data Models', 60);
INSERT INTO task_history (history_id, task_id, status_update, modified_by) VALUES (1, 1001, 'In Progress', 'admin');
INSERT INTO task_history (history_id, task_id, status_update, modified_by) VALUES (2, 1002, 'Not Started', 'admin');
INSERT INTO employee_performance (perf_id, emp_id, review_date, performance_rating) VALUES (1, 101, '2023-12-01', 5);
INSERT INTO employee_performance (perf_id, emp_id, review_date, performance_rating) VALUES (2, 102, '2023-12-01', 4);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description) VALUES (10, 101, 500, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description) VALUES (11, 102, 500, 'Backend Developer');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description) VALUES (12, 101, 501, 'Consultant');

ALTER TABLE departments RENAME TO company_departments;
ALTER TABLE employees RENAME TO company_employees;
ALTER TABLE projects RENAME TO company_projects;
ALTER TABLE project_tasks RENAME TO company_project_tasks;
ALTER TABLE task_history RENAME TO company_task_history;
ALTER TABLE employee_performance RENAME TO company_employee_performance;
ALTER TABLE project_assignments RENAME TO company_project_assignments;

ALTER TABLE company_employees RENAME COLUMN first_name TO given_name;
ALTER TABLE company_employees RENAME COLUMN last_name TO family_name;
ALTER TABLE company_projects RENAME COLUMN project_name TO title;
ALTER TABLE company_projects RENAME COLUMN total_budget TO funding;
ALTER TABLE company_project_tasks RENAME COLUMN task_description TO summary;
ALTER TABLE company_project_tasks RENAME COLUMN estimated_hours TO duration_hrs;