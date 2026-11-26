DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocation INTEGER,
    status VARCHAR(20) DEFAULT 'planned'
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    priority INTEGER,
    due_date TIMESTAMP
);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 200000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'John', 'Doe', 'jdoe@example.com', 1, '2020-01-15', 80000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Jane', 'Smith', 'jsmith@example.com', 2, '2021-03-22', 75000);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget_allocation) VALUES (500, 'Data Migration', '2023-01-01', '2023-12-31', 100000);
INSERT INTO project_members (member_id, project_id, emp_id, role) VALUES (1, 500, 101, 'Lead Developer');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority) VALUES (9001, 500, 101, 'Define schema', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority) VALUES (9002, 500, 101, 'Implement auth', 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority) VALUES (9003, 500, 101, 'Configure CI/CD', 3);
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN audit_log TEXT;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE employees ALTER COLUMN active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'planned';
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_members ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN head_of_dept VARCHAR(100);
ALTER TABLE departments ADD COLUMN regional_office VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN office_capacity INTEGER;
ALTER TABLE departments ADD COLUMN has_parking BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN languages_spoken TEXT;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN project_manager VARCHAR(100);
ALTER TABLE projects ADD COLUMN target_audience VARCHAR(100);
ALTER TABLE projects ADD COLUMN kpi_metric_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN kpi_threshold INTEGER;
ALTER TABLE projects ADD COLUMN vendor_contact VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE project_tasks ADD COLUMN final_approval_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE departments ADD COLUMN audit_frequency_days INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN compliance_officer VARCHAR(100);
ALTER TABLE departments ADD COLUMN data_security_level INTEGER;
ALTER TABLE employees ADD COLUMN access_level_id INTEGER;
ALTER TABLE employees ADD COLUMN disciplinary_record_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN base_tax_rate NUMERIC(5, 4);
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN maintenance_window_start TIMESTAMP;
ALTER TABLE projects ADD COLUMN maintenance_window_end TIMESTAMP;
ALTER TABLE projects ADD COLUMN server_cluster_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN dev_environment_url TEXT;
ALTER TABLE projects ADD COLUMN qa_environment_url TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_tester_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN deployment_gate_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN iso_certification_date DATE;
ALTER TABLE departments ADD COLUMN iso_renewal_date DATE;
ALTER TABLE departments ADD COLUMN internal_audit_score INTEGER;
ALTER TABLE departments ADD COLUMN environmental_impact_rating VARCHAR(10);
ALTER TABLE departments ADD COLUMN waste_reduction_target_percent INTEGER;
ALTER TABLE employees ADD COLUMN vision_plan_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN dental_plan_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN life_insurance_beneficiary VARCHAR(100);
ALTER TABLE employees ADD COLUMN stock_option_grant_date DATE;
ALTER TABLE employees ADD COLUMN stock_vesting_schedule TEXT;
ALTER TABLE projects ADD COLUMN legal_clearance_date DATE;
ALTER TABLE projects ADD COLUMN ip_rights_holder VARCHAR(100);
ALTER TABLE projects ADD COLUMN patent_filing_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN license_expiration_date DATE;
ALTER TABLE projects ADD COLUMN primary_technology_stack TEXT;
ALTER TABLE project_tasks ADD COLUMN refactor_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN legacy_system_ref VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN api_endpoint_target VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN unit_test_coverage_percent INTEGER;
ALTER TABLE project_tasks ADD COLUMN architectural_impact_score INTEGER;