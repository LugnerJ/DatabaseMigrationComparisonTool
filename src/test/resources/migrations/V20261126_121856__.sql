DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    salary INTEGER,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(50),
    performance_rating INTEGER,
    emergency_contact VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER DEFAULT 1,
    project_code VARCHAR(20) UNIQUE
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    due_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Human Resources', 'Building C', 100000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Finance', 'Building C', 300000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Sales', 'Building D', 400000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, salary, hire_date, dept_id, job_title) VALUES (101, 'John', 'Doe', 'j.doe@company.com', 85000, '2020-01-15', 1, 'Software Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, hire_date, dept_id, job_title) VALUES (102, 'Jane', 'Smith', 'j.smith@company.com', 92000, '2019-03-22', 1, 'Senior Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, hire_date, dept_id, job_title) VALUES (103, 'Alice', 'Brown', 'a.brown@company.com', 78000, '2021-06-10', 2, 'Marketing Lead');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, hire_date, dept_id, job_title) VALUES (104, 'Bob', 'White', 'b.white@company.com', 65000, '2022-02-18', 3, 'HR Specialist');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, hire_date, dept_id, job_title) VALUES (105, 'Charlie', 'Black', 'c.black@company.com', 95000, '2018-11-05', 4, 'Financial Analyst');

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, project_code) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 102, 'PRJ-001');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, project_code) VALUES (2, 'Market Expansion', '2023-05-01', '2024-05-01', 103, 'PRJ-002');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, project_code) VALUES (3, 'Recruitment Drive', '2023-09-01', '2023-11-30', 104, 'PRJ-003');

INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, estimated_hours) VALUES (1, 1, 101, 'Provision Database Servers', 40);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, estimated_hours) VALUES (2, 1, 101, 'Migrate App Logic', 80);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, estimated_hours) VALUES (3, 2, 103, 'Design Campaign Assets', 20);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, estimated_hours) VALUES (4, 3, 104, 'Draft Job Postings', 15);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, estimated_hours) VALUES (5, 1, 102, 'Code Review', 10);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN status_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN last_updated_at TIMESTAMP;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN employment_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_notes TEXT;
ALTER TABLE projects ADD COLUMN billing_frequency VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN category_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_members ADD COLUMN allocated_percentage INTEGER;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN is_active_member BOOLEAN;
ALTER TABLE project_members ADD COLUMN comments TEXT;
ALTER TABLE departments ADD COLUMN is_tax_exempt BOOLEAN;
ALTER TABLE departments ADD COLUMN headquarters_city VARCHAR(50);
ALTER TABLE departments ADD COLUMN sector_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN license_plate VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN security_clearance_required VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN template_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_type VARCHAR(10);