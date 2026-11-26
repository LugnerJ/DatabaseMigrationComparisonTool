DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    hours_worked NUMERIC(5, 2) DEFAULT 0
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO intern_user;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks, project_assignments TO developer_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT developer_role TO intern_user;

INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 'New York', CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Design', 250000.00, 'San Francisco', CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (3, 'Marketing', 300000.00, 'Chicago', CURRENT_TIMESTAMP, TRUE);

INSERT INTO employees VALUES (101, 1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000.00, 'Lead Dev');
INSERT INTO employees VALUES (102, 1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 80000.00, 'Junior Dev');
INSERT INTO employees VALUES (103, 2, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-10', 85000.00, 'UI Designer');
INSERT INTO employees VALUES (104, 3, 'Diana', 'Prince', 'diana@company.com', '2022-07-01', 75000.00, 'Content Lead');

INSERT INTO projects VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 100000.00, 'active');
INSERT INTO projects VALUES (502, 'Brand Refresh', '2023-06-01', '2023-09-30', 50000.00, 'active');

INSERT INTO project_tasks VALUES (1001, 501, 'Setup Terraform', 1, 101, '2023-02-01', TRUE);
INSERT INTO project_tasks VALUES (1002, 501, 'Configure AWS', 2, 102, '2023-03-01', FALSE);
INSERT INTO project_tasks VALUES (1003, 502, 'Create Logos', 1, 103, '2023-07-15', FALSE);
INSERT INTO project_tasks VALUES (1004, 502, 'Social Media Kit', 2, 104, '2023-08-01', FALSE);

INSERT INTO project_assignments VALUES (9001, 501, 101, 'Architect', 120.5);
INSERT INTO project_assignments VALUES (9002, 501, 102, 'Implementer', 150.0);
INSERT INTO project_assignments VALUES (9003, 502, 103, 'Designer', 95.0);
INSERT INTO project_assignments VALUES (9004, 502, 104, 'Copywriter', 80.0);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(6, 2);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholder_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE departments ADD COLUMN conference_room_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN internal_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE employees ADD COLUMN github_profile VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN hourly_rate_override NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN benefit_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_segment VARCHAR(50);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN bug_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN evaluation_score NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_arrangement VARCHAR(50);
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE departments ADD COLUMN primary_contact_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN slack_channel VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN automated_test_coverage NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN refactor_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN team_alias VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_residency VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN server_cluster_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN printer_ip VARCHAR(20);
ALTER TABLE departments ADD COLUMN key_access_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN epic_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN resource_allocation_percentage NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN availability_calendar_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_office_equipment_grant NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN sprint_duration_weeks INTEGER;
ALTER TABLE projects ADD COLUMN feedback_score NUMERIC(3, 2);
ALTER TABLE departments ADD COLUMN cleaning_schedule_day VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_plan_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN time_off_taken_hours NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN onboarding_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN primary_skill_set TEXT;
ALTER TABLE employees ADD COLUMN secondary_skill_set TEXT;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN revenue_projection NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN parking_spot_count INTEGER;
ALTER TABLE departments ADD COLUMN security_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE project_assignments ADD COLUMN project_access_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN secret_key_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN clearance_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN citizenship_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_manager_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN review_by_date DATE;
ALTER TABLE project_tasks ADD COLUMN assignee_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN performance_rating_history TEXT;
ALTER TABLE project_assignments ADD COLUMN training_requirements TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_relationship VARCHAR(50);
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN integration_points TEXT;
ALTER TABLE departments ADD COLUMN maintenance_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN visitor_policy_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN deployment_date DATE;
ALTER TABLE project_tasks ADD COLUMN environment_target VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN project_role_description TEXT;
ALTER TABLE project_assignments ADD COLUMN bonus_tier INTEGER;
ALTER TABLE employees ADD COLUMN parking_permit_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN fire_safety_officer VARCHAR(100);
ALTER TABLE departments ADD COLUMN evacuation_assembly_point VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN related_ticket_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN automated_deploy_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN billing_category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hourly_billable_rate NUMERIC(10, 2)