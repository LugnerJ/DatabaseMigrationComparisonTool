DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS employee_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(50),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE NOT NULL,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_name VARCHAR(200) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO project_manager_user;

GRANT SELECT ON TABLE departments TO employee_user;
GRANT SELECT ON TABLE employees TO employee_user;
GRANT SELECT, UPDATE ON TABLE tasks TO employee_user;
GRANT SELECT, INSERT ON TABLE task_comments TO employee_user;
GRANT SELECT ON TABLE projects TO employee_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN linkedin_profile TEXT;
ALTER TABLE employees ADD COLUMN github_profile TEXT;
ALTER TABLE employees ADD COLUMN slack_handle VARCHAR(50);
ALTER TABLE employees ADD COLUMN pto_balance INTEGER DEFAULT 20;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE employees ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE employees ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE employees ADD COLUMN twitter_handle VARCHAR(50);
ALTER TABLE employees ADD COLUMN portfolio_url TEXT;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_permit_expiry DATE;
ALTER TABLE employees ADD COLUMN union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE employees ADD COLUMN t_shirt_size VARCHAR(5);
ALTER TABLE employees ADD COLUMN favorite_snack VARCHAR(50);
ALTER TABLE employees ADD COLUMN allergies TEXT;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN commute_method VARCHAR(50);
ALTER TABLE employees ADD COLUMN car_plate_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN mentor_id INTEGER;
ALTER TABLE employees ADD COLUMN buddy_id INTEGER;
ALTER TABLE employees ADD COLUMN review_cycle_months INTEGER;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE employees ADD COLUMN current_project_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN is_on_sabbatical BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN sabbatical_start_date DATE;
ALTER TABLE employees ADD COLUMN sabbatical_end_date DATE;
ALTER TABLE employees ADD COLUMN corporate_credit_card_limit INTEGER;
ALTER TABLE employees ADD COLUMN monthly_expense_limit INTEGER;
ALTER TABLE employees ADD COLUMN hardware_laptop_model VARCHAR(100);
ALTER TABLE employees ADD COLUMN hardware_phone_model VARCHAR(100);
ALTER TABLE employees ADD COLUMN monitor_count INTEGER;
ALTER TABLE employees ADD COLUMN has_external_keyboard BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN has_ergonomic_chair BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN home_office_allowance_remaining INTEGER;
ALTER TABLE employees ADD COLUMN wellness_program_enrolled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN dental_plan_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN vision_plan_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN life_insurance_beneficiary VARCHAR(100);
ALTER TABLE employees ADD COLUMN retirement_plan_contribution_pct INTEGER;
ALTER TABLE employees ADD COLUMN preferred_working_hours_start TIME;
ALTER TABLE employees ADD COLUMN preferred_working_hours_end TIME;
ALTER TABLE employees ADD COLUMN timezone_offset INTEGER;
ALTER TABLE employees ADD COLUMN travel_authorization_level INTEGER;
ALTER TABLE employees ADD COLUMN has_travel_visa_eu BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN has_travel_visa_us BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN has_travel_visa_asia BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN frequent_flyer_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN hotel_loyalty_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN rental_car_loyalty_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_expiry DATE;
ALTER TABLE employees ADD COLUMN passport_country VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_address TEXT;
ALTER TABLE employees ADD COLUMN primary_emergency_contact_id INTEGER;
ALTER TABLE employees ADD COLUMN secondary_emergency_contact_id INTEGER;
ALTER TABLE employees ADD COLUMN payroll_bank_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN payroll_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN payroll_routing_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_filing_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_withholding_allowances INTEGER;
ALTER TABLE employees ADD COLUMN additional_tax_withholding NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN social_security_number_mask VARCHAR(20);
ALTER TABLE employees ADD COLUMN health_screening_last_date DATE;
ALTER TABLE employees ADD COLUMN security_training_completed_date DATE;
ALTER TABLE employees ADD COLUMN compliance_policy_accepted_date DATE;
ALTER TABLE employees ADD COLUMN code_of_conduct_accepted_date DATE;
ALTER TABLE employees ADD COLUMN intellectual_property_agreement_date DATE;
ALTER TABLE employees ADD COLUMN nda_signed_date DATE;
ALTER TABLE employees ADD COLUMN non_compete_signed_date DATE;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN tenure_award_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN performance_rating_history TEXT;
ALTER TABLE employees ADD COLUMN peer_feedback_scores TEXT;
ALTER TABLE employees ADD COLUMN manager_feedback_notes TEXT;
ALTER TABLE employees ADD COLUMN exit_interview_notes TEXT;
ALTER TABLE employees ADD COLUMN offboarding_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_working_day DATE;
ALTER TABLE employees ADD COLUMN severance_package_amount NUMERIC(15,2);
ALTER TABLE employees ADD COLUMN asset_return_confirmed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN building_access_revoked BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN network_access_revoked BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN email_forwarding_setup BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN forwarding_email_address VARCHAR(100);
ALTER TABLE employees ADD COLUMN alumni_network_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN reference_check_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_transfer_history TEXT;
ALTER TABLE employees ADD COLUMN promotion_history TEXT;
ALTER TABLE employees ADD COLUMN disciplinary_action_history TEXT;
ALTER TABLE employees ADD COLUMN attendance_records TEXT;
ALTER TABLE employees ADD COLUMN remote_work_agreement_signed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN home_office_safety_check_date DATE;
ALTER TABLE employees ADD COLUMN last_it_audit_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN hardware_serial_numbers TEXT;
ALTER TABLE employees ADD COLUMN software_license_assignments TEXT;
ALTER TABLE employees ADD COLUMN access_roles_list TEXT;
ALTER TABLE employees ADD COLUMN mfa_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN sso_provider_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN active_directory_guid VARCHAR(100);
ALTER TABLE employees ADD COLUMN group_memberships TEXT;
ALTER TABLE employees ADD COLUMN primary_role_id INTEGER;
ALTER TABLE employees ADD COLUMN job_description_url TEXT;
ALTER TABLE employees ADD COLUMN career_path_template_id INTEGER;
ALTER TABLE employees ADD COLUMN succession_plan_ready BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN high_potential_designation BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN leadership_training_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN mentor_program_enrolled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN mentee_program_enrolled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN volunteer_hours_ytd INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN company_car_provided BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN fuel_card_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN mobile_phone_allowance NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN internet_allowance NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN gym_membership_allowance NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN training_budget_annual NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN remaining_training_budget NUMERIC(10,2)