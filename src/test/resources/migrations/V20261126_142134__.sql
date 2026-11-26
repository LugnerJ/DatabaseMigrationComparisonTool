DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    priority INTEGER DEFAULT 1,
    status VARCHAR(20)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    complexity_score INTEGER,
    status VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(50),
    hours_allocated INTEGER,
    start_date DATE,
    end_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE(status) ON tasks TO developer_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments VALUES (2, 'Design', 'Building B', 200000);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@corp.com', '2020-01-01', 1, 95000, 'Senior Eng');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', '2021-03-15', 1, 85000, 'Junior Eng');
INSERT INTO projects VALUES (5001, 'Cloud Migration', '2023-06-01', '2024-06-01', 101, 3, 'Active');
INSERT INTO tasks VALUES (9001, 5001, 'Database Schema Setup', 40, 102, '2023-07-01', 5, 'Open');
INSERT INTO project_assignments VALUES (1, 102, 5001, 'Developer', 160, '2023-06-01', '2024-06-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_number INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_total INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN seniority_level INTEGER;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE projects ADD COLUMN environment VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN productivity_rating INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE projects ADD COLUMN regional_office_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_logged INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN languages_spoken TEXT;
ALTER TABLE tasks ADD COLUMN ticket_reference_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE departments ADD COLUMN access_level_requirement INTEGER;
ALTER TABLE employees ADD COLUMN background_check_date DATE;
ALTER TABLE tasks ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN license_key VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN daily_standup_attended BOOLEAN;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot_number INTEGER;
ALTER TABLE tasks ADD COLUMN dependencies_resolved BOOLEAN;
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE tasks ADD COLUMN developer_comments TEXT;
ALTER TABLE projects ADD COLUMN source_repository_url TEXT;
ALTER TABLE project_assignments ADD COLUMN weekly_performance_score INTEGER;
ALTER TABLE departments ADD COLUMN core_business_unit BOOLEAN;
ALTER TABLE employees ADD COLUMN health_insurance_plan_id INTEGER;
ALTER TABLE tasks ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE departments ADD COLUMN energy_rating_score INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN effort_log_id INTEGER;
ALTER TABLE projects ADD COLUMN contract_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN remote_work_days_per_week INTEGER;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_access_enabled BOOLEAN;
ALTER TABLE tasks ADD COLUMN automated_testing_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN project_lead_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN team_lead_id INTEGER;
ALTER TABLE employees ADD COLUMN is_contractor BOOLEAN;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN city VARCHAR(50);
ALTER TABLE employees ADD COLUMN country VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN max_headcount INTEGER;
ALTER TABLE departments ADD COLUMN primary_software_stack TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN wiki_page_url TEXT;
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(10);
ALTER TABLE tasks ADD COLUMN jira_ticket_id VARCHAR(20);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN is_urgent BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN task_load_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_lead_role BOOLEAN;
ALTER TABLE departments ADD COLUMN budget_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN linkedin_profile TEXT;
ALTER TABLE employees ADD COLUMN github_username VARCHAR(50);
ALTER TABLE projects ADD COLUMN cost_center_id INTEGER;
ALTER TABLE projects ADD COLUMN expected_roi NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN testing_coverage_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN design_file_link TEXT;
ALTER TABLE tasks ADD COLUMN is_backlog_item BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN project_manager_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN skill_gaps_identified TEXT;
ALTER TABLE employees ADD COLUMN performance_review_date DATE;
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE projects ADD COLUMN launch_checklist_completed BOOLEAN;
ALTER TABLE departments ADD COLUMN regional_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN vendor_contact_list TEXT;
ALTER TABLE tasks ADD COLUMN retest_required BOOLEAN;
ALTER TABLE tasks ADD COLUMN block_reason TEXT;
ALTER TABLE projects ADD COLUMN sunset_date DATE;
ALTER TABLE project_assignments ADD COLUMN hours_remaining INTEGER;
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE employees ADD COLUMN work_from_home_eligible BOOLEAN;
ALTER TABLE departments ADD COLUMN emergency_evacuation_plan TEXT;
ALTER TABLE projects ADD COLUMN marketing_campaign_id INTEGER;
ALTER TABLE tasks ADD COLUMN verification_step_count INTEGER;
ALTER TABLE projects ADD COLUMN client_feedback_rating INTEGER;
ALTER TABLE projects ADD COLUMN feature_set_json TEXT;
ALTER TABLE departments ADD COLUMN legacy_system_id INTEGER;
ALTER TABLE employees ADD COLUMN direct_report_count INTEGER;
ALTER TABLE projects ADD COLUMN phase_id INTEGER;
ALTER TABLE tasks ADD COLUMN developer_assigned_timestamp TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN last_modified_by VARCHAR(50);
ALTER TABLE departments ADD COLUMN active_project_count INTEGER;
ALTER TABLE employees ADD COLUMN employment_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_standard_id INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_qa_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN manager_notes TEXT;
ALTER TABLE departments ADD COLUMN fiscal_year_end_month INTEGER;
ALTER TABLE employees ADD COLUMN is_manager BOOLEAN;
ALTER TABLE projects ADD COLUMN is_archive_ready BOOLEAN;
ALTER TABLE tasks ADD COLUMN acceptance_criteria_text TEXT;
ALTER TABLE project_assignments ADD COLUMN assigned_date DATE;
ALTER TABLE departments ADD COLUMN cost_allocation_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE projects ADD COLUMN stakeholders_list TEXT;
ALTER TABLE tasks ADD COLUMN review_needed BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN allocation_confirmed BOOLEAN;
ALTER TABLE departments ADD COLUMN team_building_budget INTEGER;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE tasks ADD COLUMN rollback_plan_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN shadow_user_id INTEGER;
ALTER TABLE departments ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE employees ADD COLUMN sabbatical_balance INTEGER;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN;
ALTER TABLE tasks ADD COLUMN dependency_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_active_assignment BOOLEAN;
ALTER TABLE departments ADD COLUMN security_clearance_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN payroll_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN billing_cycle_days INTEGER;
ALTER TABLE tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_assignments ADD COLUMN primary_contact_method VARCHAR(20);
ALTER TABLE departments ADD COLUMN office_supplies_budget INTEGER;
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN kpi_goal_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN acceptance_date DATE;
ALTER TABLE project_assignments ADD COLUMN resource_status_id INTEGER;
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_relationship VARCHAR(50);
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE tasks ADD COLUMN deployment_retry_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN total_earned_hours INTEGER;
ALTER TABLE departments ADD COLUMN primary_language_code VARCHAR(5);
ALTER TABLE employees ADD COLUMN office_floor_access_level INTEGER;
ALTER TABLE projects ADD COLUMN launch_region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN task_type_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN overtime_hours_logged INTEGER;
ALTER TABLE departments ADD COLUMN internal_wiki_url TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(3);
ALTER TABLE projects ADD COLUMN secondary_lead_id INTEGER;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN;
ALTER TABLE departments ADD COLUMN meeting_room_id INTEGER;
ALTER TABLE employees ADD COLUMN dietary_notes TEXT;
ALTER TABLE projects ADD COLUMN integration_status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN is_external_task BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN contract_reference_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN management_style VARCHAR(50);
ALTER TABLE employees ADD COLUMN talent_pool_id INTEGER;
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE tasks ADD COLUMN expected_testing_start_date DATE;
ALTER TABLE project_assignments ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN annual_review_cycle_months INTEGER;
ALTER TABLE employees ADD COLUMN employee_handbook_signed_date DATE;
ALTER TABLE projects ADD COLUMN architecture_diagram_link TEXT;
ALTER TABLE tasks ADD COLUMN code_review_passed BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN project_specific_role_id INTEGER;
ALTER TABLE departments ADD COLUMN department_head_signature_url TEXT;
ALTER TABLE employees ADD COLUMN visa_expiry_date DATE;
ALTER TABLE projects ADD COLUMN support_level_required VARCHAR(20);
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN access_level_granted INTEGER;
ALTER TABLE departments ADD COLUMN library_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_hardware_returned BOOLEAN;
ALTER TABLE projects ADD COLUMN data_privacy_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN architecture_decision_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN weekly_report_required BOOLEAN;
ALTER TABLE departments ADD COLUMN innovation_score INTEGER;
ALTER TABLE employees ADD COLUMN last_training_date DATE;
ALTER TABLE projects ADD COLUMN infrastructure_as_code_path TEXT;
ALTER TABLE tasks ADD COLUMN data_migration_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN feedback_score_aggregate NUMERIC(4, 2);
ALTER TABLE departments ADD COLUMN parent_org_unit_id INTEGER;
ALTER TABLE employees ADD COLUMN is_on_probation BOOLEAN;
ALTER TABLE projects ADD COLUMN risk_mitigation_plan_text TEXT;
ALTER TABLE tasks ADD COLUMN documentation_updated_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN training_requirements_met BOOLEAN;
ALTER TABLE departments ADD COLUMN building_access_badge_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number_last_four VARCHAR(4);
ALTER TABLE projects ADD COLUMN launch_date_estimate DATE;
ALTER TABLE tasks ADD COLUMN pre_requisite_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_temp_assignment BOOLEAN;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_service_level_agreement_id INTEGER;
ALTER TABLE tasks ADD COLUMN acceptance_test_case_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN task_completion_time_average NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN organizational_rank INTEGER;
ALTER TABLE employees ADD COLUMN is_eligible_for_bonus BOOLEAN;
ALTER TABLE projects ADD COLUMN cloud_provider_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN developer_task_category_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN time_off_taken_days INTEGER;
ALTER TABLE departments ADD COLUMN primary_business_objective TEXT;
ALTER TABLE employees ADD COLUMN is_key_personnel BOOLEAN;
ALTER TABLE projects ADD COLUMN release_version_id INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_resolution_date DATE;
ALTER TABLE project_assignments ADD COLUMN assignment_type_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN fiscal_quarter_active BOOLEAN;
ALTER TABLE employees ADD COLUMN primary_project_id INTEGER;
ALTER TABLE projects ADD COLUMN automation_tier_level INTEGER;
ALTER TABLE tasks ADD COLUMN performance_benchmark_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN total_budget_consumed NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN training_budget_allocation INTEGER;
ALTER TABLE employees ADD COLUMN is_mentor BOOLEAN;
ALTER TABLE projects ADD COLUMN support_email_alias VARCHAR(100);
ALTER TABLE tasks ADD COLUMN technical_debt_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary_project_assignment BOOLEAN;
ALTER TABLE departments ADD COLUMN location_latitude NUMERIC(10, 8);
ALTER TABLE employees ADD COLUMN relocation_package_id INTEGER;
ALTER TABLE projects ADD COLUMN primary_programming_language VARCHAR(50);
ALTER TABLE tasks ADD COLUMN is_blocking_issue BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN location_longitude NUMERIC(10, 8);
ALTER TABLE employees ADD COLUMN work_visa_type_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN repository_visibility_status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN acceptance_test_result_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN billing_rate_per_hour NUMERIC(10, 2)