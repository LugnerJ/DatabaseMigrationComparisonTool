DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(50),
    manager_id INTEGER REFERENCES employees(emp_id),
    phone_number VARCHAR(20)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    start_date DATE,
    end_date DATE,
    assigned_to INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20),
    description TEXT,
    complexity_level INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    emp_id INTEGER REFERENCES employees(emp_id),
    assigned_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_description VARCHAR(255),
    is_lead BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(50)
);

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

INSERT INTO departments (dept_id, dept_name, location_code, budget_allocation) VALUES (1, 'Engineering', 'US-NY', 500000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_allocation) VALUES (2, 'Human Resources', 'US-CA', 200000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_allocation) VALUES (3, 'Marketing', 'US-TX', 350000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_allocation) VALUES (4, 'Sales', 'UK-LON', 400000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_allocation) VALUES (5, 'Research', 'DE-BER', 600000.00);

INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (101, 1, 'John', 'Doe', 'john.doe@company.com', '2020-01-15', 95000, 'Lead Dev');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (102, 1, 'Jane', 'Smith', 'jane.smith@company.com', '2021-03-22', 88000, 'Developer');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (103, 2, 'Alice', 'Brown', 'alice.brown@company.com', '2019-11-05', 72000, 'HR Manager');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (104, 3, 'Bob', 'Wilson', 'bob.wilson@company.com', '2022-07-10', 65000, 'Analyst');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (105, 4, 'Charlie', 'Davis', 'charlie.davis@company.com', '2023-01-20', 70000, 'Sales Rep');

INSERT INTO tasks (task_id, task_name, priority, status, complexity_level) VALUES (1, 'Database Schema Design', 1, 'IN_PROGRESS', 5);
INSERT INTO tasks (task_id, task_name, priority, status, complexity_level) VALUES (2, 'UI Component Library', 2, 'OPEN', 3);
INSERT INTO tasks (task_id, task_name, priority, status, complexity_level) VALUES (3, 'Annual HR Audit', 3, 'PENDING', 2);
INSERT INTO tasks (task_id, task_name, priority, status, complexity_level) VALUES (4, 'Q4 Market Research', 2, 'IN_PROGRESS', 4);
INSERT INTO tasks (task_id, task_name, priority, status, complexity_level) VALUES (5, 'Customer Retention Plan', 1, 'OPEN', 3);

INSERT INTO project_assignments (assignment_id, project_name, emp_id, role_description, is_lead) VALUES (1, 'Alpha', 101, 'Technical Lead', TRUE);
INSERT INTO project_assignments (assignment_id, project_name, emp_id, role_description, is_lead) VALUES (2, 'Alpha', 102, 'Backend Dev', FALSE);
INSERT INTO project_assignments (assignment_id, project_name, emp_id, role_description, is_lead) VALUES (3, 'Beta', 104, 'Data Analyst', TRUE);
INSERT INTO project_assignments (assignment_id, project_name, emp_id, role_description, is_lead) VALUES (4, 'Gamma', 105, 'Lead Sales', TRUE);
INSERT INTO project_assignments (assignment_id, project_name, emp_id, role_description, is_lead) VALUES (5, 'Delta', 103, 'Compliance Officer', TRUE);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN has_insurance BOOLEAN;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN workstation_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN building_access_level INTEGER;
ALTER TABLE employees ADD COLUMN pension_fund_id INTEGER;
ALTER TABLE employees ADD COLUMN tax_identification_number VARCHAR(20);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN monthly_operating_cost INTEGER;
ALTER TABLE departments ADD COLUMN peak_hours_start TIME;
ALTER TABLE departments ADD COLUMN peak_hours_end TIME;
ALTER TABLE departments ADD COLUMN regional_office_manager VARCHAR(100);

ALTER TABLE tasks ADD COLUMN estimated_budget INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE tasks ADD COLUMN ticket_category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE tasks ADD COLUMN environment_setup_required BOOLEAN;
ALTER TABLE tasks ADD COLUMN time_spent_total INTEGER;
ALTER TABLE tasks ADD COLUMN feedback_score INTEGER;

ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN billable_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN client_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN submission_date DATE;
ALTER TABLE project_assignments ADD COLUMN next_milestone_date DATE;
ALTER TABLE project_assignments ADD COLUMN project_manager_note TEXT;
ALTER TABLE project_assignments ADD COLUMN hardware_requirements_list TEXT;
ALTER TABLE project_assignments ADD COLUMN software_stack_version VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN security_clearance_level INTEGER;