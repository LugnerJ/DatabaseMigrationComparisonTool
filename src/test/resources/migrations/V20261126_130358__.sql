DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS work_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS hr_admin;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    client_name VARCHAR(100),
    department_id INTEGER
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100),
    dept_id INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE work_logs (
    log_id SERIAL PRIMARY KEY,
    emp_id INTEGER,
    project_id INTEGER,
    hours_worked NUMERIC(5, 2),
    log_date DATE,
    description TEXT,
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id),
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER,
    project_id INTEGER,
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id),
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
);

CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO hr_admin;

INSERT INTO departments (dept_id, dept_name, location, budget, manager_id) VALUES (1, 'Engineering', 'Building A', 500000.00, 101);
INSERT INTO departments (dept_id, dept_name, location, budget, manager_id) VALUES (2, 'Human Resources', 'Building B', 100000.00, 102);
INSERT INTO departments (dept_id, dept_name, location, budget, manager_id) VALUES (3, 'Marketing', 'Building C', 250000.00, 103);
INSERT INTO departments (dept_id, dept_name, location, budget, manager_id) VALUES (4, 'Sales', 'Building D', 300000.00, 104);
INSERT INTO departments (dept_id, dept_name, location, budget, manager_id) VALUES (5, 'Finance', 'Building A', 400000.00, 105);

INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, budget_allocated, client_name, department_id) VALUES (10, 'Cloud Migration', '2023-01-01', '2024-12-31', 'Active', 1, 150000.00, 'Global Corp', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, budget_allocated, client_name, department_id) VALUES (11, 'HR Portal', '2023-06-01', '2025-06-01', 'Planning', 2, 50000.00, 'Internal', 2);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, job_title, dept_id) VALUES (101, 'Alice', 'Smith', 'alice.s@corp.com', '2020-01-10', 95000.00, 'Engineering Manager', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, job_title, dept_id) VALUES (102, 'Bob', 'Jones', 'bob.j@corp.com', '2021-02-15', 70000.00, 'HR Director', 2);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, job_title, dept_id) VALUES (103, 'Charlie', 'Brown', 'charlie.b@corp.com', '2019-03-20', 80000.00, 'Marketing Lead', 3);

INSERT INTO work_logs (emp_id, project_id, hours_worked, log_date, description) VALUES (101, 10, 8.5, '2023-10-01', 'Cloud infrastructure setup');
INSERT INTO work_logs (emp_id, project_id, hours_worked, log_date, description) VALUES (101, 10, 7.0, '2023-10-02', 'Debugging database connections');

INSERT INTO project_assignments (emp_id, project_id, role) VALUES (101, 10, 'Lead Architect');
INSERT INTO project_assignments (emp_id, project_id, role) VALUES (103, 10, 'Consultant');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN exit_interview_notes TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN has_security_badge_access BOOLEAN;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_office_address TEXT;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN primary_tech_stack VARCHAR(100);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN documentation_path VARCHAR(255);
ALTER TABLE work_logs ADD COLUMN is_billable BOOLEAN;
ALTER TABLE work_logs ADD COLUMN location_worked VARCHAR(100);
ALTER TABLE work_logs ADD COLUMN task_category VARCHAR(50);
ALTER TABLE work_logs ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE work_logs ADD COLUMN approver_id INTEGER;
ALTER TABLE work_logs ADD COLUMN adjustment_notes TEXT;
ALTER TABLE work_logs ADD COLUMN submission_timestamp TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN skill_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN weekly_capacity_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary_project BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN notice_period_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN remote_allowed BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN travel_required BOOLEAN;