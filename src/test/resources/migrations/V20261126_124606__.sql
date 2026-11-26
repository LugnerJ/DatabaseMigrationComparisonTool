DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_role;
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT manager_role TO developer_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 5000000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'London', 2000000);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Tokyo', 3000000);

INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Alice', 'Smith', 'alice@company.com', 85000, 1);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Bob', 'Jones', 'bob@company.com', 75000, 1);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', 95000, 2);

INSERT INTO projects (project_name, start_date, end_date, manager_id, status, priority) VALUES ('Alpha', '2023-01-01', '2023-12-31', 1, 'active', 1);
INSERT INTO projects (project_name, start_date, end_date, manager_id, status, priority) VALUES ('Beta', '2023-06-01', '2024-06-01', 3, 'planned', 2);

INSERT INTO project_members (project_id, emp_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, emp_id, role) VALUES (1, 2, 'Developer');

INSERT INTO project_tasks (project_id, title, description, assigned_to, deadline, is_completed) VALUES (1, 'Setup DB', 'Initialize schema', 1, '2023-02-01', TRUE);
INSERT INTO project_tasks (project_id, title, description, assigned_to, deadline, is_completed) VALUES (1, 'Build API', 'Create REST endpoints', 2, '2023-03-01', FALSE);
INSERT INTO project_tasks (project_id, title, description, assigned_to, deadline, is_completed) VALUES (2, 'Market Research', 'Analyze competitors', 3, '2023-07-01', FALSE);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN;
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN vacation_notice BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN risk_assessment TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE departments ADD COLUMN company_branch VARCHAR(50);
ALTER TABLE departments ADD COLUMN max_headcount INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN tech_stack_primary VARCHAR(50);
ALTER TABLE projects ADD COLUMN tech_stack_secondary VARCHAR(50);
ALTER TABLE project_members ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE project_members ADD COLUMN device_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN parking_spot_count INTEGER;
ALTER TABLE employees ADD COLUMN retirement_fund_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN kpi_goal_target INTEGER;
ALTER TABLE projects ADD COLUMN failure_rate_prediction NUMERIC(5,2);
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE departments ADD COLUMN room_count INTEGER;
ALTER TABLE departments ADD COLUMN has_cafeteria BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN linkedin_profile TEXT;
ALTER TABLE projects ADD COLUMN github_repo_url TEXT;
ALTER TABLE projects ADD COLUMN slack_channel_name VARCHAR(50);
ALTER TABLE project_members ADD COLUMN laptop_serial_number VARCHAR(50);
ALTER TABLE project_members ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE departments ADD COLUMN wifi_ssid VARCHAR(50);
ALTER TABLE departments ADD COLUMN fire_safety_rating INTEGER;
ALTER TABLE employees ADD COLUMN fitness_allowance_enrolled BOOLEAN;
ALTER TABLE employees ADD COLUMN gym_membership_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(50);
ALTER TABLE projects ADD COLUMN partner_org_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN badge_access_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN key_card_active BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN bug_ticket_ref VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN test_coverage_pct INTEGER;
ALTER TABLE departments ADD COLUMN inventory_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN facility_manager_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN number_of_dependents INTEGER;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_members ADD COLUMN language_spoken VARCHAR(50);
ALTER TABLE project_members ADD COLUMN timezone_offset VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN approval_date DATE;
ALTER TABLE project_tasks ADD COLUMN archive_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN maintenance_schedule_date DATE;
ALTER TABLE departments ADD COLUMN energy_efficiency_score INTEGER;
ALTER TABLE employees ADD COLUMN skill_level INTEGER;
ALTER TABLE employees ADD COLUMN certifications_list TEXT;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN feedback_score_avg NUMERIC(4,2);
ALTER TABLE project_members ADD COLUMN work_hours_daily_avg NUMERIC(4,2);
ALTER TABLE project_members ADD COLUMN remote_vpn_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN severity_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billed BOOLEAN;
ALTER TABLE departments ADD COLUMN cleaning_service_vendor VARCHAR(50);
ALTER TABLE departments ADD COLUMN access_card_required BOOLEAN;
ALTER TABLE employees ADD COLUMN parking_permit_no VARCHAR(20);
ALTER TABLE employees ADD COLUMN work_anniversary DATE;
ALTER TABLE projects ADD COLUMN market_segment VARCHAR(50);
ALTER TABLE projects ADD COLUMN regulatory_compliance_tag VARCHAR(50);
ALTER TABLE project_members ADD COLUMN emergency_contact_relation VARCHAR(20);
ALTER TABLE project_members ADD COLUMN blood_type_on_file VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN peer_reviewer_id INTEGER;
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE departments ADD COLUMN next_audit_date DATE;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN sick_days_used INTEGER;
ALTER TABLE projects ADD COLUMN proposal_doc_ref TEXT;
ALTER TABLE projects ADD COLUMN contract_value_total NUMERIC(15,2);
ALTER TABLE project_members ADD COLUMN skill_set_array TEXT;
ALTER TABLE project_members ADD COLUMN software_licenses_assigned TEXT;
ALTER TABLE project_tasks ADD COLUMN compliance_check_passed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN reviewer_comments TEXT