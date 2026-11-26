DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(emp_id),
    priority INTEGER DEFAULT 1,
    description TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER DEFAULT 0,
    is_critical BOOLEAN DEFAULT FALSE,
    notes TEXT
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT ON project_members TO manager_role;
GRANT manager_role TO analyst_user;
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000, 1, 'Senior Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 72000, 1, 'Junior Developer');
INSERT INTO projects (proj_id, project_name, start_date, status, manager_id, priority) VALUES (500, 'Cloud Migration', '2023-01-01', 'In Progress', 101, 5);
INSERT INTO projects (proj_id, project_name, start_date, status, manager_id, priority) VALUES (501, 'Brand Refresh', '2023-06-01', 'Planned', 101, 2);
INSERT INTO project_tasks (proj_id, task_name, assigned_to, deadline, estimated_hours, completion_percentage) VALUES (500, 'Define Architecture', 101, '2023-02-01', 40, 100);
INSERT INTO project_tasks (proj_id, task_name, assigned_to, deadline, estimated_hours, completion_percentage) VALUES (500, 'Provision Resources', 102, '2023-02-15', 20, 50);
INSERT INTO project_tasks (proj_id, task_name, assigned_to, deadline, estimated_hours, completion_percentage) VALUES (501, 'Market Research', 102, '2023-07-01', 30, 0);
INSERT INTO project_tasks (proj_id, task_name, assigned_to, deadline, estimated_hours, completion_percentage) VALUES (501, 'Design Logo', 101, '2023-08-01', 50, 0);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN cost_center_id INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20) DEFAULT 'MEDIUM';
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(20) DEFAULT 'PENDING';
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE project_members ADD COLUMN department_link INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN audit_trail TEXT;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN social_security_hash VARCHAR(255);
ALTER TABLE project_members ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(12, 2);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN dependencies_id INTEGER;
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(100);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN cost_allocation_key VARCHAR(50);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_members ADD COLUMN start_date DATE;
ALTER TABLE projects ADD COLUMN external_partner VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE projects ADD COLUMN board_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN validation_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN badge_number INTEGER;
ALTER TABLE project_members ADD COLUMN end_date DATE;
ALTER TABLE projects ADD COLUMN file_path_reference VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN worker_notes TEXT;
ALTER TABLE departments ADD COLUMN mail_stop VARCHAR(20);
ALTER TABLE projects ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE project_tasks ADD COLUMN quality_control_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN head_account_id INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE project_tasks ADD COLUMN recurring_pattern VARCHAR(50);
ALTER TABLE projects ADD COLUMN jira_ticket_link VARCHAR(500);
ALTER TABLE employees ADD COLUMN work_from_home_percentage INTEGER;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN impact_score INTEGER;
ALTER TABLE employees ADD COLUMN direct_report_count INTEGER;
ALTER TABLE projects ADD COLUMN approval_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN business_unit_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN target_group VARCHAR(100);
ALTER TABLE employees ADD COLUMN vacation_balance INTEGER;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE employees ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN server_cluster_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN escalation_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_assistant_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN tech_stack_id INTEGER;
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN language_proficiency TEXT;
ALTER TABLE project_tasks ADD COLUMN resource_group VARCHAR(100);
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(50);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE projects ADD COLUMN status_code INTEGER;
ALTER TABLE departments ADD COLUMN access_control_group VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE projects ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE projects ADD COLUMN auto_delete_date DATE;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE departments ADD COLUMN zone_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN total_budget_allocated NUMERIC(15,2);
ALTER TABLE employees ADD COLUMN skill_set_array TEXT;
ALTER TABLE project_tasks ADD COLUMN task_owner_id INTEGER;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE projects ADD COLUMN template_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN priority_weight FLOAT;
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN log_entry TEXT;
ALTER TABLE projects ADD COLUMN repo_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN task_tag_list TEXT;
ALTER TABLE projects ADD COLUMN deployment_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN power_consumption_unit VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN task_sequence_index INTEGER;
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(12,2);
ALTER TABLE projects ADD COLUMN owner_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN security_zone_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_log_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN migration_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN status_history_log TEXT;
ALTER TABLE project_tasks ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20)