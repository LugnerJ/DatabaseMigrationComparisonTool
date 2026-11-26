DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employee_skills;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_city VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE employee_skills (
    skill_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    skill_name VARCHAR(100),
    proficiency_level INTEGER
);

CREATE TABLE employee_performance (
    review_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    allocation_percentage INTEGER
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON employee_skills TO analyst_user;
GRANT SELECT ON employee_performance TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_skills TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_performance TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

INSERT INTO departments (department_id, department_name, budget, location_city) VALUES (1, 'Engineering', 500000.00, 'Berlin');
INSERT INTO departments (department_id, department_name, budget, location_city) VALUES (2, 'HR', 150000.00, 'Munich');
INSERT INTO departments (department_id, department_name, budget, location_city) VALUES (3, 'Sales', 300000.00, 'Hamburg');

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice.smith@company.com', '2020-01-15', 1, 85000, 'Lead Developer');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES (102, 'Bob', 'Jones', 'bob.jones@company.com', '2021-03-22', 1, 75000, 'Software Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie.brown@company.com', '2019-11-05', 2, 60000, 'HR Specialist');

INSERT INTO employee_skills (skill_id, employee_id, skill_name, proficiency_level) VALUES (1, 101, 'PostgreSQL', 5);
INSERT INTO employee_skills (skill_id, employee_id, skill_name, proficiency_level) VALUES (2, 101, 'Java', 4);
INSERT INTO employee_skills (skill_id, employee_id, skill_name, proficiency_level) VALUES (3, 102, 'Python', 3);
INSERT INTO employee_skills (skill_id, employee_id, skill_name, proficiency_level) VALUES (4, 102, 'SQL', 4);

INSERT INTO employee_performance (review_id, employee_id, review_date, rating, comments) VALUES (1, 101, '2023-12-01', 5, 'Excellent performance');
INSERT INTO employee_performance (review_id, employee_id, review_date, rating, comments) VALUES (2, 102, '2023-12-01', 4, 'Very good performance');

INSERT INTO project_assignments (assignment_id, employee_id, project_name, start_date, end_date, allocation_percentage) VALUES (1, 101, 'Data Warehouse Migration', '2024-01-01', '2024-06-30', 100);
INSERT INTO project_assignments (assignment_id, employee_id, project_name, start_date, end_date, allocation_percentage) VALUES (2, 102, 'API Integration', '2024-02-01', '2024-08-31', 50);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN driving_license_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN permanent_address TEXT;
ALTER TABLE employees ADD COLUMN current_address TEXT;
ALTER TABLE employees ADD COLUMN office_building_number INTEGER;
ALTER TABLE employees ADD COLUMN cubicle_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN dietary_preferences VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(100);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN veteran_status BOOLEAN;
ALTER TABLE employees ADD COLUMN disability_status BOOLEAN;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN sick_leave_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN performance_bonus_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN remote_work_agreement BOOLEAN;
ALTER TABLE employees ADD COLUMN hardware_assigned VARCHAR(255);
ALTER TABLE employees ADD COLUMN software_access_levels TEXT;
ALTER TABLE employees ADD COLUMN project_lead_status BOOLEAN;
ALTER TABLE employees ADD COLUMN mentor_assigned_id INTEGER;
ALTER TABLE employees ADD COLUMN assigned_parking_spot VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_messenger_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN security_badge_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN time_zone_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN working_hours_start TIME;
ALTER TABLE employees ADD COLUMN working_hours_end TIME;
ALTER TABLE employees ADD COLUMN preferred_meeting_platform VARCHAR(100);
ALTER TABLE employees ADD COLUMN yearly_performance_score NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN last_login_timestamp TIMESTAMP;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN resignation_reason TEXT;
ALTER TABLE employees ADD COLUMN rehirable_status BOOLEAN;
ALTER TABLE employees ADD COLUMN awards_received TEXT;
ALTER TABLE employees ADD COLUMN disciplinary_actions_count INTEGER;
ALTER TABLE employees ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE employees ADD COLUMN certifications_held TEXT;
ALTER TABLE employees ADD COLUMN social_security_number_hash VARCHAR(255);
ALTER TABLE employees ADD COLUMN biometric_data_id VARCHAR(255);
ALTER TABLE employees ADD COLUMN security_clearance_expiry DATE;
ALTER TABLE employees ADD COLUMN office_floor_number INTEGER;
ALTER TABLE employees ADD COLUMN workstation_ip_address VARCHAR(45);
ALTER TABLE employees ADD COLUMN project_portfolio_link VARCHAR(500);
ALTER TABLE employees ADD COLUMN preferred_mentoring_style VARCHAR(100);
ALTER TABLE employees ADD COLUMN public_profile_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN emergency_contact_relationship VARCHAR(100);
ALTER TABLE employees ADD COLUMN work_anniversary_reminder BOOLEAN;
ALTER TABLE employees ADD COLUMN payroll_frequency_weeks INTEGER;
ALTER TABLE employees ADD COLUMN stock_options_granted INTEGER;
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(255);
ALTER TABLE employees ADD COLUMN retirement_plan_contribution_rate NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN preferred_project_roles TEXT;
ALTER TABLE employees ADD COLUMN skill_update_frequency_months INTEGER;
ALTER TABLE employees ADD COLUMN vacation_carryover_days INTEGER;
ALTER TABLE employees ADD COLUMN professional_membership_details TEXT;
ALTER TABLE employees ADD COLUMN corporate_credit_card_limit NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN last_performance_feedback_date DATE;
ALTER TABLE employees ADD COLUMN primary_development_environment VARCHAR(100);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN gitlab_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN jira_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN confluence_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN teams_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN zoom_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN professional_summary TEXT;
ALTER TABLE employees ADD COLUMN key_strengths TEXT;
ALTER TABLE employees ADD COLUMN area_of_improvement TEXT;
ALTER TABLE employees ADD COLUMN career_path_interests TEXT;
ALTER TABLE employees ADD COLUMN last_salary_review_date DATE;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE employees ADD COLUMN row_version INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN data_classification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN access_rights_policy_id INTEGER;
ALTER TABLE employees ADD COLUMN data_retention_policy_id INTEGER;
ALTER TABLE employees ADD COLUMN legal_hold_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN encrypted_private_key_blob VARCHAR(255);
ALTER TABLE employees ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN security_question_id INTEGER;
ALTER TABLE employees ADD COLUMN hashed_security_answer VARCHAR(255);
ALTER TABLE employees ADD COLUMN last_password_change_date DATE;
ALTER TABLE employees ADD COLUMN session_timeout_seconds INTEGER DEFAULT 3600;
ALTER TABLE employees ADD COLUMN multi_factor_auth_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN device_token_list TEXT;
ALTER TABLE employees ADD COLUMN login_history_log_id INTEGER;
ALTER TABLE employees ADD COLUMN compliance_training_required BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN project_management_system_id INTEGER;
ALTER TABLE employees ADD COLUMN internal_wiki_page_id INTEGER;
ALTER TABLE employees ADD COLUMN time_tracking_system_uid VARCHAR(100);
ALTER TABLE employees ADD COLUMN expense_reporting_system_uid VARCHAR(100);
ALTER TABLE employees ADD COLUMN hr_portal_uid VARCHAR(100)