DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS read_only_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_profiles (
    profile_id INTEGER PRIMARY KEY,
    emp_id INTEGER UNIQUE REFERENCES employees(emp_id),
    bio TEXT,
    skills TEXT[],
    years_experience INTEGER,
    certification_level VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level VARCHAR(20),
    department_owner_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_members (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assigned_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(200),
    task_description TEXT,
    status VARCHAR(50),
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    posted_at TIMESTAMP
);

CREATE TABLE project_assignments (
    record_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    department_id INTEGER REFERENCES departments(dept_id),
    allocation_percentage REAL,
    is_primary BOOLEAN
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_profiles TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_manager;

GRANT SELECT ON departments TO read_only_analyst;
GRANT SELECT ON employees TO read_only_analyst;
GRANT SELECT ON projects TO read_only_analyst;
GRANT SELECT ON project_tasks TO read_only_analyst;

INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, 95000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 2, 88000.00);
INSERT INTO employee_profiles (profile_id, emp_id, bio, skills, years_experience) VALUES (1, 101, 'Senior Backend Developer', ARRAY['PostgreSQL', 'Java', 'Python'], 10);
INSERT INTO employee_profiles (profile_id, emp_id, bio, skills, years_experience) VALUES (2, 102, 'Digital Marketing Strategist', ARRAY['SEO', 'Google Ads'], 5);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, department_owner_id) VALUES (5001, 'Cloud Migration', '2023-01-01', '2024-01-01', 'High', 1);
INSERT INTO project_tasks (task_id, project_id, task_title, status, due_date) VALUES (9001, 5001, 'Database Schema Redesign', 'In Progress', '2023-12-01 17:00:00');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, posted_at) VALUES (8001, 9001, 101, 'Starting the schema normalization process', '2023-10-01 09:00:00');
INSERT INTO project_assignments (record_id, project_id, department_id, allocation_percentage, is_primary) VALUES (7001, 5001, 1, 100.0, TRUE);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN current_address TEXT;
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN country VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN employee_rank INTEGER;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(150);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(30);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(30);
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN reason_for_leaving VARCHAR(255);
ALTER TABLE employees ADD COLUMN full_time_equivalent NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN office_building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employees ADD COLUMN home_office_allowance NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN travel_budget_annual NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN last_performance_rating NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN personal_website_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN zoom_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_phone_ext VARCHAR(10);
ALTER TABLE employees ADD COLUMN internal_wiki_page VARCHAR(255);
ALTER TABLE employees ADD COLUMN manager_email VARCHAR(150);
ALTER TABLE employees ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN business_unit_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN payroll_frequency VARCHAR(20);
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN notice_period_days INTEGER;
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN residency_permit_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_expiry_date DATE;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN place_of_birth VARCHAR(100);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_expiry_date DATE;
ALTER TABLE employees ADD COLUMN drivers_license_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN drivers_license_expiry_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_relationship VARCHAR(50);
ALTER TABLE employees ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN life_insurance_beneficiary VARCHAR(100);
ALTER TABLE employees ADD COLUMN t_shirt_size VARCHAR(5);
ALTER TABLE employees ADD COLUMN is_union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN union_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN internal_project_count INTEGER;
ALTER TABLE employees ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE employees ADD COLUMN password_last_changed TIMESTAMP;
ALTER TABLE employees ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN mfa_method VARCHAR(50);
ALTER TABLE employees ADD COLUMN account_locked_status BOOLEAN;
ALTER TABLE employees ADD COLUMN failed_login_attempts INTEGER;
ALTER TABLE employees ADD COLUMN badge_access_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN mobile_device_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN has_parking_permit BOOLEAN;
ALTER TABLE employees ADD COLUMN has_gym_membership BOOLEAN;
ALTER TABLE employees ADD COLUMN meal_plan_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_training_date DATE;
ALTER TABLE employees ADD COLUMN next_training_date DATE;
ALTER TABLE employees ADD COLUMN total_vacation_days_accrued NUMERIC(5, 1);
ALTER TABLE employees ADD COLUMN sick_days_used NUMERIC(5, 1);
ALTER TABLE employees ADD COLUMN remote_work_days_approved INTEGER;
ALTER TABLE employees ADD COLUMN assigned_mentor_id INTEGER;
ALTER TABLE employees ADD COLUMN is_mentoring BOOLEAN;
ALTER TABLE employees ADD COLUMN mentoring_capacity INTEGER;
ALTER TABLE employees ADD COLUMN special_award_flags TEXT;
ALTER TABLE employees ADD COLUMN career_path_label VARCHAR(100);
ALTER TABLE employees ADD COLUMN rotation_program_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN committee_memberships TEXT;
ALTER TABLE employees ADD COLUMN board_participation TEXT;
ALTER TABLE employees ADD COLUMN public_speaking_record TEXT;
ALTER TABLE employees ADD COLUMN patent_count INTEGER;
ALTER TABLE employees ADD COLUMN publications_count INTEGER;
ALTER TABLE employees ADD COLUMN research_area_interest TEXT;
ALTER TABLE employees ADD COLUMN office_accessibility_needs TEXT;
ALTER TABLE employees ADD COLUMN ergonomics_assessment_date DATE;
ALTER TABLE employees ADD COLUMN software_license_group VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_training_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN legal_hold_status BOOLEAN;
ALTER TABLE employees ADD COLUMN archiving_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN system_version_compatibility VARCHAR(20);
ALTER TABLE employees ADD COLUMN cluster_id INTEGER;
ALTER TABLE employees ADD COLUMN shard_id INTEGER;
ALTER TABLE employees ADD COLUMN audit_log_active BOOLEAN;
ALTER TABLE employees ADD COLUMN compliance_clearance_date DATE;
ALTER TABLE employees ADD COLUMN data_classification_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN sensitivity_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN last_audit_id BIGINT;
ALTER TABLE employees ADD COLUMN owner_group_id INTEGER;
ALTER TABLE employees ADD COLUMN feature_flag_access TEXT;
ALTER TABLE employees ADD COLUMN custom_preference_json TEXT;
ALTER TABLE employees ADD COLUMN temporary_access_token VARCHAR(255);
ALTER TABLE employees ADD COLUMN token_expiration_time TIMESTAMP;
ALTER TABLE employees ADD COLUMN authentication_domain VARCHAR(100);
ALTER TABLE employees ADD COLUMN source_of_data_import VARCHAR(50)