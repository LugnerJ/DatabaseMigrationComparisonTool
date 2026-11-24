DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    salary INTEGER,
    hire_date DATE DEFAULT CURRENT_DATE,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_name VARCHAR(200) NOT NULL,
    deadline DATE,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON departments, employees, projects, project_members, project_tasks TO developer_role;
GRANT SELECT ON projects, project_tasks TO intern_user;

INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'Sales', 'Building B', 250000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (3, 'HR', 'Building C', 100000.00);

INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, job_title) VALUES (101, 1, 'Alice', 'Smith', 'alice@company.com', 85000, 'Lead Developer');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, job_title) VALUES (102, 1, 'Bob', 'Jones', 'bob@company.com', 75000, 'Developer');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, job_title) VALUES (103, 2, 'Charlie', 'Brown', 'charlie@company.com', 60000, 'Sales Rep');

INSERT INTO projects (proj_id, dept_id, project_name, start_date, status, priority) VALUES (1, 1, 'Database Migration', '2023-01-01', 'in-progress', 2);
INSERT INTO projects (proj_id, dept_id, project_name, start_date, status, priority) VALUES (2, 1, 'API Refactoring', '2023-02-15', 'planned', 1);

INSERT INTO project_members (member_id, proj_id, emp_id, role_name) VALUES (1, 1, 101, 'Lead');
INSERT INTO project_members (member_id, proj_id, emp_id, role_name) VALUES (2, 1, 102, 'Member');

INSERT INTO project_tasks (task_id, proj_id, task_name, deadline, estimated_hours) VALUES (1, 1, 'Setup Schema', '2023-03-01', 10);
INSERT INTO project_tasks (task_id, proj_id, task_name, deadline, estimated_hours) VALUES (2, 1, 'Run Migrations', '2023-03-15', 20);
INSERT INTO project_tasks (task_id, proj_id, task_name, deadline, estimated_hours) VALUES (3, 2, 'Draft Specs', '2023-04-01', 5);
INSERT INTO project_tasks (task_id, proj_id, task_name, deadline, estimated_hours) VALUES (4, 2, 'Create Documentation', '2023-04-15', 8);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(10);
ALTER TABLE departments ADD COLUMN tax_code VARCHAR(15);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12,2);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE employees ADD COLUMN department_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE departments ADD COLUMN head_office_city VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN github_handle VARCHAR(50);
ALTER TABLE departments ADD COLUMN reporting_line VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE employees ADD COLUMN certification_date DATE;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN resolution_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN dietary_restriction VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN testing_required BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN log_entry_id INTEGER;
ALTER TABLE employees ADD COLUMN skill_set VARCHAR(255);
ALTER TABLE departments ADD COLUMN maintenance_level INTEGER;
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN training_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN audit_date DATE;
ALTER TABLE projects ADD COLUMN oversight_committee VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3,2);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE employees ADD COLUMN insurance_provider VARCHAR(50);
ALTER TABLE departments ADD COLUMN room_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN backlog_priority INTEGER;
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE departments ADD COLUMN safety_rating INTEGER;
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER;
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(15);
ALTER TABLE departments ADD COLUMN secondary_location VARCHAR(50);
ALTER TABLE projects ADD COLUMN sub_project_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(10);
ALTER TABLE departments ADD COLUMN zone_assignment VARCHAR(10);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN peer_review_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN power_grid_id VARCHAR(10);
ALTER TABLE projects ADD COLUMN architecture_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN issue_tracking_link VARCHAR(255);
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN workflow_stage_id INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(10);
ALTER TABLE departments ADD COLUMN air_quality_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN validation_date DATE;
ALTER TABLE employees ADD COLUMN desk_location VARCHAR(20);
ALTER TABLE departments ADD COLUMN occupancy_limit INTEGER;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN code_repository_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN access_key_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN water_usage_id VARCHAR(10);
ALTER TABLE projects ADD COLUMN market_segment VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN approval_date DATE;
ALTER TABLE employees ADD COLUMN remote_vpn_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN emergency_exit_id VARCHAR(10);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN patch_version VARCHAR(10);
ALTER TABLE employees ADD COLUMN vacation_balance INTEGER;
ALTER TABLE departments ADD COLUMN cleaning_schedule_id VARCHAR(10);
ALTER TABLE projects ADD COLUMN regulatory_body VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN performance_baseline_id INTEGER;
ALTER TABLE employees ADD COLUMN sabbatical_start DATE;
ALTER TABLE departments ADD COLUMN janitor_id VARCHAR(10);
ALTER TABLE projects ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN sequence_number INTEGER;
ALTER TABLE employees ADD COLUMN medical_clearance_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN tenant_id VARCHAR(10);
ALTER TABLE projects ADD COLUMN service_level_agreement VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN facility_manager_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN release_cycle VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN feedback_loop_id INTEGER;
ALTER TABLE employees ADD COLUMN biometric_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN climate_zone_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN sustainability_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN deployment_date DATE;
ALTER TABLE employees ADD COLUMN background_check_date DATE;
ALTER TABLE departments ADD COLUMN accessibility_score INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(20)