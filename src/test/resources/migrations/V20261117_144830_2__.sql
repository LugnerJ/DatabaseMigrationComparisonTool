DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_id INT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    total_estimated_hours INT,
    priority_level INT
);

CREATE TABLE project_members (
    assignment_id INT PRIMARY KEY,
    project_id INT,
    employee_id INT,
    role_description TEXT,
    assigned_date DATE
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    task_name VARCHAR(255),
    due_date DATE,
    status VARCHAR(50),
    assigned_to_employee_id INT,
    complexity_score INT
);

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN years_of_experience INT;
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_rank INT;
ALTER TABLE employees ADD COLUMN access_level INT;
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN birthday DATE;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN LinkedIn_url TEXT;
ALTER TABLE employees ADD COLUMN Github_url TEXT;
ALTER TABLE employees ADD COLUMN skills_summary TEXT;
ALTER TABLE employees ADD COLUMN certifications_list TEXT;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN number_of_dependents INT;
ALTER TABLE employees ADD COLUMN educational_degree VARCHAR(100);
ALTER TABLE employees ADD COLUMN university_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN graduation_year INT;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE employees ADD COLUMN clearance_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN beneficiary_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN vacation_days_accrued INT;
ALTER TABLE employees ADD COLUMN sick_days_accrued INT;
ALTER TABLE employees ADD COLUMN hourly_rate_multiplier NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN equipment_issued TEXT;
ALTER TABLE employees ADD COLUMN software_licenses_assigned TEXT;
ALTER TABLE employees ADD COLUMN project_history_summary TEXT;
ALTER TABLE employees ADD COLUMN team_lead_id INT;
ALTER TABLE employees ADD COLUMN mentor_id INT;
ALTER TABLE employees ADD COLUMN direct_report_count INT;
ALTER TABLE employees ADD COLUMN security_clearance_date DATE;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE employees ADD COLUMN office_floor_number INT;
ALTER TABLE employees ADD COLUMN desk_location_coordinate VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_ip_allowed VARCHAR(45);
ALTER TABLE employees ADD COLUMN vpn_access_granted BOOLEAN;
ALTER TABLE employees ADD COLUMN multi_factor_auth_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN active_directory_guid VARCHAR(100);
ALTER TABLE employees ADD COLUMN sso_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN company_car_issued BOOLEAN;
ALTER TABLE employees ADD COLUMN travel_budget_allocation NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN expense_approval_limit NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN signature_on_file BOOLEAN;
ALTER TABLE employees ADD COLUMN photo_id_path TEXT;
ALTER TABLE employees ADD COLUMN employment_contract_version VARCHAR(20);
ALTER TABLE employees ADD COLUMN non_compete_signed BOOLEAN;
ALTER TABLE employees ADD COLUMN non_disclosure_signed BOOLEAN;
ALTER TABLE employees ADD COLUMN internal_audit_compliance_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN risk_assessment_score INT;
ALTER TABLE employees ADD COLUMN training_completion_status TEXT;
ALTER TABLE employees ADD COLUMN union_member_status BOOLEAN;
ALTER TABLE employees ADD COLUMN union_registration_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN military_service_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN disability_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN veteran_status BOOLEAN;
ALTER TABLE employees ADD COLUMN visa_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_expiry_date DATE;
ALTER TABLE employees ADD COLUMN residency_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_permit_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address_line1 TEXT;
ALTER TABLE employees ADD COLUMN home_address_line2 TEXT;
ALTER TABLE employees ADD COLUMN home_city VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_state VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_zip_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_country VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_relationship VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN pager_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN slack_handle VARCHAR(50);
ALTER TABLE employees ADD COLUMN teams_handle VARCHAR(50);
ALTER TABLE employees ADD COLUMN zoom_personal_meeting_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_webpage_url TEXT;
ALTER TABLE employees ADD COLUMN hobbies_summary TEXT;
ALTER TABLE employees ADD COLUMN volunteer_activity_summary TEXT;
ALTER TABLE employees ADD COLUMN awards_received TEXT;
ALTER TABLE employees ADD COLUMN public_speaking_engagements TEXT;
ALTER TABLE employees ADD COLUMN professional_memberships TEXT;
ALTER TABLE employees ADD COLUMN publications_list TEXT;
ALTER TABLE employees ADD COLUMN patent_filings TEXT;
ALTER TABLE employees ADD COLUMN clearance_agency VARCHAR(100);
ALTER TABLE employees ADD COLUMN investigation_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN background_check_date DATE;
ALTER TABLE employees ADD COLUMN drug_test_result VARCHAR(50);
ALTER TABLE employees ADD COLUMN psychometric_profile_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN personality_test_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_style_preference VARCHAR(100)