DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS emp_user_01;
DROP ROLE IF EXISTS emp_user_02;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    location_city VARCHAR(50),
    budget_limit NUMERIC(15, 2) DEFAULT 0.00
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    job_title VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_rank INTEGER,
    status_code VARCHAR(20),
    client_name VARCHAR(100),
    project_lead_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    difficulty_rating INTEGER,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    is_lead BOOLEAN DEFAULT FALSE,
    allocation_percentage INTEGER DEFAULT 100
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER emp_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER emp_user_02 WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;

GRANT manager_role TO emp_user_01;
GRANT developer_role TO emp_user_02;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_address VARCHAR(200);
ALTER TABLE employees ADD COLUMN ssn_hash VARCHAR(64);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN skype_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN slack_username VARCHAR(50);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN health_info TEXT;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN university_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN languages_spoken TEXT;
ALTER TABLE employees ADD COLUMN previous_experience TEXT;
ALTER TABLE employees ADD COLUMN notice_period_days INTEGER;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN driver_license_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN military_service_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE employees ADD COLUMN t_shirt_size VARCHAR(5);
ALTER TABLE employees ADD COLUMN office_key_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN mentor_id INTEGER;
ALTER TABLE employees ADD COLUMN direct_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN primary_skillset TEXT;
ALTER TABLE employees ADD COLUMN secondary_skillset TEXT;
ALTER TABLE employees ADD COLUMN github_profile VARCHAR(255);
ALTER TABLE employees ADD COLUMN portfolio_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN ip_address_last_login VARCHAR(45);
ALTER TABLE employees ADD COLUMN session_token VARCHAR(255);
ALTER TABLE employees ADD COLUMN preference_theme VARCHAR(20);
ALTER TABLE employees ADD COLUMN preference_language VARCHAR(5);
ALTER TABLE employees ADD COLUMN auto_email_reports BOOLEAN;
ALTER TABLE employees ADD COLUMN project_view_mode VARCHAR(20);
ALTER TABLE employees ADD COLUMN notification_preference TEXT;
ALTER TABLE employees ADD COLUMN task_sorting_preference VARCHAR(20);
ALTER TABLE employees ADD COLUMN favorite_projects TEXT;
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN working_hours_start TIME;
ALTER TABLE employees ADD COLUMN working_hours_end TIME;
ALTER TABLE employees ADD COLUMN vacation_days_total INTEGER;
ALTER TABLE employees ADD COLUMN vacation_days_used INTEGER;
ALTER TABLE employees ADD COLUMN sick_days_total INTEGER;
ALTER TABLE employees ADD COLUMN sick_days_used INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN monitor_count INTEGER;
ALTER TABLE employees ADD COLUMN ergonomic_chair_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_location VARCHAR(50);
ALTER TABLE employees ADD COLUMN special_accommodations TEXT;
ALTER TABLE employees ADD COLUMN internal_wiki_access BOOLEAN;
ALTER TABLE employees ADD COLUMN vpn_access BOOLEAN;
ALTER TABLE employees ADD COLUMN sandbox_env_access BOOLEAN;
ALTER TABLE employees ADD COLUMN prod_deploy_rights BOOLEAN;
ALTER TABLE employees ADD COLUMN git_repository_access TEXT;
ALTER TABLE employees ADD COLUMN jira_username VARCHAR(50);
ALTER TABLE employees ADD COLUMN confluence_username VARCHAR(50);
ALTER TABLE employees ADD COLUMN slack_user_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN zoom_account_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN training_budget_remaining NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN last_performance_review_date DATE;
ALTER TABLE employees ADD COLUMN next_performance_review_date DATE;
ALTER TABLE employees ADD COLUMN salary_bracket VARCHAR(20);
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN equity_units INTEGER;
ALTER TABLE employees ADD COLUMN stock_options_vested INTEGER;
ALTER TABLE employees ADD COLUMN insurance_provider VARCHAR(100);
ALTER TABLE employees ADD COLUMN insurance_policy_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN relationship_to_emergency_contact VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN bank_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN routing_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN direct_deposit_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN union_membership_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE employees ADD COLUMN archive_status BOOLEAN;
ALTER TABLE employees ADD COLUMN termination_reason TEXT;
ALTER TABLE employees ADD COLUMN exit_interview_date DATE;
ALTER TABLE employees ADD COLUMN rehire_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN badge_access_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN visitor_pass_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN clearance_expiration_date DATE;
ALTER TABLE employees ADD COLUMN fingerprint_scan_on_file BOOLEAN;
ALTER TABLE employees ADD COLUMN eye_scan_on_file BOOLEAN;
ALTER TABLE employees ADD COLUMN id_photo_blob_ref VARCHAR(255);
ALTER TABLE employees ADD COLUMN employee_handbook_signed BOOLEAN;
ALTER TABLE employees ADD COLUMN non_disclosure_agreement_signed BOOLEAN;
ALTER TABLE employees ADD COLUMN code_of_conduct_signed BOOLEAN;
ALTER TABLE employees ADD COLUMN ip_assignment_signed BOOLEAN;
ALTER TABLE employees ADD COLUMN health_check_passed BOOLEAN;
ALTER TABLE employees ADD COLUMN physical_exam_date DATE;
ALTER TABLE employees ADD COLUMN hearing_check_passed BOOLEAN;
ALTER TABLE employees ADD COLUMN vision_check_passed BOOLEAN;
ALTER TABLE employees ADD COLUMN drug_test_result VARCHAR(20);
ALTER TABLE employees ADD COLUMN drug_test_date DATE;
ALTER TABLE employees ADD COLUMN background_check_date DATE;
ALTER TABLE employees ADD COLUMN background_check_status VARCHAR(20)