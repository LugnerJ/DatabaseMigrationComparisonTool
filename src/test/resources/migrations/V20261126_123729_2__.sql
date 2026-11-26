DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS reporting_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(dept_id),
    total_hours_estimated INTEGER,
    priority_level INTEGER
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    notes TEXT
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assignment_date DATE DEFAULT CURRENT_DATE
);
CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON tasks TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO employee_role;
INSERT INTO departments (dept_id, dept_name, dept_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, dept_location, budget) VALUES (2, 'Human Resources', 'Building B', 150000.00);
INSERT INTO departments (dept_id, dept_name, dept_location, budget) VALUES (3, 'Marketing', 'Building C', 200000.00);
INSERT INTO departments (dept_id, dept_name, dept_location, budget) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 85000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 75000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 60000, 2);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (104, 'David', 'Wilson', 'david@company.com', 95000, 3);
INSERT INTO projects (project_id, project_name, status, department_id, total_hours_estimated) VALUES (1, 'Cloud Migration', 'In Progress', 1, 1200);
INSERT INTO projects (project_id, project_name, status, department_id, total_hours_estimated) VALUES (2, 'HR Portal Update', 'Planning', 2, 400);
INSERT INTO projects (project_id, project_name, status, department_id, total_hours_estimated) VALUES (3, 'Summer Campaign', 'Active', 3, 600);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, complexity_score) VALUES (1001, 1, 'Refactor Database Schema', 101, 8);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, complexity_score) VALUES (1002, 1, 'API Documentation', 102, 3);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, complexity_score) VALUES (1003, 2, 'Design User Dashboard', 103, 5);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name) VALUES (1, 1, 101, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name) VALUES (2, 1, 102, 'Developer');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name) VALUES (3, 2, 103, 'HR Coordinator');
ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE tasks ADD COLUMN severity_indicator VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN office_room_number INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN peer_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN utilization_percentage INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE tasks ADD COLUMN escalation_path VARCHAR(200);
ALTER TABLE project_assignments ADD COLUMN approval_date DATE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contingency_budget NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN archived_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN comment_text TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE tasks ADD COLUMN expected_hours_remaining INTEGER;
ALTER TABLE project_assignments ADD COLUMN review_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN stakeholder_group VARCHAR(200);
ALTER TABLE tasks ADD COLUMN automated_testing_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN training_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN phase_id INTEGER;
ALTER TABLE tasks ADD COLUMN quality_assurance_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hours_logged_total INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN vendor_contact_id INTEGER;
ALTER TABLE tasks ADD COLUMN bug_tracking_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN team_id INTEGER;
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(100);
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE projects ADD COLUMN regulatory_compliance_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN head_count_quota INTEGER;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE tasks ADD COLUMN priority_sequence INTEGER;
ALTER TABLE project_assignments ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN business_unit_type VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_profile_url TEXT;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE tasks ADD COLUMN subtask_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE departments ADD COLUMN overhead_rate NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN bank_account_reference VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN blockers_found INTEGER;
ALTER TABLE project_assignments ADD COLUMN exit_interview_date DATE;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_methodology VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN workspace_location VARCHAR(100);
ALTER TABLE departments ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN payroll_frequency VARCHAR(50);
ALTER TABLE projects ADD COLUMN objective_statement TEXT;
ALTER TABLE tasks ADD COLUMN last_status_update TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN equipment_issued_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN target_market VARCHAR(100);
ALTER TABLE employees ADD COLUMN tax_identification_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_impact_score INTEGER;
ALTER TABLE tasks ADD COLUMN audit_log_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN work_from_home_days INTEGER;
ALTER TABLE departments ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE employees ADD COLUMN pension_scheme_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN access_key_id VARCHAR(50)