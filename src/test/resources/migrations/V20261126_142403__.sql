DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS task_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS dev_user_alpha;
DROP USER IF EXISTS dev_user_beta;
CREATE USER dev_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dept_id INTEGER REFERENCES departments(dept_id),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(20)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER
);
CREATE TABLE task_metadata (
    task_id INTEGER PRIMARY KEY,
    description TEXT,
    priority_weight INTEGER,
    complexity_score INTEGER,
    requires_approval BOOLEAN
);
CREATE TABLE employee_tasks (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES task_metadata(task_id),
    assigned_date DATE,
    due_date DATE,
    completion_percentage INTEGER
);
CREATE TABLE project_assignments (
    link_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(200),
    hours_allocated INTEGER
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO dev_user_alpha;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO dev_user_beta;
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (2, 'Design', 'Building B', 200000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (3, 'HR', 'Building C', 100000.00);
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, hire_date, salary, status) VALUES (101, 'Alice', 'Smith', 1, 'alice@corp.com', '2020-01-15', 95000, 'active');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, hire_date, salary, status) VALUES (102, 'Bob', 'Jones', 1, 'bob@corp.com', '2021-03-22', 85000, 'active');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, hire_date, salary, status) VALUES (103, 'Charlie', 'Brown', 2, 'charlie@corp.com', '2022-06-10', 75000, 'active');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level) VALUES (500, 'Migration Alpha', '2023-01-01', '2024-01-01', 101, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level) VALUES (501, 'UI Overhaul', '2023-02-01', '2023-08-01', 103, 2);
INSERT INTO task_metadata (task_id, description, priority_weight, complexity_score, requires_approval) VALUES (9001, 'Database Schema Setup', 10, 5, TRUE);
INSERT INTO task_metadata (task_id, description, priority_weight, complexity_score, requires_approval) VALUES (9002, 'Unit Testing', 8, 3, FALSE);
INSERT INTO task_metadata (task_id, description, priority_weight, complexity_score, requires_approval) VALUES (9003, 'Frontend Assets', 7, 4, TRUE);
INSERT INTO employee_tasks (emp_id, task_id, assigned_date, due_date, completion_percentage) VALUES (101, 9001, '2023-01-05', '2023-02-05', 100);
INSERT INTO employee_tasks (emp_id, task_id, assigned_date, due_date, completion_percentage) VALUES (102, 9002, '2023-01-10', '2023-02-10', 50);
INSERT INTO employee_tasks (emp_id, task_id, assigned_date, due_date, completion_percentage) VALUES (103, 9003, '2023-02-15', '2023-03-15', 20);
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) VALUES (500, 101, 'Lead Architect', 160);
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) VALUES (500, 102, 'Backend Developer', 120);
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) VALUES (501, 103, 'UI Specialist', 80);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE task_metadata ADD COLUMN category VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN notes TEXT;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'active';
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE task_metadata ALTER COLUMN priority_weight SET DEFAULT 1;
ALTER TABLE project_assignments ALTER COLUMN hours_allocated SET DEFAULT 0;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE task_metadata ALTER COLUMN description SET NOT NULL;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE task_metadata ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN priority_label VARCHAR(10);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN active_since DATE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE task_metadata ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE task_metadata ADD COLUMN archived_date DATE;
ALTER TABLE employee_tasks ADD COLUMN blockers_present BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN access_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN site_code VARCHAR(10);
ALTER TABLE task_metadata ADD COLUMN internal_id VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE task_metadata ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employee_tasks ADD COLUMN severity_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN reported_date DATE;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE task_metadata ADD COLUMN source_module VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN reassign_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN approval_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN LinkedIn_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE task_metadata ADD COLUMN version_number VARCHAR(10);
ALTER TABLE employee_tasks ADD COLUMN resolution_date DATE;
ALTER TABLE project_assignments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE departments ADD COLUMN local_currency VARCHAR(5);
ALTER TABLE task_metadata ADD COLUMN impact_score INTEGER;
ALTER TABLE employee_tasks ADD COLUMN error_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN completion_date DATE;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE task_metadata ADD COLUMN reference_link VARCHAR(255);
ALTER TABLE employee_tasks ADD COLUMN quality_check_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN internal_project_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE projects ADD COLUMN objective_summary TEXT;
ALTER TABLE departments ADD COLUMN is_virtual BOOLEAN DEFAULT FALSE;
ALTER TABLE task_metadata ADD COLUMN dependency_list TEXT;
ALTER TABLE employee_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN client_visible BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_capacity INTEGER;
ALTER TABLE task_metadata ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN environment_target VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE task_metadata ADD COLUMN validation_rules TEXT;
ALTER TABLE employee_tasks ADD COLUMN ticket_system_reference VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN department_cost_center VARCHAR(20);
ALTER TABLE employees ADD COLUMN performance_rating_latest INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE task_metadata ADD COLUMN legacy_code_ref VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN manual_override BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN task_authorization_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase_lifecycle_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN primary_language VARCHAR(20);
ALTER TABLE task_metadata ADD COLUMN maintenance_window_id VARCHAR(20);
ALTER TABLE employee_tasks ADD COLUMN performance_baseline_metric NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN time_reporting_method VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN deployment_strategy VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(10);
ALTER TABLE task_metadata ADD COLUMN complexity_multiplier NUMERIC(3, 2);
ALTER TABLE employee_tasks ADD COLUMN final_verification_date DATE;
ALTER TABLE project_assignments ADD COLUMN labor_grade VARCHAR(10)