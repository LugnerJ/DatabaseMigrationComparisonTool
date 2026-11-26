DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS worker_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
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
    job_title VARCHAR(50),
    phone_number VARCHAR(20),
    address_line1 TEXT,
    city VARCHAR(50),
    zip_code VARCHAR(10)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    description TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(100),
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline DATE,
    completion_percentage INTEGER,
    notes TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(100),
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE worker_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO worker_role;
GRANT SELECT, UPDATE(completion_percentage, notes) ON project_tasks TO worker_role;
GRANT SELECT ON projects TO worker_role;

GRANT manager_role TO app_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Chicago', 150000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000.00, 1, 'Senior Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 92000.00, 1, 'Team Lead');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (3, 'Alice', 'Brown', 'alice.brown@corp.com', '2019-11-05', 70000.00, 2, 'Specialist');

INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, budget_allocated) VALUES (101, 'Cloud Migration', '2023-06-01', '2024-06-01', 'In Progress', 1, 100000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, budget_allocated) VALUES (102, 'Brand Overhaul', '2023-09-01', '2024-03-01', 'Planning', 2, 50000.00);

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, completion_percentage) VALUES (1, 101, 'Setup VPC', 1, '2023-07-01', 100);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, completion_percentage) VALUES (2, 101, 'Migrate Databases', 2, '2023-12-01', 45);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, completion_percentage) VALUES (3, 102, 'Design Logo', 3, '2023-10-01', 80);

INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description, hours_allocated) VALUES (1, 1, 101, 'Developer', 160);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description, hours_allocated) VALUES (2, 2, 101, 'Lead', 80);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description, hours_allocated) VALUES (3, 3, 102, 'Creative', 120);

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(20) DEFAULT 'Junior';
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN division VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3,2);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN max_headcount INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN remote_worker BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN audit_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN billable_hours BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN education_degree VARCHAR(100);
ALTER TABLE departments ADD COLUMN office_building_id VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_hours NUMERIC(10,2);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN rate_per_hour NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN safety_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(30);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN override_rate BOOLEAN;
ALTER TABLE employees ADD COLUMN home_office_allowance BOOLEAN;
ALTER TABLE departments ADD COLUMN energy_efficiency_score NUMERIC(5,2);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE projects ADD COLUMN technical_debt_index NUMERIC(5,2);
ALTER TABLE project_assignments ADD COLUMN project_phase VARCHAR(20);
ALTER TABLE employees ADD COLUMN language_proficiency TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN customer_satisfaction_target NUMERIC(5,2);
ALTER TABLE project_assignments ADD COLUMN is_subcontractor BOOLEAN;
ALTER TABLE employees ADD COLUMN vacation_days_remaining INTEGER;
ALTER TABLE departments ADD COLUMN parking_spaces_allocated INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN environmental_impact_rating NUMERIC(5,2);
ALTER TABLE project_assignments ADD COLUMN task_priority_override INTEGER;
ALTER TABLE employees ADD COLUMN disciplinary_record_count INTEGER;
ALTER TABLE departments ADD COLUMN waste_management_rating NUMERIC(5,2);
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE projects ADD COLUMN legal_clearance_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN labor_union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN rollback_plan_attached BOOLEAN;
ALTER TABLE projects ADD COLUMN contingency_plan_file_path VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN public_access_allowed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_date DATE;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN gym_membership_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN visitor_checkin_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN auto_close_after_completion BOOLEAN;
ALTER TABLE projects ADD COLUMN external_auditor_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN travel_allowance_currency VARCHAR(5);
ALTER TABLE employees ADD COLUMN favorite_color VARCHAR(20);
ALTER TABLE departments ADD COLUMN smoking_area_proximity VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN log_retention_days INTEGER;
ALTER TABLE projects ADD COLUMN documentation_completeness_percent NUMERIC(5,2);
ALTER TABLE project_assignments ADD COLUMN daily_standup_participation BOOLEAN;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE departments ADD COLUMN net_zero_status BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN estimated_memory_usage_mb NUMERIC(10,2);
ALTER TABLE projects ADD COLUMN archive_ready BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN tool_access_level INTEGER;
ALTER TABLE employees ADD COLUMN social_security_number_masked VARCHAR(20);
ALTER TABLE departments ADD COLUMN renovation_last_date DATE;
ALTER TABLE project_tasks ADD COLUMN timeout_threshold_seconds INTEGER;
ALTER TABLE projects ADD COLUMN sustainability_score NUMERIC(5,2);
ALTER TABLE project_assignments ADD COLUMN desk_location_id VARCHAR(10);
ALTER TABLE employees ADD COLUMN t_shirt_size VARCHAR(5);
ALTER TABLE departments ADD COLUMN water_usage_liters_per_day NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN error_threshold_percent NUMERIC(5,2);
ALTER TABLE projects ADD COLUMN compliance_standard_id VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN internet_bandwidth_requirement_mbps INTEGER;
ALTER TABLE employees ADD COLUMN vehicle_plate_number VARCHAR(15);
ALTER TABLE departments ADD COLUMN lighting_system_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN parallel_execution_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN data_sovereignty_region VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN keyboard_layout_preference VARCHAR(20);
ALTER TABLE employees ADD COLUMN mental_health_days_used INTEGER;
ALTER TABLE departments ADD COLUMN furniture_asset_ids TEXT;
ALTER TABLE project_tasks ADD COLUMN automated_testing_suite_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN export_control_category VARCHAR(20)