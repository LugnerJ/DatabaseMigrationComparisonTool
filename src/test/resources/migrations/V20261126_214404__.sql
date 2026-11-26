DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INT REFERENCES departments(department_id),
    salary INT,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated INT,
    manager_id INT REFERENCES employees(employee_id),
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INT,
    due_date TIMESTAMP
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    achieved_date TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO manager_role;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 400000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) 
VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-01', 1, 90000, 'Manager');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) 
VALUES ('Bob', 'Jones', 'bob@company.com', '2021-02-15', 1, 75000, 'Engineer');

INSERT INTO projects (title, description, start_date, end_date, budget_allocated, manager_id, status)
VALUES ('Alpha Project', 'Core platform upgrade', '2023-01-01', '2023-12-31', 100000, 1, 'In Progress');

INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Initial Design', 1, '2023-03-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Refactoring', 2, '2023-06-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Deployment', 3, '2023-12-01');

INSERT INTO project_milestones (project_id, milestone_name, achieved_date) VALUES (1, 'Architecture Finalized', '2023-02-01');

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Project Lead');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Developer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_department_id INT;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 0;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN assigned_by_employee_id INT;
ALTER TABLE project_milestones ADD COLUMN weight INT DEFAULT 1;
ALTER TABLE departments ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE projects ADD COLUMN parent_project_id INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_milestones ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN work_load_percentage INT;
ALTER TABLE employees ADD COLUMN certification_level INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN complexity_score INT;
ALTER TABLE departments ADD COLUMN floor_level INT;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE project_milestones ADD COLUMN review_required BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_milestones ADD COLUMN status_code INT;
ALTER TABLE project_assignments ADD COLUMN review_score INT;
ALTER TABLE employees ADD COLUMN pension_fund_id INT;
ALTER TABLE projects ADD COLUMN billing_cycle_days INT;
ALTER TABLE departments ADD COLUMN site_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN sequence_order INT;
ALTER TABLE project_milestones ADD COLUMN target_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN internal_id_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN template_id INT;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN audit_log_ref VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN approval_id INT;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN access_level INT;
ALTER TABLE project_tasks ADD COLUMN retry_count INT;
ALTER TABLE project_milestones ADD COLUMN created_by INT;
ALTER TABLE project_assignments ADD COLUMN vacation_approval_id INT;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN template_version VARCHAR(10)