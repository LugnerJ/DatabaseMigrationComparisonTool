DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE,
    location VARCHAR(100),
    budget_limit NUMERIC(15, 2),
    head_of_dept INT REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    dept_id INT REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    total_estimated_hours INT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    priority INT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INT REFERENCES employees(employee_id)
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;

INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES 
('Alice', 'Smith', 'alice@company.com', '2020-01-10', 85000.00),
('Bob', 'Jones', 'bob@company.com', '2021-03-15', 72000.00),
('Charlie', 'Brown', 'charlie@company.com', '2019-07-22', 95000.00),
('David', 'Davis', 'david@company.com', '2022-05-01', 68000.00),
('Eve', 'Wilson', 'eve@company.com', '2018-11-12', 110000.00);

INSERT INTO departments (dept_name, location, budget_limit, head_of_dept) VALUES
('Engineering', 'New York', 500000.00, 3),
('Marketing', 'Chicago', 250000.00, 1),
('Operations', 'San Francisco', 400000.00, 5);

INSERT INTO projects (project_name, dept_id, start_date, status, total_estimated_hours) VALUES
('Cloud Migration', 1, '2023-06-01', 'In Progress', 1200),
('Brand Overhaul', 2, '2023-07-15', 'Planning', 500),
('Logistics Optimization', 3, '2023-08-01', 'Completed', 800);

INSERT INTO project_members (project_id, employee_id, role_name, assigned_date) VALUES
(1, 2, 'Developer', '2023-06-05'),
(1, 4, 'DevOps Engineer', '2023-06-05'),
(2, 1, 'Lead Designer', '2023-07-20'),
(3, 5, 'Project Lead', '2023-08-05');

INSERT INTO project_tasks (project_id, task_description, priority, due_date, assigned_to) VALUES
(1, 'Refactor Database Schema', 1, '2023-09-01', 2),
(1, 'Setup CI/CD Pipeline', 1, '2023-09-15', 4),
(2, 'Draft New Logos', 2, '2023-10-01', 1),
(3, 'Audit Warehouse Routes', 3, '2023-09-20', 5);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead INT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_tasks ADD COLUMN cost_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN availability_percentage INT;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000.00;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN total_estimated_hours SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_description SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN assigned_date SET NOT NULL;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN architecture_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year_start INT;
ALTER TABLE departments ADD COLUMN audit_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE project_members ADD COLUMN weekly_hours_commitment INT;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN validation_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN grade_level INT;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_report_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN review_cycle_days INT;
ALTER TABLE project_tasks ADD COLUMN escalation_threshold_days INT;
ALTER TABLE project_members ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE project_members ADD COLUMN secondary_skill VARCHAR(100);