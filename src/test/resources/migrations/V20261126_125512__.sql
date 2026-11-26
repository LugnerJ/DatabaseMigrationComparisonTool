DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dept_id INTEGER REFERENCES departments(dept_id),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    bio TEXT,
    last_login TIMESTAMP,
    theme_preference VARCHAR(20) DEFAULT 'light'
);

CREATE TABLE team_members (
    member_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    access_level INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    lead_member_id INTEGER REFERENCES team_members(member_id),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    priority INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    commenter_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    created_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    member_id INTEGER REFERENCES team_members(member_id),
    assigned_at TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON employees, departments, projects TO analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN rank_level INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN internal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN github_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN current_project_count INTEGER;
ALTER TABLE employees ADD COLUMN years_of_service INTEGER;
ALTER TABLE employees ADD COLUMN has_remote_work_permit BOOLEAN;
ALTER TABLE employees ADD COLUMN language_proficiency TEXT;
ALTER TABLE employees ADD COLUMN highest_degree VARCHAR(100);
ALTER TABLE employees ADD COLUMN university_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN certification_count INTEGER;
ALTER TABLE employees ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating_last_year FLOAT;
ALTER TABLE employees ADD COLUMN has_stock_options BOOLEAN;
ALTER TABLE employees ADD COLUMN equity_percentage FLOAT;
ALTER TABLE employees ADD COLUMN vacation_days_accrued FLOAT;
ALTER TABLE employees ADD COLUMN sick_leave_days_used INTEGER;
ALTER TABLE employees ADD COLUMN is_union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN personal_tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN number_of_children INTEGER;
ALTER TABLE employees ADD COLUMN hobby_category VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_workspace_temp INTEGER;
ALTER TABLE employees ADD COLUMN coffee_preference VARCHAR(100);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN desk_location_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN monitor_count INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN gym_membership_active BOOLEAN;
ALTER TABLE employees ADD COLUMN has_signed_nda BOOLEAN;
ALTER TABLE employees ADD COLUMN date_of_last_promotion DATE;
ALTER TABLE employees ADD COLUMN career_path_interest VARCHAR(255);
ALTER TABLE employees ADD COLUMN manager_emp_id INTEGER;
ALTER TABLE employees ADD COLUMN employee_type_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN preferred_communication_tool VARCHAR(50);
ALTER TABLE employees ADD COLUMN mentorship_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN total_bonus_earned NUMERIC(15,2);
ALTER TABLE employees ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE employees ADD COLUMN biometric_signature_hash TEXT;
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_contractor BOOLEAN;
ALTER TABLE employees ADD COLUMN employment_status_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN retirement_plan_enrolled BOOLEAN;
ALTER TABLE employees ADD COLUMN health_insurance_plan_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_withholding_rate FLOAT;
ALTER TABLE employees ADD COLUMN commute_distance_km FLOAT;
ALTER TABLE employees ADD COLUMN primary_skill_tag VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_skill_tag VARCHAR(50);
ALTER TABLE employees ADD COLUMN soft_skill_score INTEGER;
ALTER TABLE employees ADD COLUMN last_review_feedback TEXT;
ALTER TABLE employees ADD COLUMN incident_report_count INTEGER;
ALTER TABLE employees ADD COLUMN commendation_count INTEGER;
ALTER TABLE employees ADD COLUMN company_car_issued BOOLEAN;
ALTER TABLE employees ADD COLUMN fuel_card_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN mobile_device_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN vpn_access_granted BOOLEAN;
ALTER TABLE employees ADD COLUMN sso_user_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN cloud_access_level INTEGER;
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE employees ADD COLUMN failed_login_attempts INTEGER;
ALTER TABLE employees ADD COLUMN account_locked_until TIMESTAMP;
ALTER TABLE employees ADD COLUMN terms_of_service_accepted_date DATE;
ALTER TABLE employees ADD COLUMN privacy_policy_version VARCHAR(10);
ALTER TABLE employees ADD COLUMN marketing_email_opt_in BOOLEAN;
ALTER TABLE employees ADD COLUMN internal_news_subscription BOOLEAN;
ALTER TABLE employees ADD COLUMN workspace_key_card_active BOOLEAN;
ALTER TABLE employees ADD COLUMN cafeteria_meal_plan_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN library_borrowing_privileges BOOLEAN;
ALTER TABLE employees ADD COLUMN corporate_credit_card_limit NUMERIC(15,2);
ALTER TABLE employees ADD COLUMN expense_approval_limit NUMERIC(15,2);
ALTER TABLE employees ADD COLUMN time_off_request_status_default VARCHAR(20);
ALTER TABLE employees ADD COLUMN default_calendar_timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_notification_method VARCHAR(20);
ALTER TABLE employees ADD COLUMN theme_id_ref INTEGER;
ALTER TABLE employees ADD COLUMN font_size_preference INTEGER;
ALTER TABLE employees ADD COLUMN high_contrast_mode BOOLEAN;
ALTER TABLE employees ADD COLUMN dashboard_layout_config TEXT;
ALTER TABLE employees ADD COLUMN last_sync_time TIMESTAMP;
ALTER TABLE employees ADD COLUMN data_migration_source VARCHAR(50);
ALTER TABLE employees ADD COLUMN log_retention_days INTEGER;
ALTER TABLE employees ADD COLUMN temporary_access_expiry TIMESTAMP;
ALTER TABLE employees ADD COLUMN audit_trail_group_id INTEGER;
ALTER TABLE employees ADD COLUMN organizational_unit_path TEXT;
ALTER TABLE employees ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN deleted_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN last_updated_by VARCHAR(100)