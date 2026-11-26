DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS department_budgets;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP USER IF EXISTS project_lead;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    established_date DATE,
    internal_code VARCHAR(10)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    performance_rating INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE department_budgets (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    fiscal_year INTEGER NOT NULL,
    allocated_amount NUMERIC(15, 2),
    remaining_balance NUMERIC(15, 2),
    approved_by VARCHAR(50)
);

CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    due_date DATE,
    status VARCHAR(20),
    priority_level INTEGER
);

CREATE TABLE employee_tasks (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    task_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    milestone_id INTEGER REFERENCES project_milestones(id),
    hours_allocated INTEGER,
    role_assignment VARCHAR(100)
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;

CREATE USER project_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON department_budgets TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO manager_role;
GRANT SELECT ON department_budgets TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;

GRANT manager_role TO project_lead;
GRANT analyst_role TO data_analyst;

INSERT INTO departments (name, office_location, established_date, internal_code) VALUES ('Engineering', 'Building A', '2020-01-01', 'ENG-01');
INSERT INTO departments (name, office_location, established_date, internal_code) VALUES ('Data Science', 'Building B', '2021-05-15', 'DAT-02');
INSERT INTO departments (name, office_location, established_date, internal_code) VALUES ('Human Resources', 'Building C', '2019-03-10', 'HR-03');

INSERT INTO employees (department_id, first_name, last_name, email, salary, performance_rating) VALUES (1, 'Alice', 'Smith', 'alice.smith@corp.com', 95000.00, 5);
INSERT INTO employees (department_id, first_name, last_name, email, salary, performance_rating) VALUES (2, 'Bob', 'Jones', 'bob.jones@corp.com', 88000.00, 4);
INSERT INTO employees (department_id, first_name, last_name, email, salary, performance_rating) VALUES (1, 'Charlie', 'Brown', 'charlie.brown@corp.com', 72000.00, 3);
INSERT INTO employees (department_id, first_name, last_name, email, salary, performance_rating) VALUES (3, 'Diana', 'Prince', 'diana.prince@corp.com', 65000.00, 4);

INSERT INTO department_budgets (department_id, fiscal_year, allocated_amount, remaining_balance, approved_by) VALUES (1, 2024, 500000.00, 450000.00, 'Admin');
INSERT INTO department_budgets (department_id, fiscal_year, allocated_amount, remaining_balance, approved_by) VALUES (2, 2024, 300000.00, 290000.00, 'Admin');

INSERT INTO project_milestones (project_name, due_date, status, priority_level) VALUES ('System Migration', '2024-12-31', 'In Progress', 1);
INSERT INTO project_milestones (project_name, due_date, status, priority_level) VALUES ('Data Pipeline', '2024-06-30', 'Planned', 2);

INSERT INTO employee_tasks (employee_id, task_description, deadline) VALUES (1, 'Setup Database Server', '2024-05-01 09:00:00');
INSERT INTO employee_tasks (employee_id, task_description, deadline) VALUES (2, 'Clean Data Sets', '2024-06-01 17:00:00');
INSERT INTO employee_tasks (employee_id, task_description, deadline) VALUES (3, 'Refactor Legacy Code', '2024-07-15 12:00:00');

INSERT INTO project_assignments (employee_id, milestone_id, hours_allocated, role_assignment) VALUES (1, 1, 120, 'Lead Developer');
INSERT INTO project_assignments (employee_id, milestone_id, hours_allocated, role_assignment) VALUES (2, 2, 80, 'Data Analyst');
INSERT INTO project_assignments (employee_id, milestone_id, hours_allocated, role_assignment) VALUES (3, 1, 100, 'Backend Developer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20) DEFAULT 'English';
ALTER TABLE employees ADD COLUMN office_desk_number INTEGER;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE employees ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN tax_bracket INTEGER;
ALTER TABLE employees ADD COLUMN pension_plan_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE employees ADD COLUMN sabbatical_days_left INTEGER DEFAULT 30;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN direct_report_id INTEGER;
ALTER TABLE employees ADD COLUMN current_project_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN vacation_days_taken INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(50);
ALTER TABLE employees ADD COLUMN has_company_car BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN company_car_plate VARCHAR(10);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN cell_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN military_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN number_of_dependents INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN allergies TEXT;
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE employees ADD COLUMN favorite_food VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(10);
ALTER TABLE employees ADD COLUMN gym_membership_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN union_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN primary_bank_account VARCHAR(30);
ALTER TABLE employees ADD COLUMN secondary_bank_account VARCHAR(30);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN visa_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN drivers_license_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN license_expiry DATE;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN city VARCHAR(50);
ALTER TABLE employees ADD COLUMN state VARCHAR(50);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(15);
ALTER TABLE employees ADD COLUMN country VARCHAR(50);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN github_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN stackoverflow_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN portfolio_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN contract_end_date DATE;
ALTER TABLE employees ADD COLUMN is_part_time BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN shift_start_time TIME;
ALTER TABLE employees ADD COLUMN shift_end_time TIME;
ALTER TABLE employees ADD COLUMN requires_wheelchair_access BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN t_shirt_size VARCHAR(5);
ALTER TABLE employees ADD COLUMN shoe_size NUMERIC(4, 1);
ALTER TABLE employees ADD COLUMN eye_color VARCHAR(20);
ALTER TABLE employees ADD COLUMN hair_color VARCHAR(20);
ALTER TABLE employees ADD COLUMN height_cm INTEGER;
ALTER TABLE employees ADD COLUMN weight_kg NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN smoke_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN alcohol_consumption_frequency VARCHAR(20);
ALTER TABLE employees ADD COLUMN daily_caffeine_intake_mg INTEGER;
ALTER TABLE employees ADD COLUMN favorite_color VARCHAR(20);
ALTER TABLE employees ADD COLUMN dream_vacation_destination VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_motto TEXT;
ALTER TABLE employees ADD COLUMN pet_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN pet_names TEXT;
ALTER TABLE employees ADD COLUMN favorite_book VARCHAR(100);
ALTER TABLE employees ADD COLUMN favorite_movie VARCHAR(100);
ALTER TABLE employees ADD COLUMN favorite_music_genre VARCHAR(50);
ALTER TABLE employees ADD COLUMN volunteer_hours_per_year INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN charitable_organization_preferred VARCHAR(100);
ALTER TABLE employees ADD COLUMN professional_goals TEXT;
ALTER TABLE employees ADD COLUMN performance_review_date DATE;
ALTER TABLE employees ADD COLUMN salary_review_date DATE;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN mentor_id INTEGER;
ALTER TABLE employees ADD COLUMN mentee_id INTEGER;
ALTER TABLE employees ADD COLUMN remote_office_ip VARCHAR(45);
ALTER TABLE employees ADD COLUMN workstation_hostname VARCHAR(100);
ALTER TABLE employees ADD COLUMN operating_system VARCHAR(50);
ALTER TABLE employees ADD COLUMN hardware_model VARCHAR(100);
ALTER TABLE employees ADD COLUMN software_license_key VARCHAR(50);
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN badge_expiration_date DATE;
ALTER TABLE employees ADD COLUMN parking_permit_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN locker_id VARCHAR(10);
ALTER TABLE employees ADD COLUMN physical_key_access BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN remote_access_vpn_token VARCHAR(50);
ALTER TABLE employees ADD COLUMN multi_factor_authentication_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN security_training_completed_date DATE;
ALTER TABLE employees ADD COLUMN ethics_policy_signed_date DATE;
ALTER TABLE employees ADD COLUMN employee_handbook_version VARCHAR(10);
ALTER TABLE employees ADD COLUMN corporate_credit_card_limit NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN corporate_credit_card_number_masked VARCHAR(20);
ALTER TABLE employees ADD COLUMN travel_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN seat_preference VARCHAR(20);
ALTER TABLE employees ADD COLUMN hotel_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN frequent_flyer_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN loyalty_program_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN dietary_requirement_id INTEGER;
ALTER TABLE employees ADD COLUMN special_needs_accommodations TEXT;
ALTER TABLE employees ADD COLUMN emergency_evacuation_floor INTEGER;
ALTER TABLE employees ADD COLUMN fire_safety_training_date DATE;
ALTER TABLE employees ADD COLUMN first_aid_certification_date DATE;
ALTER TABLE employees ADD COLUMN cpr_certification_date DATE;
ALTER TABLE employees ADD COLUMN disaster_recovery_role VARCHAR(50);
ALTER TABLE employees ADD COLUMN backup_contact_id INTEGER;
ALTER TABLE employees ADD COLUMN communication_style VARCHAR(50);
ALTER TABLE employees ADD COLUMN conflict_resolution_style VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_style_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN primary_skillset VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_skillset VARCHAR(100);
ALTER TABLE employees ADD COLUMN languages_spoken TEXT;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN education_institution VARCHAR(100);
ALTER TABLE employees ADD COLUMN thesis_topic VARCHAR(255);
ALTER TABLE employees ADD COLUMN previous_salary NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN notice_period_days INTEGER;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN exit_interview_date DATE;
ALTER TABLE employees ADD COLUMN termination_reason VARCHAR(255);
ALTER TABLE employees ADD COLUMN rehire_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN former_employee_id INTEGER;
ALTER TABLE employees ADD COLUMN internal_transfer_date DATE;
ALTER TABLE employees ADD COLUMN disciplinary_record TEXT;
ALTER TABLE employees ADD COLUMN commendations TEXT;
ALTER TABLE employees ADD COLUMN peer_feedback_summary TEXT;
ALTER TABLE employees ADD COLUMN management_potential_rating INTEGER;
ALTER TABLE employees ADD COLUMN succession_plan_ready_date DATE;
ALTER TABLE employees ADD COLUMN career_path_notes TEXT;
ALTER TABLE employees ADD COLUMN salary_band_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN target_bonus_amount NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN stock_option_grant_date DATE;
ALTER TABLE employees ADD COLUMN vesting_schedule_info TEXT;
ALTER TABLE employees ADD COLUMN equity_percentage NUMERIC(5, 4);
ALTER TABLE employees ADD COLUMN last_training_attended VARCHAR(100);
ALTER TABLE employees ADD COLUMN next_training_goal VARCHAR(100);
ALTER TABLE employees ADD COLUMN tuition_reimbursement_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN professional_association_memberships TEXT;
ALTER TABLE employees ADD COLUMN committee_assignments TEXT;
ALTER TABLE employees ADD COLUMN corporate_social_responsibility_involvement TEXT;
ALTER TABLE employees ADD COLUMN internal_blog_posts_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN patent_applications_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN research_publications_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN speaker_engagements_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN event_planning_experience BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN mentor_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN internal_coach_certification_date DATE;
ALTER TABLE employees ADD COLUMN preferred_work_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_location_building VARCHAR(20);
ALTER TABLE employees ADD COLUMN desk_location_floor INTEGER;
ALTER TABLE employees ADD COLUMN hardware_refresh_due_date DATE;
ALTER TABLE employees ADD COLUMN software_version_standard VARCHAR(20);
ALTER TABLE employees ADD COLUMN personal_email_address VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN third_emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN third_emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN medical_notes TEXT;
ALTER TABLE employees ADD COLUMN mental_health_days_taken INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN wellness_program_participation BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN standing_desk_requested BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN ergonomic_chair_requested BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN monitor_mount_requested BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN dual_monitor_setup_requested BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN noise_canceling_headphones_requested BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN office_supplies_budget_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN printing_quota_used INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN data_usage_limit_gb NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN cloud_storage_quota_gb NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN email_storage_quota_gb NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN file_server_access_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN intranet_permissions VARCHAR(50);
ALTER TABLE employees ADD COLUMN software_installation_rights BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN local_admin_rights BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN root_access_requested BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN sudo_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN ssh_key_fingerprint VARCHAR(255);
ALTER TABLE employees ADD COLUMN public_key_path VARCHAR(255);
ALTER TABLE employees ADD COLUMN two_factor_auth_backup_codes_generated BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN single_sign_on_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN corporate_directory_sync_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN work_from_home_percentage_expected INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN core_working_hours_range VARCHAR(50);
ALTER TABLE employees ADD COLUMN flex_time_agreement_signed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN job_description_last_updated DATE;
ALTER TABLE employees ADD COLUMN performance_metrics_key_result_area VARCHAR(100);
ALTER TABLE employees ADD COLUMN quarterly_okr_alignment BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN peer_review_participation_rate NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN team_building_activity_preference VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_coffee_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_meeting_time_slot VARCHAR(50);
ALTER TABLE employees ADD COLUMN meeting_length_preference_minutes INTEGER DEFAULT 60;
ALTER TABLE employees ADD COLUMN calendar_visibility_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN out_of_office_auto_responder_template TEXT;
ALTER TABLE employees ADD COLUMN email_signature_template TEXT;
ALTER TABLE employees ADD COLUMN business_card_printed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN corporate_swag_received_items TEXT;
ALTER TABLE employees ADD COLUMN office_key_fob_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN building_access_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN elevator_access_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_level_assigned VARCHAR(10);
ALTER TABLE employees ADD COLUMN cafeteria_account_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN library_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN archives_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN confidential_document_handling_certification BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN data_privacy_training_completion_date DATE;
ALTER TABLE employees ADD COLUMN anti_harassment_training_completion_date DATE;
ALTER TABLE employees ADD COLUMN conflict_of_interest_disclosure_date DATE;
ALTER TABLE employees ADD COLUMN insider_trading_policy_acknowledgment_date DATE;
ALTER TABLE employees ADD COLUMN cybersecurity_awareness_training_score INTEGER;
ALTER TABLE employees ADD COLUMN remote_connection_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN vpn_profile_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN device_encryption_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN patch_management_compliance_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN asset_tag_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN primary_laptop_serial_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_device_serial_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN docking_station_assigned BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN monitor_serial_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN keyboard_model VARCHAR(50);
ALTER TABLE employees ADD COLUMN mouse_model VARCHAR(50);
ALTER TABLE employees ADD COLUMN headset_model VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE employees ADD COLUMN voip_configuration_profile VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_phone_mac_address VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_directory_visibility BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN manager_approval_required_for_purchases BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN expenditure_limit_per_transaction NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN annual_training_budget_allocated NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN travel_budget_annual_limit NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN home_office_stipend_utilized BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN ergonomic_assessment_completed_date DATE;
ALTER TABLE employees ADD COLUMN workstation_safety_check_passed BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN fire_extinguisher_proximity_distance_meters INTEGER;
ALTER TABLE employees ADD COLUMN evacuation_route_assigned VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_kit_location VARCHAR(50);
ALTER TABLE employees ADD COLUMN muster_point_location VARCHAR(50);
ALTER TABLE employees ADD COLUMN company_newsletter_subscription_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN internal_social_media_profile_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN corporate_app_access_list TEXT;
ALTER TABLE employees ADD COLUMN internal_tool_beta_tester_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN peer_recognition_points_balance INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN employee_appreciation_event_attendance_record TEXT;
ALTER TABLE employees ADD COLUMN volunteer_days_allowed_per_year INTEGER DEFAULT 5;
ALTER TABLE employees ADD COLUMN sabbatical_eligibility_date DATE;
ALTER TABLE employees ADD COLUMN parental_leave_taken_days INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN bereavement_leave_taken_days INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN jury_duty_leave_taken_days INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN sick_leave_balance_days INTEGER DEFAULT 15;
ALTER TABLE employees ADD COLUMN annual_leave_balance_days INTEGER DEFAULT 25;
ALTER TABLE employees ADD COLUMN floating_holidays_remaining INTEGER DEFAULT 2;
ALTER TABLE employees ADD COLUMN carry_over_vacation_days INTEGER DEFAULT 5;
ALTER TABLE employees ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN double_time_eligible_conditions TEXT;
ALTER TABLE employees ADD COLUMN shift_differential_rate_multiplier NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN commission_structure_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN profit_sharing_eligibility_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN stock_vesting_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN total_compensation_package_value NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN performance_bonus_payout_history TEXT;
ALTER TABLE employees ADD COLUMN equity_award_details TEXT;
ALTER TABLE employees ADD COLUMN long_term_incentive_plan_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN short_term_incentive_plan_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN deferred_compensation_election_amount NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN retirement_contribution_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN life_insurance_beneficiary_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN accidental_death_coverage_amount NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN long_term_disability_insurance_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN short_term_disability_insurance_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN vision_insurance_plan_details TEXT;
ALTER TABLE employees ADD COLUMN dental_insurance_plan_details TEXT;
ALTER TABLE employees ADD COLUMN wellness_stipend_amount_monthly NUMERIC(8, 2);
ALTER TABLE employees ADD COLUMN gym_membership_reimbursement_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN public_transport_subsidy_amount NUMERIC(8, 2);
ALTER TABLE employees ADD COLUMN relocation_package_utilized BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN housing_assistance_provided BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN educational_stipend_limit_annual NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN childcare_support_subsidy_amount NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN eldercare_support_subsidy_amount NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN pet_insurance_discount_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN employee_referral_bonus_earned_total NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN stock_purchase_plan_participation_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN company_car_allowance_monthly NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN mobile_phone_stipend_monthly NUMERIC(8, 2);
ALTER TABLE employees ADD COLUMN internet_service_stipend_monthly NUMERIC(8, 2);
ALTER TABLE employees ADD COLUMN remote_equipment_stipend_total NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN annual_salary_increase_history TEXT;
ALTER TABLE employees ADD COLUMN cost_of_living_adjustment_history TEXT;
ALTER TABLE employees ADD COLUMN bonus_milestones_achieved TEXT;
ALTER TABLE employees ADD COLUMN recognition_awards_received TEXT;
ALTER TABLE employees ADD COLUMN performance_improvement_plan_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN performance_improvement_plan_start_date DATE;
ALTER TABLE employees ADD COLUMN performance_improvement_plan_end_date DATE;
ALTER TABLE employees ADD COLUMN disciplinary_action_history TEXT;
ALTER TABLE employees ADD COLUMN grievance_filing_history TEXT;
ALTER TABLE employees ADD COLUMN harassment_complaint_history TEXT;
ALTER TABLE employees ADD COLUMN security_incident_involvement_history TEXT;
ALTER TABLE employees ADD COLUMN non_compete_agreement_signed_date DATE;
ALTER TABLE employees ADD COLUMN non_solicitation_agreement_signed_date DATE;
ALTER TABLE employees ADD COLUMN intellectual_property_assignment_date DATE;
ALTER TABLE employees ADD COLUMN confidentiality_agreement_signed_date DATE;
ALTER TABLE employees ADD COLUMN data_handling_agreement_signed_date DATE;
ALTER TABLE employees ADD COLUMN social_media_policy_agreement_date DATE;
ALTER TABLE employees ADD COLUMN code_of_conduct_acknowledgment_date DATE;
ALTER TABLE employees ADD COLUMN employee_handbook_acknowledgment_date DATE;
ALTER TABLE employees ADD COLUMN payroll_direct_deposit_set_up_date DATE;
ALTER TABLE employees ADD COLUMN tax_withholding_forms_filed_date DATE;
ALTER TABLE employees ADD COLUMN i9_verification_completed_date DATE;
ALTER TABLE employees ADD COLUMN background_check_clearance_date DATE;
ALTER TABLE employees ADD COLUMN reference_check_completion_date DATE;
ALTER TABLE employees ADD COLUMN onboarding_checklist_completion_date DATE;
ALTER TABLE employees ADD COLUMN mentorship_program_participation_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN management_training_completed_date DATE;
ALTER TABLE employees ADD COLUMN leadership_development_program_date DATE;
ALTER TABLE employees ADD COLUMN career_coaching_sessions_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN internal_job_rotation_history TEXT;
ALTER TABLE employees ADD COLUMN cross_departmental_project_experience_notes TEXT;
ALTER TABLE employees ADD COLUMN language_learning_subsidy_utilized BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN conference_attendance_stipend_annual NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN industry_event_speaking_role_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN professional_licensure_reimbursement_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN patent_award_payout_total NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN publication_incentive_payout_total NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN work_anniversary_award_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN retirement_gift_eligibility_date DATE;
ALTER TABLE employees ADD COLUMN farewell_gift_preference_notes TEXT;
ALTER TABLE employees ADD COLUMN exit_process_checklist_date DATE;
ALTER TABLE employees ADD COLUMN offboarding_survey_completion_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN knowledge_transfer_summary_provided BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN company_assets_returned_date DATE;
ALTER TABLE employees ADD COLUMN badge_deactivation_date DATE;
ALTER TABLE employees ADD COLUMN system_access_revocation_date DATE;
ALTER TABLE employees ADD COLUMN forwarding_address_provided BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN final_paycheck_distribution_date DATE;
ALTER TABLE employees ADD COLUMN severance_package_details TEXT;
ALTER TABLE employees ADD COLUMN outplacement_services_provided BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN rehire_reason_notes TEXT;
ALTER TABLE employees ADD COLUMN alumni_network_opt_in BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN alumni_portal_access_expiry_date DATE;
ALTER TABLE employees ADD COLUMN reference_verification_contact_id INTEGER;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN position_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN functional_area VARCHAR(50);
ALTER TABLE employees ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE employees ADD COLUMN reporting_line_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN job_grade_level VARCHAR(10);
ALTER TABLE employees ADD COLUMN union_bargaining_unit VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_location_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work_state VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_address TEXT;
ALTER TABLE employees ADD COLUMN primary_language_proficiency VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_language_proficiency VARCHAR(20);
ALTER TABLE employees ADD COLUMN tertiary_language_proficiency VARCHAR(20);
ALTER TABLE employees ADD COLUMN visa_expiry_date DATE;
ALTER TABLE employees ADD COLUMN work_permit_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_expiry_date DATE;
ALTER TABLE employees ADD COLUMN blood_donor_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN donor_registry_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_medical_contact_instructions TEXT;
ALTER TABLE employees ADD COLUMN dietary_allergy_severity VARCHAR(20);
ALTER TABLE employees ADD COLUMN fitness_tracker_sync_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN sleep_quality_data_shared BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_temperature_celsius NUMERIC(4, 1);
ALTER TABLE employees ADD COLUMN lighting_preference_lumens INTEGER;
ALTER TABLE employees ADD COLUMN background_noise_preference_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN ergonomic_equipment_list TEXT;
ALTER TABLE employees ADD COLUMN personal_device_byod_enrolled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN corporate_device_management_policy_version VARCHAR(10);
ALTER TABLE employees ADD COLUMN remote_site_location_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN desk_sharing_policy_agreement_date DATE;
ALTER TABLE employees ADD COLUMN locker_assignment_expiry DATE;
ALTER TABLE employees ADD COLUMN bike_rack_access_permit_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN gym_locker_id VARCHAR(10);
ALTER TABLE employees ADD COLUMN cafeteria_meal_plan_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN library_borrowing_privileges_expiry DATE;
ALTER TABLE employees ADD COLUMN archives_research_clearance_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN visitor_management_system_registration_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_badge_color_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_coordinator_role BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN safety_patrol_assignment_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN fire_warden_assignment_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN first_responder_certification_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN cpr_recertification_due_date DATE;
ALTER TABLE employees ADD COLUMN defibrillator_training_date DATE;
ALTER TABLE employees ADD COLUMN emergency_notification_opt_in BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN internal_broadcast_list_subscription TEXT;
ALTER TABLE employees ADD COLUMN department_chat_channel_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN project_management_tool_user_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN wiki_access_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN codebase_repository_access_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN devops_pipeline_access_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN production_server_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN database_read_only_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN database_write_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN sensitive_data_access_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN personal_development_plan_version VARCHAR(10);
ALTER TABLE employees ADD COLUMN quarterly_feedback_cycle_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN project_delivery_success_rate_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN peer_nomination_for_award_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN cultural_ambassador_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN onboarding_buddy_id INTEGER;
ALTER TABLE employees ADD COLUMN exit_interview_survey_score INTEGER;
ALTER TABLE employees ADD COLUMN rehire_priority_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN company_alumni_club_membership_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN post_employment_reference_policy_agreement_date DATE;
ALTER TABLE employees ADD COLUMN final_severance_payment_date DATE;
ALTER TABLE employees ADD COLUMN outplacement_provider_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN unemployment_insurance_claim_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN exit_date_confirmation_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN former_employee_email_forwarding_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN project_handover_documentation_completion_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN final_equipment_inventory_audit_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN security_clearance_revocation_date DATE;
ALTER TABLE employees ADD COLUMN legal_hold_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN litigation_support_role VARCHAR(50);
ALTER TABLE employees ADD COLUMN intellectual_property_transfer_complete BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN corporate_credit_card_cancellation_date DATE;
ALTER TABLE employees ADD COLUMN gym_access_termination_date DATE;
ALTER TABLE employees ADD COLUMN cafeteria_balance_refund_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN public_transport_pass_deactivation_date DATE;
ALTER TABLE employees ADD COLUMN parking_spot_release_date DATE;
ALTER TABLE employees ADD COLUMN library_books_returned_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN corporate_swag_return_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN exit_survey_highlights_summary TEXT;
ALTER TABLE employees ADD COLUMN management_exit_interview_notes TEXT;
ALTER TABLE employees ADD COLUMN hr_exit_summary_notes TEXT;
ALTER TABLE employees ADD COLUMN final_legal_clearance_date DATE;
ALTER TABLE employees ADD COLUMN last_day_of_access_to_premises DATE;
ALTER TABLE employees ADD COLUMN pension_transfer_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN stock_vesting_acceleration_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN final_tax_reporting_document_sent_date DATE;
ALTER TABLE employees ADD COLUMN COBRA_enrollment_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN health_insurance_cancellation_date DATE;
ALTER TABLE employees ADD COLUMN dental_insurance_cancellation_date DATE;
ALTER TABLE employees ADD COLUMN vision_insurance_cancellation_date DATE;
ALTER TABLE employees ADD COLUMN life_insurance_conversion_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN disability_coverage_termination_date DATE;
ALTER TABLE employees ADD COLUMN final_expense_reimbursement_paid_date DATE;
ALTER TABLE employees ADD COLUMN travel_advance_repayment_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN education_reimbursement_clawback_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN corporate_credit_card_balance_cleared_date DATE;
ALTER TABLE employees ADD COLUMN mobile_device_wipe_confirmation_date DATE;
ALTER TABLE employees ADD COLUMN laptop_reformat_confirmation_date DATE;
ALTER TABLE employees ADD COLUMN system_credentials_purge_date DATE;
ALTER TABLE employees ADD COLUMN physical_access_card_return_date DATE;
ALTER TABLE employees ADD COLUMN locker_key_return_date DATE;
ALTER TABLE employees ADD COLUMN emergency_kit_return_date DATE;
ALTER TABLE employees ADD COLUMN building_access_badge_deactivated_date DATE;
ALTER TABLE employees ADD COLUMN security_clearance_surrender_date DATE;
ALTER TABLE employees ADD COLUMN internal_wiki_access_revoked_date DATE;
ALTER TABLE employees ADD COLUMN codebase_access_revoked_date DATE;
ALTER TABLE employees ADD COLUMN email_account_deactivation_date DATE;
ALTER TABLE employees ADD COLUMN instant_messaging_account_revoked_date DATE;
ALTER TABLE employees ADD COLUMN internal_social_media_deactivation_date DATE;
ALTER TABLE employees ADD COLUMN final_system_access_audit_complete_date DATE;
ALTER TABLE employees ADD COLUMN hr_file_archived_date DATE;
ALTER TABLE employees ADD COLUMN termination_letter_sent_date DATE;
ALTER TABLE employees ADD COLUMN final_legal_approval_received_date DATE;
ALTER TABLE employees ADD COLUMN severance_agreement_signed_date DATE;
ALTER TABLE employees ADD COLUMN outplacement_services_start_date DATE;
ALTER TABLE employees ADD COLUMN unemployment_benefits_notice_sent_date DATE;
ALTER TABLE employees ADD COLUMN alumni_network_welcome_sent_date DATE;
ALTER TABLE employees ADD COLUMN personal_data_deletion_request_date DATE;
ALTER TABLE employees ADD COLUMN data_privacy_compliance_check_date DATE;
ALTER TABLE employees ADD COLUMN exit_interview_follow_up_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN management_transition_plan_complete BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN successor_identified BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN handover_training_completed_date DATE;
ALTER TABLE employees ADD COLUMN project_knowledge_transfer_session_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN client_introduction_completed_date DATE;
ALTER TABLE employees ADD COLUMN final_department_status_update_complete BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN internal_announcement_sent_date DATE;
ALTER TABLE employees ADD COLUMN farewell_event_held_date DATE;
ALTER TABLE employees ADD COLUMN employee_sentiment_post_departure VARCHAR(50);
ALTER TABLE employees ADD COLUMN record_retention_period_years INTEGER DEFAULT 7;
ALTER TABLE employees ADD COLUMN final_compliance_audit_signature_date DATE;
ALTER TABLE employees ADD COLUMN audit_trail_archived_date DATE;
ALTER TABLE employees ADD COLUMN corporate_history_archived_date DATE;
ALTER TABLE employees ADD COLUMN personnel_file_transfer_complete BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN rehire_eligibility_final_decision_date DATE;
ALTER TABLE employees ADD COLUMN final_compensation_analysis_complete DATE;
ALTER TABLE employees ADD COLUMN total_cost_of_employment_calculated DATE;
ALTER TABLE employees ADD COLUMN exit_interview_confidentiality_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN legal_hold_release_date DATE;
ALTER TABLE employees ADD COLUMN final_corporate_governance_report_date DATE;
ALTER TABLE employees ADD COLUMN administrative_closure_complete_date DATE