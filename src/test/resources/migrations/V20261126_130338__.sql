DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_admin;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_user_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location_code INTEGER,
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary_grade INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    lead_emp_id INTEGER REFERENCES employee_profiles(emp_id),
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE project_members (
    membership_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_profiles(emp_id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employee_profiles(emp_id),
    due_date DATE,
    estimated_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    severity_score INTEGER
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;

INSERT INTO departments (dept_id, dept_name, location_code, budget_allocation) VALUES (1, 'Engineering', 101, 500000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_allocation) VALUES (2, 'Design', 102, 250000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_allocation) VALUES (3, 'HR', 103, 100000.00);

INSERT INTO employee_profiles (emp_id, first_name, last_name, email, dept_id, hire_date, salary_grade) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 5);
INSERT INTO employee_profiles (emp_id, first_name, last_name, email, dept_id, hire_date, salary_grade) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 4);
INSERT INTO employee_profiles (emp_id, first_name, last_name, email, dept_id, hire_date, salary_grade) VALUES (103, 'Charlie', 'Davis', 'charlie@company.com', 2, '2019-11-05', 3);

INSERT INTO projects (project_id, project_name, start_date, end_date, lead_emp_id, status, priority_level) VALUES (501, 'Core Migration', '2023-01-01', '2023-12-31', 101, 'Active', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, lead_emp_id, status, priority_level) VALUES (502, 'UI Overhaul', '2023-06-01', '2024-06-01', 103, 'Planned', 2);

INSERT INTO project_members (membership_id, project_id, emp_id, role_description) VALUES (1001, 501, 101, 'Lead Architect');
INSERT INTO project_members (membership_id, project_id, emp_id, role_description) VALUES (1002, 501, 102, 'Database Engineer');
INSERT INTO project_members (membership_id, project_id, emp_id, role_description) VALUES (1003, 502, 103, 'Lead Designer');

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours, severity_score) VALUES (9001, 501, 'Setup Database Schema', 102, '2023-02-01', 40, 10);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours, severity_score) VALUES (9002, 501, 'Optimize Indexing', 101, '2023-03-01', 20, 8);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours, severity_score) VALUES (9003, 502, 'Create Wireframes', 103, '2023-07-01', 60, 5);

ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN internal_phone_extension VARCHAR(10);
ALTER TABLE employee_profiles ADD COLUMN personal_bio TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN cost_estimate NUMERIC(12, 2);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN client_contact_name VARCHAR(150);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE employee_profiles ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN;
ALTER TABLE project_members ADD COLUMN vacation_approval_id INTEGER;
ALTER TABLE project_members ADD COLUMN hardware_requirements TEXT;
ALTER TABLE projects ADD COLUMN legal_compliance_check BOOLEAN;
ALTER TABLE projects ADD COLUMN project_domain VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN skill_set TEXT;
ALTER TABLE employee_profiles ADD COLUMN certification_status TEXT;
ALTER TABLE departments ADD COLUMN max_occupancy INTEGER;
ALTER TABLE departments ADD COLUMN power_consumption_kwh NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN resolution_steps TEXT;
ALTER TABLE project_tasks ADD COLUMN bug_tracking_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN workspace_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN equipment_issued BOOLEAN;
ALTER TABLE projects ADD COLUMN steering_committee_members TEXT;
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE employee_profiles ADD COLUMN office_building_code VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE departments ADD COLUMN primary_product_line VARCHAR(100);
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE project_tasks ADD COLUMN automated_test_coverage BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sprint_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN entry_badge_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN archival_date DATE;
ALTER TABLE projects ADD COLUMN post_mortem_report_id VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN previous_employer VARCHAR(150);
ALTER TABLE employee_profiles ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN vendor_contact_list TEXT;
ALTER TABLE departments ADD COLUMN security_zone_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN cross_team_dependency_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN qa_approval_timestamp TIMESTAMP;
ALTER TABLE project_members ADD COLUMN travel_allowance_amount NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN meal_plan_subscription BOOLEAN;
ALTER TABLE projects ADD COLUMN marketing_launch_date DATE;
ALTER TABLE projects ADD COLUMN social_media_campaign_id VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN github_username VARCHAR(100);
ALTER TABLE departments ADD COLUMN energy_efficiency_rating VARCHAR(10);
ALTER TABLE departments ADD COLUMN climate_control_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN tech_debt_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN feature_flag_key VARCHAR(100);
ALTER TABLE project_members ADD COLUMN library_access_code VARCHAR(50);
ALTER TABLE project_members ADD COLUMN locker_assignment VARCHAR(20);