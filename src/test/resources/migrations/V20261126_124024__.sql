DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    headcount_limit INTEGER
);

CREATE TABLE employee_profiles (
    employee_id INTEGER PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50),
    years_of_experience INTEGER,
    remote_eligible BOOLEAN DEFAULT FALSE,
    emergency_contact VARCHAR(255),
    technical_rating INTEGER,
    certification_level VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_title VARCHAR(500) NOT NULL,
    start_date DATE,
    deadline_date DATE,
    priority_level INTEGER,
    status_code VARCHAR(20),
    project_owner_id INTEGER REFERENCES employee_profiles(employee_id),
    estimated_cost NUMERIC(15, 2),
    actual_cost NUMERIC(15, 2),
    is_confidential BOOLEAN DEFAULT FALSE,
    project_scope TEXT,
    client_name VARCHAR(255),
    completion_percentage REAL
);

CREATE TABLE project_members (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_profiles(employee_id),
    role_assignment VARCHAR(100),
    hours_allocated INTEGER,
    joined_date DATE,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employee_profiles(employee_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    notes TEXT,
    priority_weight FLOAT,
    verification_required BOOLEAN DEFAULT TRUE,
    dependency_task_id INTEGER
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_profiles TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (department_id, department_name, office_location, budget_allocation, headcount_limit) VALUES (1, 'Engineering', 'Building A', 5000000.00, 100);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation, headcount_limit) VALUES (2, 'Sales', 'Building B', 2000000.00, 50);

INSERT INTO employee_profiles (employee_id, full_name, email, hire_date, salary, department_id, status, years_of_experience) VALUES (101, 'Alice Smith', 'alice@company.com', '2020-01-15', 85000.00, 1, 'Active', 5);
INSERT INTO employee_profiles (employee_id, full_name, email, hire_date, salary, department_id, status, years_of_experience) VALUES (102, 'Bob Jones', 'bob@company.com', '2019-05-20', 75000.00, 2, 'Active', 4);

INSERT INTO projects (project_id, project_title, start_date, deadline_date, priority_level, status_code, project_owner_id) VALUES (5001, 'Migration Project', '2023-01-01', '2023-12-31', 1, 'IN_PROGRESS', 101);
INSERT INTO projects (project_id, project_title, start_date, deadline_date, priority_level, status_code, project_owner_id) VALUES (5002, 'Sales Outreach', '2023-02-01', '2023-06-01', 2, 'PLANNED', 102);

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, complexity_score) VALUES (9001, 5001, 'Database Schema Setup', 101, '2023-03-01 12:00:00', 8);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, complexity_score) VALUES (9002, 5001, 'API Integration', 101, '2023-04-01 12:00:00', 9);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, complexity_score) VALUES (9003, 5002, 'Contact List Export', 102, '2023-03-15 09:00:00', 3);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN secondary_location VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN social_security_hash VARCHAR(64);
ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE projects ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_hours REAL;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_date TIMESTAMP;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN vacation_days_blocked INTEGER;
ALTER TABLE project_members ADD COLUMN primary_skill_tag VARCHAR(50);
ALTER TABLE project_members ADD COLUMN secondary_skill_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN license_key VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_end DATE;
ALTER TABLE departments ADD COLUMN is_remote_first BOOLEAN;
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE departments ADD COLUMN support_phone VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN tax_residency_country VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN previous_salary NUMERIC(12, 2);
ALTER TABLE employee_profiles ADD COLUMN termination_date DATE;
ALTER TABLE project_tasks ADD COLUMN original_due_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_automated BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN hardware_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN software_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN environment_scope VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN test_coverage_pct REAL;
ALTER TABLE project_tasks ADD COLUMN jira_ticket_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN billing_rate_hourly NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN account_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN sales_region VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN exchange_rate_lock NUMERIC(10, 6);
ALTER TABLE projects ADD COLUMN is_public_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN marketing_campaign_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN launch_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN retirement_date TIMESTAMP;
ALTER TABLE project_members ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE project_members ADD COLUMN project_access_token VARCHAR(255);
ALTER TABLE project_members ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE project_members ADD COLUMN authentication_method VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hardware_assigned VARCHAR(255);
ALTER TABLE project_members ADD COLUMN laptop_serial_number VARCHAR(100);
ALTER TABLE project_members ADD COLUMN building_access_card_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN dietary_restriction VARCHAR(255);
ALTER TABLE project_members ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE project_members ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE project_members ADD COLUMN background_check_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN background_check_date DATE;
ALTER TABLE project_members ADD COLUMN performance_review_score REAL;
ALTER TABLE project_members ADD COLUMN mentor_id INTEGER;
ALTER TABLE project_members ADD COLUMN mentee_id INTEGER;
ALTER TABLE project_members ADD COLUMN time_zone VARCHAR(100);
ALTER TABLE project_members ADD COLUMN work_pattern_id INTEGER;
ALTER TABLE project_members ADD COLUMN team_name VARCHAR(100);
ALTER TABLE project_members ADD COLUMN squad_id INTEGER;
ALTER TABLE project_members ADD COLUMN tribe_id INTEGER;
ALTER TABLE project_members ADD COLUMN business_unit_id INTEGER;
ALTER TABLE project_members ADD COLUMN division_id INTEGER;
ALTER TABLE project_members ADD COLUMN cost_center_id VARCHAR(50)