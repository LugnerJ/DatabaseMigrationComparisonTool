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
    manager_id INT,
    created_at TIMESTAMP
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50),
    priority_level INT
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT,
    employee_id INT,
    role_description TEXT,
    joined_date DATE,
    hourly_rate NUMERIC(10, 2),
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    assigned_to INT,
    task_description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN,
    complexity_score INT,
    time_estimate_hours NUMERIC(6, 2),
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (assigned_to) REFERENCES employees(employee_id)
);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 'IT');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', '2019-05-20', 92000, 'HR');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (3, 'Alice', 'Brown', 'alice.brown@corp.com', '2021-11-02', 78000, 'FIN');

INSERT INTO departments (dept_id, dept_name, location, budget, manager_id, created_at) VALUES (101, 'Engineering', 'Building A', 500000, 1, CURRENT_TIMESTAMP);
INSERT INTO departments (dept_id, dept_name, location, budget, manager_id, created_at) VALUES (102, 'Human Resources', 'Building B', 200000, 2, CURRENT_TIMESTAMP);

INSERT INTO projects (project_id, project_name, start_date, end_date, budget_allocated, status, priority_level) VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 150000, 'Active', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget_allocated, status, priority_level) VALUES (5002, 'Employee Portal', '2023-06-01', '2024-06-01', 85000, 'Pending', 2);

INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, deadline, is_completed, complexity_score, time_estimate_hours) VALUES (10001, 5001, 1, 'Setup cloud environment', '2023-03-01 17:00:00', TRUE, 5, 40.00);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, deadline, is_completed, complexity_score, time_estimate_hours) VALUES (10002, 5001, 1, 'Data migration testing', '2023-05-01 17:00:00', FALSE, 8, 120.50);

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_floor INT;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN performance_rating INT;
ALTER TABLE employees ADD COLUMN access_level INT DEFAULT 1;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN vacation_days_remaining INT;
ALTER TABLE employees ADD COLUMN sick_days_remaining INT;
ALTER TABLE employees ADD COLUMN pension_plan_id INT;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(30);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN children_count INT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN allergies TEXT;
ALTER TABLE employees ADD COLUMN shirt_size VARCHAR(5);
ALTER TABLE employees ADD COLUMN shoe_size INT;
ALTER TABLE employees ADD COLUMN graduation_year INT;
ALTER TABLE employees ADD COLUMN university_name VARCHAR(150);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN github_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN personal_website VARCHAR(255);
ALTER TABLE employees ADD COLUMN secondary_emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN state VARCHAR(100);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE employees ADD COLUMN citizenship VARCHAR(100);
ALTER TABLE employees ADD COLUMN visa_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_expiry_date DATE;
ALTER TABLE employees ADD COLUMN union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN union_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN certification_level INT;
ALTER TABLE employees ADD COLUMN management_level INT;
ALTER TABLE employees ADD COLUMN project_lead_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN security_clearance_level INT;
ALTER TABLE employees ADD COLUMN background_check_date DATE;
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN dental_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN vision_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN life_insurance_amount NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN disability_insurance_coverage NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN retirement_contribution_percent NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN stock_options_granted INT;
ALTER TABLE employees ADD COLUMN stock_options_vested INT;
ALTER TABLE employees ADD COLUMN bonus_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN yearly_bonus_target NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN base_salary_adjustment_date DATE;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN manager_id INT;
ALTER TABLE employees ADD COLUMN mentor_id INT;
ALTER TABLE employees ADD COLUMN buddy_id INT;
ALTER TABLE employees ADD COLUMN office_room_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN hardware_laptop_serial VARCHAR(50);
ALTER TABLE employees ADD COLUMN hardware_monitor_count INT;
ALTER TABLE employees ADD COLUMN hardware_phone_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN hardware_phone_serial VARCHAR(50);
ALTER TABLE employees ADD COLUMN needs_special_equipment BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN favorite_snack VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_location_coordinate VARCHAR(50);
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN keycard_access_areas TEXT;
ALTER TABLE employees ADD COLUMN training_completed_count INT;
ALTER TABLE employees ADD COLUMN current_training_module VARCHAR(100);
ALTER TABLE employees ADD COLUMN average_working_hours_per_week NUMERIC(4, 1);
ALTER TABLE employees ADD COLUMN preferred_office_days TEXT;
ALTER TABLE employees ADD COLUMN work_from_home_days_per_week INT;
ALTER TABLE employees ADD COLUMN project_access_groups TEXT;
ALTER TABLE employees ADD COLUMN internal_wiki_page_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN team_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN division_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN functional_area VARCHAR(100);
ALTER TABLE employees ADD COLUMN is_exempt_employee BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN notice_period_days INT;
ALTER TABLE employees ADD COLUMN termination_reason VARCHAR(255);
ALTER TABLE employees ADD COLUMN rehirable_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN exit_interview_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN forwarding_address TEXT;
ALTER TABLE employees ADD COLUMN forwarding_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN archive_folder_path VARCHAR(255);
ALTER TABLE employees ADD COLUMN cloud_storage_quota_gb INT;
ALTER TABLE employees ADD COLUMN encryption_key_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN sso_identifier VARCHAR(100);
ALTER TABLE employees ADD COLUMN mfa_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN password_last_changed DATE;
ALTER TABLE employees ADD COLUMN account_locked_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN last_password_reset_source VARCHAR(50);
ALTER TABLE employees ADD COLUMN user_timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN locale_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN preferred_ui_theme VARCHAR(20);
ALTER TABLE employees ADD COLUMN notification_preference_email BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN notification_preference_sms BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN notification_preference_slack BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN mobile_app_push_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN desktop_notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN calendar_sync_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN contact_sync_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN file_sync_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN auto_update_apps BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN biometric_login_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN voice_command_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN accessibility_mode_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN high_contrast_mode_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN font_size_preference VARCHAR(10) DEFAULT 'medium';
ALTER TABLE employees ADD COLUMN color_blind_mode_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN screen_reader_support BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN keyboard_shortcut_profile VARCHAR(50) DEFAULT 'standard';
ALTER TABLE employees ADD COLUMN custom_status_message VARCHAR(255);
ALTER TABLE employees ADD COLUMN status_visibility_level INT DEFAULT 1;
ALTER TABLE employees ADD COLUMN default_landing_page VARCHAR(100);
ALTER TABLE employees ADD COLUMN auto_logout_idle_minutes INT DEFAULT 30;
ALTER TABLE employees ADD COLUMN session_timeout_alert BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN multi_device_session_allowed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN audit_log_retention_days INT DEFAULT 90;
ALTER TABLE employees ADD COLUMN data_export_permitted BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN local_cache_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN offline_mode_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN bandwidth_limit_kbps INT;
ALTER TABLE employees ADD COLUMN sync_frequency_minutes INT DEFAULT 15;
ALTER TABLE employees ADD COLUMN log_verbosity_level INT DEFAULT 1;
ALTER TABLE employees ADD COLUMN error_reporting_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN feedback_submission_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN marketing_newsletter_subscribed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN internal_comms_subscribed BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN event_invitations_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN social_events_opt_in BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN charity_donation_deduction_id INT;
ALTER TABLE employees ADD COLUMN professional_membership_dues_reimbursed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN car_allowance_amount NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN cell_phone_stipend_amount NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN travel_expense_allowance_limit NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN home_office_stipend_amount NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN ergonomic_equipment_budget NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN fitness_membership_stipend NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN tuition_reimbursement_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN continuing_education_credits INT;
ALTER TABLE employees ADD COLUMN certification_expiration_date DATE;
ALTER TABLE employees ADD COLUMN language_proficiency_levels TEXT;
ALTER TABLE employees ADD COLUMN volunteer_hours_recorded NUMERIC(6, 1);
ALTER TABLE employees ADD COLUMN environmental_impact_score INT;
ALTER TABLE employees ADD COLUMN diversity_inclusion_committee_member BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN sustainability_champion_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN innovation_awards_count INT;
ALTER TABLE employees ADD COLUMN patent_applications_count INT;
ALTER TABLE employees ADD COLUMN publications_count INT;
ALTER TABLE employees ADD COLUMN speaking_engagements_count INT;
ALTER TABLE employees ADD COLUMN mentor_sessions_delivered INT;
ALTER TABLE employees ADD COLUMN mentee_sessions_received INT;
ALTER TABLE employees ADD COLUMN team_building_event_attendance_ratio NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN peer_recognition_points INT;
ALTER TABLE employees ADD COLUMN community_service_participation BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN leadership_development_track BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN career_path_preference VARCHAR(100);
ALTER TABLE employees ADD COLUMN mobility_preference_global BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN work_authorization_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_evacuation_zone VARCHAR(10);
ALTER TABLE employees ADD COLUMN fire_warden_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN first_aid_trained BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN cpr_certified BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN security_access_badge_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN physical_access_denial_count INT;
ALTER TABLE employees ADD COLUMN network_login_attempts_failed INT;
ALTER TABLE employees ADD COLUMN last_security_incident_date DATE;
ALTER TABLE employees ADD COLUMN privacy_policy_acceptance_date DATE;
ALTER TABLE employees ADD COLUMN user_agreement_version VARCHAR(10);
ALTER TABLE employees ADD COLUMN data_processing_consent BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN marketing_tracking_consent BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN cookies_consent_level INT;
ALTER TABLE employees ADD COLUMN analytics_collection_opt_in BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN personalization_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN machine_learning_model_training_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN facial_recognition_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN biometric_data_storage_consent BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN geolocation_tracking_consent BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN third_party_sharing_consent BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN cross_device_tracking_consent BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN advertising_profile_consent BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN public_profile_visibility BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN internal_directory_visibility BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN salary_transparency_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN performance_review_sharing_level INT;
ALTER TABLE employees ADD COLUMN personal_bio_text TEXT;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN background_banner_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN signature_text TEXT;
ALTER TABLE employees ADD COLUMN out_of_office_message TEXT;
ALTER TABLE employees ADD COLUMN signature_image_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN custom_css_styles TEXT;
ALTER TABLE employees ADD COLUMN custom_dashboard_layout TEXT;
ALTER TABLE employees ADD COLUMN widgets_configuration TEXT;
ALTER TABLE employees ADD COLUMN favorite_tools_list TEXT;
ALTER TABLE employees ADD COLUMN frequently_accessed_projects_list TEXT;
ALTER TABLE employees ADD COLUMN pinned_notifications_list TEXT;
ALTER TABLE employees ADD COLUMN saved_filter_queries TEXT;
ALTER TABLE employees ADD COLUMN export_template_default_id INT;
ALTER TABLE employees ADD COLUMN default_currency_code VARCHAR(5);
ALTER TABLE employees ADD COLUMN unit_of_measure_preference VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_format_preference VARCHAR(20);
ALTER TABLE employees ADD COLUMN time_format_preference VARCHAR(20);
ALTER TABLE employees ADD COLUMN number_formatting_locale VARCHAR(10)