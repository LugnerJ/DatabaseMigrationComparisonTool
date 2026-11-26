DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app_user;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20),
    is_manager BOOLEAN DEFAULT FALSE,
    years_of_experience INTEGER
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority_level INTEGER,
    budget_allocated NUMERIC(15, 2),
    lead_emp_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    joined_date DATE,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(emp_id),
    completed BOOLEAN DEFAULT FALSE,
    effort_hours INTEGER,
    task_priority VARCHAR(20),
    created_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app_user;
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (1, 'Engineering', 500000.00, 'New York');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (2, 'Marketing', 250000.00, 'San Francisco');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, status) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, 1, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, status) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 72000.00, 2, 'Active');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority_level, budget_allocated, lead_emp_id) VALUES (1, 'Alpha', '2023-01-01', '2023-12-31', 'In Progress', 1, 100000.00, 101);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority_level, budget_allocated, lead_emp_id) VALUES (2, 'Beta', '2023-06-01', '2024-06-01', 'Planning', 2, 50000.00, 102);
INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date, is_lead) VALUES (1, 1, 101, 'Lead Architect', '2023-01-02', TRUE);
INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date, is_lead) VALUES (2, 2, 102, 'Marketing Lead', '2023-06-02', TRUE);
INSERT INTO project_tasks (task_id, project_id, task_description, due_date, assigned_to, completed, effort_hours, task_priority) VALUES (1, 1, 'Database Design', '2023-03-31', 101, FALSE, 40, 'High');
INSERT INTO project_tasks (task_id, project_id, task_description, due_date, assigned_to, completed, effort_hours, task_priority) VALUES (2, 2, 'Ad Campaign', '2023-08-30', 102, FALSE, 20, 'Medium');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN work_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN region_head VARCHAR(100);
ALTER TABLE departments ADD COLUMN requires_audit BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE employees ALTER COLUMN phone_number SET DEFAULT 'N/A';
ALTER TABLE projects ALTER COLUMN progress_percentage SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN requires_audit SET DEFAULT FALSE;
ALTER TABLE project_tasks ALTER COLUMN quality_score SET DEFAULT 100;