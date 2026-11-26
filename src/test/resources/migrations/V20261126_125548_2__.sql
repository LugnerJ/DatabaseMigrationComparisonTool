DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_code INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON employees TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT SELECT, UPDATE ON tasks TO employee_role;
GRANT SELECT ON project_assignments TO employee_role;

GRANT manager_role TO app_user;

INSERT INTO departments (dept_id, dept_name, location, budget_code) VALUES (1, 'Engineering', 'Building A', 1001);
INSERT INTO departments (dept_id, dept_name, location, budget_code) VALUES (2, 'HR', 'Building B', 1002);
INSERT INTO departments (dept_id, dept_name, location, budget_code) VALUES (3, 'Sales', 'Building C', 1003);
INSERT INTO departments (dept_id, dept_name, location, budget_code) VALUES (4, 'Marketing', 'Building A', 1004);
INSERT INTO departments (dept_id, dept_name, location, budget_code) VALUES (5, 'Legal', 'Building B', 1005);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 78000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 65000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (104, 'David', 'Wilson', 'david@company.com', 3, '2022-07-10', 70000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (105, 'Eve', 'Davis', 'eve@company.com', 1, '2023-01-20', 92000.00);

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (501, 'Migration V1', '2024-01-01', '2024-06-01', 101, 'Active');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (502, 'Cloud Transition', '2024-02-01', '2024-12-01', 105, 'Active');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (503, 'Office Renovation', '2024-03-01', '2024-09-01', 103, 'Planned');

INSERT INTO tasks (task_id, project_id, task_name, priority, assigned_to, due_date) VALUES (1001, 501, 'Define Schema', 1, 101, '2024-02-15 17:00:00');
INSERT INTO tasks (task_id, project_id, task_name, priority, assigned_to, due_date) VALUES (1002, 501, 'Write Migrations', 2, 102, '2024-03-01 17:00:00');
INSERT INTO tasks (task_id, project_id, task_name, priority, assigned_to, due_date) VALUES (1003, 502, 'Setup VPC', 1, 105, '2024-04-01 17:00:00');
INSERT INTO tasks (task_id, project_id, task_name, priority, assigned_to, due_date) VALUES (1004, 502, 'Configure IAM', 3, 102, '2024-04-15 17:00:00');

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (1, 501, 101, 'Lead Architect', 160);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (2, 501, 102, 'Developer', 120);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (3, 502, 105, 'Project Manager', 200);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (4, 502, 102, 'DevOps', 80);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN suffix VARCHAR(10);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN martial_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_ext VARCHAR(10);
ALTER TABLE employees ADD COLUMN desk_location VARCHAR(50);
ALTER TABLE employees ADD COLUMN laptop_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN current_level INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating DECIMAL(3, 2);
ALTER TABLE employees ADD COLUMN remote_work_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN driver_license VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN github_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN technical_stack VARCHAR(255);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE employees ADD COLUMN t_shirt_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN is_mentor BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN has_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN training_hours_completed INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN vacation_days_accrued NUMERIC(5, 1) DEFAULT 0;
ALTER TABLE employees ADD COLUMN sick_days_accrued NUMERIC(5, 1) DEFAULT 0;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE employees ADD COLUMN salary_grade VARCHAR(10);
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN stock_options_granted INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN retirement_plan_enrolled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN vision_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN dental_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN tax_filing_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN routing_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN payroll_method VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN notice_period_days INTEGER;
ALTER TABLE employees ADD COLUMN exit_interview_notes TEXT;
ALTER TABLE employees ADD COLUMN final_settlement_date DATE;
ALTER TABLE employees ADD COLUMN termination_reason VARCHAR(100);
ALTER TABLE employees ADD COLUMN is_eligible_for_rehire BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE employees ADD COLUMN highest_education_degree VARCHAR(100);
ALTER TABLE employees ADD COLUMN university_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN language_skills VARCHAR(255);
ALTER TABLE employees ADD COLUMN hobby_interests VARCHAR(255);
ALTER TABLE employees ADD COLUMN internal_wiki_link VARCHAR(255);
ALTER TABLE employees ADD COLUMN personal_web_page VARCHAR(255);
ALTER TABLE employees ADD COLUMN slack_username VARCHAR(50);
ALTER TABLE employees ADD COLUMN teams_username VARCHAR(50);
ALTER TABLE employees ADD COLUMN zoom_personal_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_printer_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN storage_locker_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN safety_training_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN has_signed_nda BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN data_privacy_agreed BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN ethics_policy_signed BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN conflict_of_interest_form_signed BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN is_team_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN mentor_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN secondary_dept_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE employees ADD COLUMN preferred_pronouns VARCHAR(50);
ALTER TABLE employees ADD COLUMN working_time_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN shift_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN overtime_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN commission_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN travel_allowance_limit NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN corporate_card_limit NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN computer_setup_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN monitor_count INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN chair_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_height_setting VARCHAR(20);
ALTER TABLE employees ADD COLUMN ergonomic_equipment_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN dietary_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_coffee_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN anniversary_gift_received BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN last_award_received VARCHAR(100);
ALTER TABLE employees ADD COLUMN internal_project_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN peer_feedback_score NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN community_involvement_hours INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN volunteer_days_taken INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN patent_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN publication_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN has_professional_license BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN license_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN license_expiry_date DATE;
ALTER TABLE employees ADD COLUMN is_full_time BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN has_flexible_hours BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN max_flexible_hours_per_week INTEGER DEFAULT 40;
ALTER TABLE employees ADD COLUMN security_level_code INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN clearance_agency VARCHAR(50);
ALTER TABLE employees ADD COLUMN clearance_granted_date DATE;
ALTER TABLE employees ADD COLUMN clearance_expiry_date DATE;
ALTER TABLE employees ADD COLUMN is_in_oncall_rotation BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN oncall_tier_level INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN emergency_alert_opt_in BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN physical_access_regions VARCHAR(255)