DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS company_profiles;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS data_analyst_user;
CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE company_profiles (
    profile_id INT PRIMARY KEY,
    company_name TEXT NOT NULL,
    industry_sector TEXT,
    registration_date TIMESTAMP,
    tax_identifier TEXT UNIQUE,
    headquarters_address TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    annual_revenue NUMERIC(15, 2),
    contact_email TEXT
);
CREATE TABLE employee_records (
    employee_id INT PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    date_of_birth DATE,
    hire_date DATE NOT NULL,
    job_title TEXT,
    department_code TEXT,
    salary_grade INT,
    manager_id INT,
    is_full_time BOOLEAN
);
CREATE TABLE company_departments (
    dept_id INT PRIMARY KEY,
    dept_name TEXT NOT NULL,
    dept_location TEXT,
    manager_employee_id INT,
    budget_allocation NUMERIC(12, 2),
    foundation_year INT
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_limit NUMERIC(15, 2),
    priority_level INT,
    is_completed BOOLEAN DEFAULT FALSE,
    project_owner_id INT,
    project_description TEXT
);
CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT NOT NULL,
    employee_id INT NOT NULL,
    assignment_role TEXT,
    hours_allocated INT,
    join_date TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP,
    status_code TEXT,
    assigned_to_employee_id INT,
    estimated_duration_hours INT,
    priority_score INT
);
ALTER TABLE employee_records ADD COLUMN middle_name TEXT;
ALTER TABLE employee_records ADD COLUMN emergency_contact TEXT;
ALTER TABLE employee_records ADD COLUMN internal_rank INT;
ALTER TABLE employee_records ADD COLUMN desk_location TEXT;
ALTER TABLE employee_records ADD COLUMN access_level INT;
ALTER TABLE company_profiles ADD COLUMN country_code TEXT;
ALTER TABLE company_profiles ADD COLUMN region_name TEXT;
ALTER TABLE company_profiles ADD COLUMN employee_count INT;
ALTER TABLE company_profiles ADD COLUMN website_url TEXT;
ALTER TABLE company_profiles ADD COLUMN founding_member TEXT;
ALTER TABLE company_departments ADD COLUMN floor_number INT;
ALTER TABLE company_departments ADD COLUMN phone_extension INT;
ALTER TABLE company_departments ADD COLUMN security_clearance_required BOOLEAN;
ALTER TABLE company_departments ADD COLUMN core_focus_area TEXT;
ALTER TABLE company_departments ADD COLUMN shift_pattern TEXT;
ALTER TABLE projects ADD COLUMN funding_source TEXT;
ALTER TABLE projects ADD COLUMN milestone_count INT;
ALTER TABLE projects ADD COLUMN audit_trail_id INT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INT;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE project_members ADD COLUMN security_badge_number INT;
ALTER TABLE project_members ADD COLUMN is_remote_worker BOOLEAN;
ALTER TABLE project_members ADD COLUMN daily_standup_time TIMESTAMP;
ALTER TABLE project_members ADD COLUMN communication_channel_id INT;
ALTER TABLE project_members ADD COLUMN feedback_rating INT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE project_tasks ADD COLUMN validation_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_profiles TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_records TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_departments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_manager;
GRANT SELECT ON company_profiles TO data_analyst_user;
GRANT SELECT ON employee_records TO data_analyst_user;
GRANT SELECT ON company_departments TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_members TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;
ALTER TABLE employee_records ADD COLUMN primary_skillset TEXT;
ALTER TABLE employee_records ADD COLUMN secondary_skillset TEXT;
ALTER TABLE employee_records ADD COLUMN certification_level TEXT;
ALTER TABLE employee_records ADD COLUMN years_of_experience INT;
ALTER TABLE employee_records ADD COLUMN preferred_language TEXT;
ALTER TABLE company_profiles ADD COLUMN fiscal_year_end DATE;
ALTER TABLE company_profiles ADD COLUMN subsidiary_count INT;
ALTER TABLE company_profiles ADD COLUMN main_stock_symbol TEXT;
ALTER TABLE company_profiles ADD COLUMN audit_compliance_status TEXT;
ALTER TABLE company_profiles ADD COLUMN data_privacy_policy_date DATE;
ALTER TABLE company_departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE company_departments ADD COLUMN operating_hours_end TIME;
ALTER TABLE company_departments ADD COLUMN cost_center_code TEXT;
ALTER TABLE company_departments ADD COLUMN resource_management_id INT;
ALTER TABLE company_departments ADD COLUMN building_code TEXT;
ALTER TABLE projects ADD COLUMN executive_sponsor_id INT;
ALTER TABLE projects ADD COLUMN steering_committee_lead TEXT;
ALTER TABLE projects ADD COLUMN architecture_blueprint_id INT;
ALTER TABLE projects ADD COLUMN hardware_requirements_list TEXT;
ALTER TABLE projects ADD COLUMN software_stack_version TEXT;
ALTER TABLE project_members ADD COLUMN training_completion_date DATE;
ALTER TABLE project_members ADD COLUMN assigned_hardware_asset_id INT;
ALTER TABLE project_members ADD COLUMN local_time_zone TEXT;
ALTER TABLE project_members ADD COLUMN emergency_call_back_number TEXT;
ALTER TABLE project_members ADD COLUMN vacation_balance_days INT;
ALTER TABLE project_tasks ADD COLUMN effort_variance_percentage NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN completion_verification_date DATE;
ALTER TABLE project_tasks ADD COLUMN stakeholder_approval_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN related_work_order_number TEXT;
ALTER TABLE project_tasks ADD COLUMN technical_debt_notes TEXT