DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    notes TEXT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    complexity_score INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    hours_allocated INTEGER,
    start_date DATE,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Building C', 150000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, '2020-01-15', 85000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 1, '2021-03-22', 92000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (103, 'Alice', 'Brown', 'abrown@corp.com', 2, '2019-11-05', 75000);

INSERT INTO projects (project_id, project_name, status, priority) VALUES (1, 'Cloud Migration', 'active', 5);
INSERT INTO projects (project_id, project_name, status, priority) VALUES (2, 'Brand Refresh', 'planning', 3);

INSERT INTO tasks (task_id, project_id, task_name, assigned_to, complexity_score) VALUES (1, 1, 'Database Schema Design', 101, 8);
INSERT INTO tasks (task_id, project_id, task_name, assigned_to, complexity_score) VALUES (2, 1, 'API Development', 102, 9);
INSERT INTO tasks (task_id, project_id, task_name, assigned_to, complexity_score) VALUES (3, 2, 'Logo Design', 103, 4);

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role, hours_allocated) VALUES (1, 1, 101, 'Lead Architect', 160);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role, hours_allocated) VALUES (2, 1, 102, 'Backend Dev', 120);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role, hours_allocated) VALUES (3, 2, 103, 'Designer', 80);

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(20) DEFAULT 'junior';
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN phase VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocked_by_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_emp_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN audit_trail_log TEXT;
ALTER TABLE tasks ADD COLUMN effort_estimate_hours INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN time_tracked_total INTEGER;
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN tag_labels TEXT[];
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN approved_by_id INTEGER;
ALTER TABLE employees ADD COLUMN github_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN overtime_hours INTEGER;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN business_unit_id INTEGER;
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE departments ADD COLUMN contact_extension INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN final_report_link TEXT;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE departments ADD COLUMN head_office_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_pronouns VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholders TEXT[];
ALTER TABLE tasks ADD COLUMN validation_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN secondary_lead_id INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE departments ADD COLUMN parking_spot_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN medical_notes TEXT;
ALTER TABLE projects ADD COLUMN archival_status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN issue_tracking_link TEXT;
ALTER TABLE departments ADD COLUMN security_level_access INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_rate_override NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN background_check_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE tasks ADD COLUMN task_type_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN vendor_contact_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN feature_flag_key VARCHAR(100);
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN equipment_inventory_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_rights_granted TEXT;
ALTER TABLE employees ADD COLUMN work_from_home_percentage INTEGER;
ALTER TABLE projects ADD COLUMN kpi_goal_metric VARCHAR(100);
ALTER TABLE tasks ADD COLUMN iteration_count INTEGER;
ALTER TABLE departments ADD COLUMN fire_safety_zone_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN vendor_service_level_agreement TEXT;
ALTER TABLE employees ADD COLUMN employee_handbook_signed_date DATE;
ALTER TABLE projects ADD COLUMN client_facing_name VARCHAR(200);
ALTER TABLE tasks ADD COLUMN feedback_summary TEXT;
ALTER TABLE departments ADD COLUMN key_card_access_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN manager_review_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN salary_review_date DATE;
ALTER TABLE projects ADD COLUMN cloud_infrastructure_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN automated_testing_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN mail_room_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN shadow_user_id INTEGER;
ALTER TABLE employees ADD COLUMN public_bio TEXT;
ALTER TABLE projects ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN jira_ticket_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN waste_disposal_bin_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN team_capacity_percent INTEGER;
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE projects ADD COLUMN dev_ops_lead_id INTEGER;
ALTER TABLE tasks ADD COLUMN critical_path_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN cafeteria_access_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_mentor_id INTEGER;
ALTER TABLE employees ADD COLUMN yearly_bonus_amount NUMERIC(12, 2);
ALTER TABLE projects ADD COLUMN sprint_velocity_avg INTEGER;
ALTER TABLE tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE departments ADD COLUMN emergency_exit_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN work_location_preference VARCHAR(20);
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE projects ADD COLUMN legacy_system_ref_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN error_log_path TEXT;
ALTER TABLE departments ADD COLUMN printer_ip_address VARCHAR(15);
ALTER TABLE project_assignments ADD COLUMN collaboration_tool_link TEXT;
ALTER TABLE employees ADD COLUMN exit_interview_summary TEXT;
ALTER TABLE projects ADD COLUMN marketing_campaign_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN deployment_version VARCHAR(20);
ALTER TABLE departments ADD COLUMN server_room_access_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN remote_hardware_assets_id VARCHAR(50)