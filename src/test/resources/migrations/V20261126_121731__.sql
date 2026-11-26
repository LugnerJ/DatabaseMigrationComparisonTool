DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS jdoe_user;
DROP ROLE IF EXISTS asmith_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE jdoe_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE asmith_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO jdoe_user;
GRANT developer_role TO asmith_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary DECIMAL(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget DECIMAL(15, 2),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20),
    priority INTEGER,
    description TEXT
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours DECIMAL(5, 2),
    actual_hours DECIMAL(5, 2),
    notes TEXT,
    created_by VARCHAR(50),
    updated_by VARCHAR(50)
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE(is_completed, actual_hours, notes) ON project_tasks TO developer_role;

INSERT INTO departments (dept_id, dept_name, dept_code, location) VALUES (1, 'Engineering', 'ENG', 'Building A');
INSERT INTO departments (dept_id, dept_name, dept_code, location) VALUES (2, 'Design', 'DSN', 'Building B');
INSERT INTO departments (dept_id, dept_name, dept_code, location) VALUES (3, 'Marketing', 'MKT', 'Building C');

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', '2020-01-15', 1, 95000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (102, 'Alice', 'Smith', 'asmith@corp.com', '2021-03-22', 2, 82000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (103, 'Bob', 'Brown', 'bbrown@corp.com', '2019-11-10', 1, 98000.00);

INSERT INTO projects (project_id, project_name, budget, start_date, department_id, status, priority) VALUES (5001, 'Cloud Migration', 500000.00, '2023-01-01', 1, 'In Progress', 1);
INSERT INTO projects (project_id, project_name, budget, start_date, department_id, status, priority) VALUES (5002, 'Brand Overhaul', 150000.00, '2023-02-15', 3, 'Planning', 2);

INSERT INTO project_members (member_id, project_id, emp_id, role_name) VALUES (1, 5001, 101, 'Lead Architect');
INSERT INTO project_members (member_id, project_id, emp_id, role_name) VALUES (2, 5001, 103, 'Backend Developer');
INSERT INTO project_members (member_id, project_id, emp_id, role_name) VALUES (3, 5002, 102, 'Lead Designer');

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, estimated_hours, created_by) VALUES (9001, 5001, 'Refactor Auth', 103, '2023-12-01', 40.00, 'System');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, estimated_hours, created_by) VALUES (9002, 5001, 'Database Schema update', 101, '2023-12-05', 20.00, 'System');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, estimated_hours, created_by) VALUES (9003, 5002, 'Logo Design', 102, '2023-12-10', 30.00, 'System');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN github_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN languages TEXT;
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE employees ADD COLUMN portfolio_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_room_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN cubicle_id VARCHAR(10);
ALTER TABLE employees ADD COLUMN laptop_serial VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(10);
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE employees ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN nickname VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN citizenship VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_expiry DATE;
ALTER TABLE employees ADD COLUMN medical_notes TEXT;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN work_from_home_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN travel_percentage INTEGER;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE employees ADD COLUMN bonus_percentage DECIMAL(5, 2);
ALTER TABLE employees ADD COLUMN stock_options INTEGER;
ALTER TABLE employees ADD COLUMN equity_vesting_date DATE;
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(50);
ALTER TABLE employees ADD COLUMN dental_insurance_plan VARCHAR(50);
ALTER TABLE employees ADD COLUMN vision_insurance_plan VARCHAR(50);
ALTER TABLE employees ADD COLUMN life_insurance_amount DECIMAL(15, 2);
ALTER TABLE employees ADD COLUMN retirement_contribution_pct DECIMAL(5, 2);
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN sick_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN personal_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN holiday_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN sabbatical_start_date DATE;
ALTER TABLE employees ADD COLUMN sabbatical_end_date DATE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN termination_reason TEXT;
ALTER TABLE employees ADD COLUMN exit_interview_notes TEXT;
ALTER TABLE employees ADD COLUMN alumni_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN rehire_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN internal_rank VARCHAR(20);
ALTER TABLE employees ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN manager_approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN expense_limit DECIMAL(12, 2);
ALTER TABLE employees ADD COLUMN remote_access_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN two_factor_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN password_last_changed TIMESTAMP;
ALTER TABLE employees ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN training_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN primary_device_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_device_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN software_access_levels TEXT;
ALTER TABLE employees ADD COLUMN project_access_levels TEXT;
ALTER TABLE employees ADD COLUMN communication_preference VARCHAR(20);
ALTER TABLE employees ADD COLUMN favorite_color VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_coffee_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_height_preference VARCHAR(20);
ALTER TABLE employees ADD COLUMN chair_type_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN monitor_count INTEGER;
ALTER TABLE employees ADD COLUMN software_stack_preference TEXT;
ALTER TABLE employees ADD COLUMN travel_class_preference VARCHAR(20);
ALTER TABLE employees ADD COLUMN meal_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN gym_membership_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN shuttle_service_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN bike_storage_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN locker_id VARCHAR(10);
ALTER TABLE employees ADD COLUMN building_access_badge_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN visitor_host_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN company_car_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN driving_license_state VARCHAR(10);
ALTER TABLE employees ADD COLUMN driving_license_expiry DATE;
ALTER TABLE employees ADD COLUMN professional_membership_details TEXT;
ALTER TABLE employees ADD COLUMN volunteer_hours_recorded DECIMAL(5, 2);
ALTER TABLE employees ADD COLUMN public_profile_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN directory_visibility_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN peer_feedback_score DECIMAL(3, 2);
ALTER TABLE employees ADD COLUMN mentor_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN mentee_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN workspace_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN local_holiday_calendar_id INTEGER;
ALTER TABLE employees ADD COLUMN onboarding_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN exit_process_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_transfer_date DATE;
ALTER TABLE employees ADD COLUMN team_change_date DATE;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN alternate_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_phone_number VARCHAR(20)