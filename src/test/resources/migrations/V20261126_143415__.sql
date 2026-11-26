DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_role;
DROP ROLE IF EXISTS migration_user;

CREATE ROLE manager_role;
CREATE ROLE staff_role;
CREATE ROLE migration_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    salary NUMERIC(12, 2),
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    priority INT,
    due_date TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    project_id INT REFERENCES projects(project_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO staff_role;
GRANT SELECT ON employees TO staff_role;
GRANT SELECT ON projects TO staff_role;
GRANT SELECT ON tasks TO staff_role;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'London', 300000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Paris', 150000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 88000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, 72000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (104, 'David', 'Davis', 'david@company.com', 3, 65000.00);

INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 'active');
INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (5002, 'Brand Refresh', '2023-06-01', '2024-06-01', 'planned');

INSERT INTO tasks (task_id, project_id, task_description, priority, due_date) VALUES (10001, 5001, 'Setup cloud environment', 1, '2023-02-01 09:00:00');
INSERT INTO tasks (task_id, project_id, task_description, priority, due_date) VALUES (10002, 5001, 'Migrate databases', 1, '2023-05-01 17:00:00');
INSERT INTO tasks (task_id, project_id, task_description, priority, due_date) VALUES (10003, 5002, 'Design new logo', 2, '2023-07-01 12:00:00');

INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name) VALUES (1, 101, 5001, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name) VALUES (2, 102, 5001, 'Developer');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name) VALUES (3, 103, 5002, 'Marketing Lead');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE tasks ADD COLUMN assigned_to INT REFERENCES employees(emp_id);
ALTER TABLE project_assignments ADD COLUMN hours_allocated INT;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INT;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN department_head_emp_id INT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN created_by_emp_id INT;
ALTER TABLE project_assignments ADD COLUMN feedback_notes TEXT;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN peer_review_score INT;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN wing VARCHAR(10);
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(50);
ALTER TABLE tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE project_assignments ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(30);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN delivery_date TIMESTAMP;
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN training_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE departments ADD COLUMN maintenance_day VARCHAR(10);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN complexity_score INT;
ALTER TABLE project_assignments ADD COLUMN project_role_id INT;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN parking_spot_count INT;
ALTER TABLE projects ADD COLUMN stakeholder_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE project_assignments ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN work_permit_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(100);
ALTER TABLE tasks ADD COLUMN quality_control_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN evaluation_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN internal_routing_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(100);
ALTER TABLE tasks ADD COLUMN audit_trail_id INT;
ALTER TABLE project_assignments ADD COLUMN primary_skill_tag VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_building_id INT;
ALTER TABLE departments ADD COLUMN security_level INT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INT;
ALTER TABLE tasks ADD COLUMN recurring_pattern VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN mentor_assigned_id INT;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_access_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN approval_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN task_load_balance_score INT;
ALTER TABLE employees ADD COLUMN background_check_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN fire_safety_zone VARCHAR(10);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN retry_count INT;
ALTER TABLE project_assignments ADD COLUMN work_hours_scheduled INT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE departments ADD COLUMN meeting_room_id INT;
ALTER TABLE projects ADD COLUMN project_charter_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN data_classification_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN performance_rating INT;
ALTER TABLE employees ADD COLUMN secondary_emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN utility_grid_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN legal_hold_status BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN sprint_id INT;
ALTER TABLE project_assignments ADD COLUMN access_granted_level INT;
ALTER TABLE employees ADD COLUMN biometric_id_hash VARCHAR(255);
ALTER TABLE departments ADD COLUMN climate_control_zone VARCHAR(10);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(255);
ALTER TABLE tasks ADD COLUMN owner_team_id INT;
ALTER TABLE project_assignments ADD COLUMN exit_interview_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN facility_manager_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN impact_analysis_score INT;
ALTER TABLE tasks ADD COLUMN verification_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN vacation_overlap_days INT;
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN waste_management_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN archive_location VARCHAR(100);
ALTER TABLE tasks ADD COLUMN automation_script_path VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN project_phase VARCHAR(20);
ALTER TABLE employees ADD COLUMN disability_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN janitor_contact_id INT;
ALTER TABLE projects ADD COLUMN governance_board_approval_date DATE;
ALTER TABLE tasks ADD COLUMN sub_task_count INT;
ALTER TABLE project_assignments ADD COLUMN bonus_tier VARCHAR(10)