DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS editor_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    office_location VARCHAR(255),
    cost_center_code VARCHAR(50),
    headcount_target INTEGER
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    years_of_experience INTEGER,
    security_clearance_level INTEGER,
    emergency_contact_phone VARCHAR(20),
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget_allocated INTEGER,
    priority_level INTEGER,
    lead_developer_id INTEGER REFERENCES employees(id),
    client_name VARCHAR(255),
    project_description TEXT,
    is_internal BOOLEAN DEFAULT FALSE,
    documentation_url VARCHAR(500)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER,
    severity VARCHAR(50),
    is_blocked BOOLEAN DEFAULT FALSE,
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    comment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE,
    visibility_level INTEGER
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assignment_start DATE,
    assignment_end DATE,
    is_primary_assignment BOOLEAN DEFAULT TRUE,
    allocation_percentage INTEGER
);

CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER editor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO report_user;
GRANT SELECT ON employees TO report_user;
GRANT SELECT ON projects TO report_user;
GRANT SELECT ON tasks TO report_user;
GRANT SELECT ON task_comments TO report_user;
GRANT SELECT ON project_assignments TO report_user;

GRANT SELECT, INSERT, UPDATE ON departments TO editor_user;
GRANT SELECT, INSERT, UPDATE ON employees TO editor_user;
GRANT SELECT, INSERT, UPDATE ON projects TO editor_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO editor_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO editor_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO editor_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(100);
ALTER TABLE employees ADD COLUMN work_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN disability_status BOOLEAN;
ALTER TABLE employees ADD COLUMN military_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN veteran_status BOOLEAN;
ALTER TABLE employees ADD COLUMN gender VARCHAR(50);
ALTER TABLE employees ADD COLUMN race VARCHAR(50);
ALTER TABLE employees ADD COLUMN ethnicity VARCHAR(50);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(10);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN bank_routing_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN termination_reason VARCHAR(255);
ALTER TABLE employees ADD COLUMN full_time_equivalent_ratio NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN certification_status VARCHAR(255);
ALTER TABLE employees ADD COLUMN bio_text TEXT;
ALTER TABLE employees ADD COLUMN profile_picture_path VARCHAR(500);
ALTER TABLE employees ADD COLUMN public_profile_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN stackoverflow_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_website_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN blog_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN facebook_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN instagram_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_relation VARCHAR(100);
ALTER TABLE employees ADD COLUMN alternative_emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN performance_rating_last_year INTEGER;
ALTER TABLE employees ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE employees ADD COLUMN mentor_id INTEGER;
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN building_access_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN parking_permit_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN company_car_plate VARCHAR(50);
ALTER TABLE employees ADD COLUMN company_credit_card_limit INTEGER;
ALTER TABLE employees ADD COLUMN travel_budget_annual INTEGER;
ALTER TABLE employees ADD COLUMN home_office_allowance_remaining INTEGER;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE employees ADD COLUMN highest_degree_awarded VARCHAR(255);
ALTER TABLE employees ADD COLUMN university_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN professional_memberships TEXT;
ALTER TABLE employees ADD COLUMN preferred_pronouns VARCHAR(50);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN t_shirt_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN favorite_snack VARCHAR(100);
ALTER TABLE employees ADD COLUMN favorite_drink VARCHAR(100);
ALTER TABLE employees ADD COLUMN desk_orientation VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_keyboard_layout VARCHAR(50);
ALTER TABLE employees ADD COLUMN monitor_count INTEGER;
ALTER TABLE employees ADD COLUMN needs_ergonomic_chair BOOLEAN;
ALTER TABLE employees ADD COLUMN needs_standing_desk BOOLEAN;
ALTER TABLE employees ADD COLUMN software_license_access_granted BOOLEAN;
ALTER TABLE employees ADD COLUMN hardware_provisioning_date DATE;
ALTER TABLE employees ADD COLUMN laptop_model VARCHAR(255);
ALTER TABLE employees ADD COLUMN serial_number VARCHAR(255);
ALTER TABLE employees ADD COLUMN asset_tag_number VARCHAR(255);
ALTER TABLE employees ADD COLUMN disposal_date DATE;
ALTER TABLE employees ADD COLUMN disposal_reason VARCHAR(255);
ALTER TABLE employees ADD COLUMN warranty_expiry_date DATE;
ALTER TABLE employees ADD COLUMN last_maintenance_date DATE;
ALTER TABLE employees ADD COLUMN repair_history TEXT;
ALTER TABLE employees ADD COLUMN current_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employees ADD COLUMN is_part_time BOOLEAN;
ALTER TABLE employees ADD COLUMN is_contractor BOOLEAN;
ALTER TABLE employees ADD COLUMN is_intern BOOLEAN;
ALTER TABLE employees ADD COLUMN is_disabled BOOLEAN;
ALTER TABLE employees ADD COLUMN is_unionized BOOLEAN;
ALTER TABLE employees ADD COLUMN is_expat BOOLEAN;
ALTER TABLE employees ADD COLUMN is_highly_skilled_migrant BOOLEAN;
ALTER TABLE employees ADD COLUMN visa_type VARCHAR(100);
ALTER TABLE employees ADD COLUMN work_permit_expiry DATE;
ALTER TABLE employees ADD COLUMN passport_expiry DATE;
ALTER TABLE employees ADD COLUMN passport_country VARCHAR(100);
ALTER TABLE employees ADD COLUMN citizenship VARCHAR(100);
ALTER TABLE employees ADD COLUMN native_language VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_languages TEXT;
ALTER TABLE employees ADD COLUMN is_native_speaker BOOLEAN;
ALTER TABLE employees ADD COLUMN fluency_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN translation_support_needed BOOLEAN;
ALTER TABLE employees ADD COLUMN requires_relocation_package BOOLEAN;
ALTER TABLE employees ADD COLUMN relocation_package_value INTEGER;
ALTER TABLE employees ADD COLUMN sign_on_bonus_offered INTEGER;
ALTER TABLE employees ADD COLUMN equity_grant_units INTEGER;
ALTER TABLE employees ADD COLUMN stock_options_vesting_schedule VARCHAR(255);
ALTER TABLE employees ADD COLUMN base_salary_currency VARCHAR(10);
ALTER TABLE employees ADD COLUMN bonus_percentage_target INTEGER;
ALTER TABLE employees ADD COLUMN commission_structure_details TEXT;
ALTER TABLE employees ADD COLUMN severance_package_terms TEXT;
ALTER TABLE employees ADD COLUMN notice_period_days INTEGER;
ALTER TABLE employees ADD COLUMN garden_leave_status BOOLEAN;
ALTER TABLE employees ADD COLUMN non_compete_clause_active BOOLEAN;
ALTER TABLE employees ADD COLUMN non_solicit_clause_active BOOLEAN;
ALTER TABLE employees ADD COLUMN data_privacy_agreement_signed BOOLEAN;
ALTER TABLE employees ADD COLUMN code_of_conduct_signed BOOLEAN;
ALTER TABLE employees ADD COLUMN handbook_acknowledgment_date DATE;
ALTER TABLE employees ADD COLUMN sexual_harassment_training_date DATE;
ALTER TABLE employees ADD COLUMN conflict_of_interest_disclosure_date DATE;
ALTER TABLE employees ADD COLUMN security_awareness_training_date DATE;
ALTER TABLE employees ADD COLUMN physical_safety_training_date DATE;
ALTER TABLE employees ADD COLUMN fire_drill_participation_date DATE;
ALTER TABLE employees ADD COLUMN remote_security_audit_date DATE;
ALTER TABLE employees ADD COLUMN password_policy_acknowledged BOOLEAN;
ALTER TABLE employees ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN vpn_access_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN intranet_access_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN cloud_infrastructure_access BOOLEAN;
ALTER TABLE employees ADD COLUMN database_access_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN production_deploy_access BOOLEAN;
ALTER TABLE employees ADD COLUMN logging_access_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN audit_trail_group VARCHAR(50);
ALTER TABLE employees ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN business_unit_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN regional_headquarters_id INTEGER;
ALTER TABLE employees ADD COLUMN legal_entity_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN tax_residency_country VARCHAR(100);
ALTER TABLE employees ADD COLUMN payroll_cycle_frequency VARCHAR(50);
ALTER TABLE employees ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE employees ADD COLUMN expense_approval_limit INTEGER;
ALTER TABLE employees ADD COLUMN reporting_line_depth INTEGER;
ALTER TABLE employees ADD COLUMN project_lead_count INTEGER;
ALTER TABLE employees ADD COLUMN primary_role_id INTEGER;
ALTER TABLE employees ADD COLUMN secondary_role_id INTEGER;
ALTER TABLE employees ADD COLUMN certification_expiry_date DATE;
ALTER TABLE employees ADD COLUMN subscription_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN active_project_count INTEGER;
ALTER TABLE employees ADD COLUMN average_task_velocity INTEGER;
ALTER TABLE employees ADD COLUMN meeting_attendance_rate FLOAT;
ALTER TABLE employees ADD COLUMN feedback_score_average FLOAT;
ALTER TABLE employees ADD COLUMN peer_review_completion_status BOOLEAN;
ALTER TABLE employees ADD COLUMN talent_pool_rank INTEGER;
ALTER TABLE employees ADD COLUMN succession_planning_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN high_potential_designation BOOLEAN;
ALTER TABLE employees ADD COLUMN exit_interview_completed BOOLEAN;
ALTER TABLE employees ADD COLUMN rehire_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN blacklisted_status BOOLEAN;
ALTER TABLE employees ADD COLUMN archived_status BOOLEAN;
ALTER TABLE employees ADD COLUMN last_updated_by_user VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN version_number INTEGER;
ALTER TABLE employees ADD COLUMN system_notes TEXT