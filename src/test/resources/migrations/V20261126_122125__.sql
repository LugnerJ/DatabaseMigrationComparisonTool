DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary_grade INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE employee_profiles (
    profile_id INTEGER PRIMARY KEY,
    emp_id INTEGER UNIQUE REFERENCES employees(emp_id),
    bio TEXT,
    skills TEXT[],
    emergency_contact VARCHAR(100),
    years_of_experience INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    assigned_dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(100),
    due_date DATE,
    status VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    hours_allocated INTEGER
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_milestones TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO developer_user;

INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (2, 'Research', 'Building B', 750000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (3, 'HR', 'Building C', 200000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary_grade, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 5, 'Senior Dev');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary_grade, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 2, 4, 'Researcher');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary_grade, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-10', 1, 3, 'Junior Dev');
INSERT INTO employee_profiles (profile_id, emp_id, bio, skills, emergency_contact, years_of_experience) VALUES (1, 101, 'Experienced lead developer', ARRAY['Java', 'SQL', 'Python'], '911', 10);
INSERT INTO employee_profiles (profile_id, emp_id, bio, skills, emergency_contact, years_of_experience) VALUES (2, 102, 'Advanced researcher', ARRAY['Math', 'Data Analysis'], '112', 8);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, assigned_dept_id) VALUES (500, 'Core Migration', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, assigned_dept_id) VALUES (501, 'Future Tech', '2024-01-01', '2025-01-01', 2, 2);
INSERT INTO project_milestones (milestone_id, project_id, title, due_date, status) VALUES (1, 500, 'Phase 1', '2023-06-01', 'Completed');
INSERT INTO project_milestones (milestone_id, project_id, title, due_date, status) VALUES (2, 500, 'Phase 2', '2023-12-01', 'In Progress');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (1, 500, 101, 'Lead', 40);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (2, 500, 103, 'Support', 20);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (3, 501, 102, 'Lead', 30);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employee_profiles ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE projects ADD COLUMN current_status_code INTEGER;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_milestones ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN last_updated_at TIMESTAMP;
ALTER TABLE employee_profiles ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN building_code CHAR(2);
ALTER TABLE projects ADD COLUMN owner_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN alternate_email VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN is_public BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN project_role_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN secondary_emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN status_active BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN review_needed BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN hourly_rate_override NUMERIC(10, 2);
ALTER TABLE employee_profiles ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE departments ADD COLUMN tax_exempt BOOLEAN;
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE employees ADD COLUMN employee_category VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN milestone_group VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN team_lead_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE projects ADD COLUMN delivery_deadline DATE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE project_milestones ADD COLUMN quality_assurance_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN task_priority_weight INTEGER;
ALTER TABLE employee_profiles ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE employees ADD COLUMN badge_number INTEGER;
ALTER TABLE project_milestones ADD COLUMN milestone_weight DECIMAL(5, 2);
ALTER TABLE project_assignments ADD COLUMN assignment_notes TEXT;
ALTER TABLE employee_profiles ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE projects ADD COLUMN archive_ready BOOLEAN;
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN validation_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN supervisor_approval_status BOOLEAN;
ALTER TABLE employee_profiles ADD COLUMN security_clearance_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN project_visibility_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN dependency_ids INTEGER[];
ALTER TABLE project_assignments ADD COLUMN phase_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN health_insurance_plan VARCHAR(50);
ALTER TABLE departments ADD COLUMN primary_system_id INTEGER;
ALTER TABLE projects ADD COLUMN internal_notes_log TEXT;
ALTER TABLE employees ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE project_milestones ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE employee_profiles ADD COLUMN dietary_preferences TEXT;
ALTER TABLE departments ADD COLUMN management_style VARCHAR(50);
ALTER TABLE projects ADD COLUMN steering_committee_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE project_milestones ADD COLUMN estimated_man_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN billing_code VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN last_promotion_date DATE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN cloud_infrastructure_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_rating_latest DECIMAL(3, 2);
ALTER TABLE project_milestones ADD COLUMN milestone_template_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN task_deadline DATE;
ALTER TABLE employee_profiles ADD COLUMN education_degree VARCHAR(100);
ALTER TABLE departments ADD COLUMN department_website_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN regulatory_body_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN target_audience VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN;
ALTER TABLE employee_profiles ADD COLUMN preferred_work_days VARCHAR(50);
ALTER TABLE departments ADD COLUMN legacy_system_ref VARCHAR(50);
ALTER TABLE projects ADD COLUMN funding_source_id INTEGER;
ALTER TABLE employees ADD COLUMN secondary_dept_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN verification_date DATE;
ALTER TABLE project_assignments ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE employee_profiles ADD COLUMN gym_membership_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE projects ADD COLUMN automation_level INTEGER;
ALTER TABLE employees ADD COLUMN is_remote_employee BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN stakeholder_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_group_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN disability_accommodation_needed BOOLEAN;
ALTER TABLE departments ADD COLUMN sub_department_count INTEGER;
ALTER TABLE projects ADD COLUMN technical_debt_score INTEGER;
ALTER TABLE employees ADD COLUMN social_security_number_hash VARCHAR(128);
ALTER TABLE project_milestones ADD COLUMN testing_phase_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN feedback_score INTEGER;
ALTER TABLE employee_profiles ADD COLUMN emergency_notification_preference VARCHAR(20);
ALTER TABLE departments ADD COLUMN accounting_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN legacy_project_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN secondary_contact_number VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN is_recurring BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN assignment_priority VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN career_path_plan TEXT;
ALTER TABLE departments ADD COLUMN storage_capacity_limit BIGINT;
ALTER TABLE projects ADD COLUMN encryption_standard VARCHAR(50);
ALTER TABLE employees ADD COLUMN digital_signature_enabled BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN status_color_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN resource_pool_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN access_token_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN active_status_code INTEGER;
ALTER TABLE projects ADD COLUMN disaster_recovery_plan_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN preferred_pronouns VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN stakeholder_approval_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN task_description TEXT;
ALTER TABLE employee_profiles ADD COLUMN workspace_preferences TEXT;
ALTER TABLE departments ADD COLUMN environmental_impact_rating INTEGER;
ALTER TABLE projects ADD COLUMN client_representative VARCHAR(100);
ALTER TABLE employees ADD COLUMN talent_pool_rank INTEGER;
ALTER TABLE project_milestones ADD COLUMN release_version VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN billing_rate_multiplier DECIMAL(3, 2);
ALTER TABLE employee_profiles ADD COLUMN emergency_access_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN energy_consumption_tier INTEGER;
ALTER TABLE projects ADD COLUMN security_policy_version VARCHAR(20);
ALTER TABLE employees ADD COLUMN hardware_assignment_id VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN automated_deployment_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN performance_metric_target DECIMAL(5, 2);
ALTER TABLE employee_profiles ADD COLUMN mental_health_days_accrued INTEGER;
ALTER TABLE departments ADD COLUMN diversity_index_score DECIMAL(4, 2);
ALTER TABLE projects ADD COLUMN cross_platform_compatibility_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN employee_sentiment_score INTEGER;
ALTER TABLE project_milestones ADD COLUMN archival_date DATE;
ALTER TABLE project_assignments ADD COLUMN resource_utilization_goal_pct INTEGER;
ALTER TABLE employee_profiles ADD COLUMN internal_wiki_page_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_audit_required BOOLEAN;
ALTER TABLE projects ADD COLUMN software_license_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN biometric_data_id VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN performance_target_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN cross_functional_role_flag BOOLEAN;
ALTER TABLE employee_profiles ADD COLUMN remote_access_vpn_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN sustainability_initiative_id INTEGER;
ALTER TABLE projects ADD COLUMN performance_dashboard_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN digital_wallet_address VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN operational_impact_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN peer_review_score_total INTEGER;
ALTER TABLE employee_profiles ADD COLUMN office_ergonomics_score INTEGER;
ALTER TABLE departments ADD COLUMN public_facing_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN vendor_agreement_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN wellness_tracker_id VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN stakeholder_feedback_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN team_collaboration_factor DECIMAL(3, 2);
ALTER TABLE employee_profiles ADD COLUMN project_portfolio_link VARCHAR(255);
ALTER TABLE departments ADD COLUMN regulatory_compliance_tier INTEGER;
ALTER TABLE projects ADD COLUMN research_phase_indicator VARCHAR(20);
ALTER TABLE employees ADD COLUMN biometric_last_verified TIMESTAMP;
ALTER TABLE project_milestones ADD COLUMN compliance_check_date DATE;
ALTER TABLE project_assignments ADD COLUMN milestone_contribution_weight INTEGER;
ALTER TABLE employee_profiles ADD COLUMN professional_development_funds_remaining NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN facility_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN agile_sprint_duration_days INTEGER;
ALTER TABLE employees ADD COLUMN training_completion_status BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN critical_path_indicator BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN task_category_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN mentorship_program_participation BOOLEAN;
ALTER TABLE departments ADD COLUMN disaster_recovery_group_id INTEGER;
ALTER TABLE projects ADD COLUMN environmental_audit_due_date DATE;
ALTER TABLE employees ADD COLUMN last_compliance_training_date DATE;
ALTER TABLE project_milestones ADD COLUMN resource_requirement_estimate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN performance_bonus_eligible BOOLEAN;
ALTER TABLE employee_profiles ADD COLUMN community_service_hours_logged INTEGER;
ALTER TABLE departments ADD COLUMN primary_vendor_id INTEGER;
ALTER TABLE projects ADD COLUMN project_management_methodology VARCHAR(50);
ALTER TABLE employees ADD COLUMN global_id VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN milestone_description_summary TEXT;
ALTER TABLE project_assignments ADD COLUMN quality_assessment_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN library_access_level INTEGER;
ALTER TABLE departments ADD COLUMN office_supply_budget_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN security_certification_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_promotion_review_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN sub_milestone_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_chain_status VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN language_proficiency_json_placeholder VARCHAR(255);
ALTER TABLE departments ADD COLUMN audit_trail_log_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN innovation_score INTEGER;
ALTER TABLE employees ADD COLUMN remote_setup_status_code INTEGER;
ALTER TABLE project_milestones ADD COLUMN milestone_type_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN task_complexity_rating INTEGER;
ALTER TABLE employee_profiles ADD COLUMN global_search_ranking_score INTEGER;
ALTER TABLE departments ADD COLUMN operational_cost_center_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN system_integration_status_code INTEGER;
ALTER TABLE employees ADD COLUMN internal_platform_role_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN time_off_request_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN preferred_theme_setting VARCHAR(20);
ALTER TABLE departments ADD COLUMN communication_channel_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN global_project_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN compliance_training_required BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN milestone_success_criteria TEXT;
ALTER TABLE project_assignments ADD COLUMN project_task_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN user_security_token_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN administrative_zone_id INTEGER;
ALTER TABLE projects ADD COLUMN development_stage_code INTEGER;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN project_phase_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN billing_category_code VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN internal_chat_handle VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_security_level INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_management_plan_id INTEGER;
ALTER TABLE employees ADD COLUMN secondary_identity_key VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN archival_status_code INTEGER;
ALTER TABLE project_assignments ADD COLUMN assignment_type_code VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN feedback_read_status BOOLEAN;
ALTER TABLE departments ADD COLUMN organization_structure_level INTEGER;
ALTER TABLE projects ADD COLUMN vendor_risk_score INTEGER;
ALTER TABLE employees ADD COLUMN last_performance_appraisal_date DATE;
ALTER TABLE project_milestones ADD COLUMN automated_testing_log_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN task_sequence_number INTEGER;
ALTER TABLE employee_profiles ADD COLUMN professional_network_visibility BOOLEAN;
ALTER TABLE departments ADD COLUMN strategic_importance_rating INTEGER;
ALTER TABLE projects ADD COLUMN external_collaboration_allowed BOOLEAN;
ALTER TABLE employees ADD COLUMN biometric_verification_status BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN milestone_governance_rule_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_allocation_method_code VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN career_development_goal_text TEXT;
ALTER TABLE departments ADD COLUMN regional_office_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN data_sovereignty_region_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN system_access_revoked_flag BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN resource_usage_logs_url VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN operational_efficiency_metric DECIMAL(5, 2);
ALTER TABLE employee_profiles ADD COLUMN cloud_storage_quota_gb INTEGER;
ALTER TABLE departments ADD COLUMN audit_compliance_status_code INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE employees ADD COLUMN biometric_device_id VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN contingency_fund_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN task_dependency_chain_id VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN remote_desk_setup_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN administrative_contact_info VARCHAR(255);
ALTER TABLE projects ADD COLUMN security_audit_required BOOLEAN;
ALTER TABLE employees ADD COLUMN platform_access_enabled BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN workflow_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN internal_task_id VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN preferred_notification_method VARCHAR(20);
ALTER TABLE departments ADD COLUMN departmental_vision_statement TEXT;
ALTER TABLE projects ADD COLUMN system_architecture_diagram_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN profile_completeness_percentage INTEGER;
ALTER TABLE project_milestones ADD COLUMN milestone_approval_date DATE;
ALTER TABLE project_assignments ADD COLUMN resource_load_balance_flag BOOLEAN;
ALTER TABLE employee_profiles ADD COLUMN digital_signature_key_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN compliance_officer_id INTEGER;
ALTER TABLE projects ADD COLUMN strategic_goal_id INTEGER;
ALTER TABLE employees ADD COLUMN security_badge_type VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN testing_coverage_percentage DECIMAL(5, 2);
ALTER TABLE project_assignments ADD COLUMN assignment_confirmation_required BOOLEAN;
ALTER TABLE employee_profiles ADD COLUMN workspace_location_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_budget_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_closure_report_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN last_login_ip_address VARCHAR(45);
ALTER TABLE project_milestones ADD COLUMN milestone_notes_internal TEXT;
ALTER TABLE project_assignments ADD COLUMN resource_priority_score INTEGER;
ALTER TABLE employee_profiles ADD COLUMN project_engagement_score INTEGER;
ALTER TABLE departments ADD COLUMN facility_maintenance_cycle_days INTEGER;
ALTER TABLE projects ADD COLUMN legacy_system_migration_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_directory_visibility BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN cross_departmental_coordination_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN task_review_required BOOLEAN;
ALTER TABLE employee_profiles ADD COLUMN user_pref_language_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN global_business_unit_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_mitigation_plan_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN digital_badge_id VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN milestone_status_log_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN assignment_expiry_date DATE;
ALTER TABLE employee_profiles ADD COLUMN active_project_count INTEGER;
ALTER TABLE departments ADD COLUMN office_layout_id INTEGER;
ALTER TABLE projects ADD COLUMN project_creation_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN milestone_impact_analysis_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_management_group_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN virtual_meeting_preference VARCHAR(20)