DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE team_members (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    joined_date TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 100000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO departments (name, code, budget) VALUES ('Finance', 'FIN', 300000.00);
INSERT INTO departments (name, code, budget) VALUES ('Operations', 'OPS', 400000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000, 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, '2021-03-22', 85000, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2019-05-10', 70000, 'HR Manager');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Diana', 'Prince', 'diana@company.com', 3, '2022-08-01', 75000, 'Marketing Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Evan', 'Wright', 'evan@company.com', 4, '2023-01-10', 80000, 'Financial Analyst');

INSERT INTO projects (project_name, start_date, end_date, status, priority, description) VALUES ('Cloud Migration', '2024-01-01', '2024-06-30', 'In Progress', 1, 'Migrating on-premise servers to AWS cloud.');
INSERT INTO projects (project_name, start_date, end_date, status, priority, description) VALUES ('Website Redesign', '2024-02-01', '2024-05-01', 'Planning', 2, 'Revamping the user interface.');
INSERT INTO projects (project_name, start_date, end_date, status, priority, description) VALUES ('Security Audit', '2024-03-01', '2024-04-01', 'Completed', 3, 'Internal security compliance check.');

INSERT INTO tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Database Schema Setup', 'Define tables and relationships.', 1, 20);
INSERT INTO tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'API Implementation', 'Build core REST endpoints.', 2, 40);
INSERT INTO tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (2, 'UX Wireframes', 'Design new site flow.', 4, 30);
INSERT INTO tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (3, 'Log Analysis', 'Review system logs.', 5, 15);

INSERT INTO project_assignments (project_id, employee_id) VALUES (1, 1);
INSERT INTO project_assignments (project_id, employee_id) VALUES (1, 2);
INSERT INTO project_assignments (project_id, employee_id) VALUES (2, 4);
INSERT INTO project_assignments (project_id, employee_id) VALUES (3, 5);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Base schema created.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Authentication endpoints are pending.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 5, 'Audit shows no critical issues.');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE team_members ADD COLUMN designation_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_internal BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE tasks ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE team_members ALTER COLUMN joined_date SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE tasks ADD COLUMN created_by INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(id);
ALTER TABLE team_members ADD COLUMN project_id INTEGER REFERENCES projects(id);
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE task_comments ADD COLUMN update_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE team_members ADD COLUMN report_to_manager_id INTEGER REFERENCES employees(id);
ALTER TABLE project_assignments ADD COLUMN status_updates_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN status_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN regional_code INTEGER;
ALTER TABLE team_members ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN access_rights VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE departments ADD COLUMN region_name VARCHAR(100);
ALTER TABLE team_members ADD COLUMN efficiency_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN comment_type VARCHAR(20) DEFAULT 'general';
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholder_info TEXT;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE team_members ADD COLUMN certifications TEXT;
ALTER TABLE project_assignments ADD COLUMN review_cycle_days INTEGER;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN success_metrics TEXT;
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE team_members ADD COLUMN availability_percent INTEGER;
ALTER TABLE project_assignments ADD COLUMN user_notes TEXT;
ALTER TABLE task_comments ADD COLUMN original_message_id INTEGER;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN task_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE team_members ADD COLUMN mentor_id INTEGER REFERENCES employees(id);
ALTER TABLE project_assignments ADD COLUMN permission_set_id INTEGER;
ALTER TABLE task_comments ADD COLUMN platform_source VARCHAR(50);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE projects ADD COLUMN client_company_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN blocker_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN department_type VARCHAR(50);
ALTER TABLE team_members ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN evaluation_score INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN remote_work_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN milestone_date DATE;
ALTER TABLE tasks ADD COLUMN workflow_stage VARCHAR(50);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE team_members ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE project_assignments ADD COLUMN work_from_home_days INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE employees ADD COLUMN social_security_number_mask VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE departments ADD COLUMN waste_management_plan BOOLEAN DEFAULT FALSE;
ALTER TABLE team_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN author_ip_address VARCHAR(45);
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(1024);
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE departments ADD COLUMN cleaning_crew_name VARCHAR(100);
ALTER TABLE team_members ADD COLUMN last_review_date DATE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE task_comments ADD COLUMN system_log_info TEXT;
ALTER TABLE employees ADD COLUMN payroll_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN environmental_impact_rating INTEGER;
ALTER TABLE tasks ADD COLUMN testing_cycle_id INTEGER;
ALTER TABLE departments ADD COLUMN audit_required BOOLEAN DEFAULT TRUE;
ALTER TABLE team_members ADD COLUMN project_contribution_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_access_token VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INTEGER;
ALTER TABLE employees ADD COLUMN license_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN launch_checklist_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN validation_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN access_restriction_policy TEXT;
ALTER TABLE team_members ADD COLUMN vacation_balance INTEGER;
ALTER TABLE project_assignments ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE task_comments ADD COLUMN notification_sent BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN retirement_plan_enrolled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN feedback_required BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN archival_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN inventory_managed BOOLEAN DEFAULT FALSE;
ALTER TABLE team_members ADD COLUMN skill_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN weekly_capacity_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN character_count INTEGER;
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_theme VARCHAR(50);
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE departments ADD COLUMN energy_consumption_unit VARCHAR(20);
ALTER TABLE team_members ADD COLUMN total_projects_completed INTEGER;
ALTER TABLE project_assignments ADD COLUMN manager_approval_date TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN moderation_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN disability_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN revenue_projection NUMERIC(18, 2);
ALTER TABLE tasks ADD COLUMN issue_tracking_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN environmental_compliant BOOLEAN DEFAULT TRUE;
ALTER TABLE team_members ADD COLUMN role_description TEXT;
ALTER TABLE project_assignments ADD COLUMN project_role_notes TEXT;
ALTER TABLE task_comments ADD COLUMN session_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN gender_identity VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(1024);
ALTER TABLE tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN fire_safety_contact VARCHAR(100);
ALTER TABLE team_members ADD COLUMN daily_standup_participation BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN task_completion_rate FLOAT;
ALTER TABLE task_comments ADD COLUMN edit_history_id INTEGER;
ALTER TABLE employees ADD COLUMN personal_web_url VARCHAR(1024);
ALTER TABLE projects ADD COLUMN complexity_factor FLOAT;
ALTER TABLE tasks ADD COLUMN automated_testing_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN emergency_assembly_point VARCHAR(255);
ALTER TABLE team_members ADD COLUMN primary_skill_category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN team_internal_id VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN text_direction VARCHAR(10);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN storage_location_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_complexity_points INTEGER;
ALTER TABLE departments ADD COLUMN total_assets_value NUMERIC(18, 2);
ALTER TABLE team_members ADD COLUMN years_of_experience INTEGER;
ALTER TABLE project_assignments ADD COLUMN contribution_ratio FLOAT;
ALTER TABLE task_comments ADD COLUMN verification_hash VARCHAR(64);
ALTER TABLE employees ADD COLUMN referral_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN legacy_system_migration_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN risk_mitigation_plan TEXT;
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE team_members ADD COLUMN primary_responsibility TEXT;
ALTER TABLE project_assignments ADD COLUMN project_engagement_score INTEGER;
ALTER TABLE task_comments ADD COLUMN original_timestamp TIMESTAMP;
ALTER TABLE employees ADD COLUMN notice_period_days INTEGER;
ALTER TABLE projects ADD COLUMN client_satisfaction_score INTEGER;
ALTER TABLE tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE team_members ADD COLUMN career_path_label VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN peer_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN client_visible BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN final_verification_by INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN internal_budget_code VARCHAR(20);
ALTER TABLE team_members ADD COLUMN project_interest_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_end_date TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN is_flagged_for_review BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN tax_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN strategic_importance_level INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_cycle_number INTEGER;
ALTER TABLE departments ADD COLUMN building_id VARCHAR(20);
ALTER TABLE team_members ADD COLUMN mentor_assigned_date DATE;
ALTER TABLE project_assignments ADD COLUMN project_hours_cap INTEGER;
ALTER TABLE task_comments ADD COLUMN user_agent_info VARCHAR(500);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_audience VARCHAR(100);
ALTER TABLE tasks ADD COLUMN completion_notes TEXT;
ALTER TABLE departments ADD COLUMN floor_area_sqft INTEGER;
ALTER TABLE team_members ADD COLUMN team_building_activity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary_project BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN comment_sentiment_score FLOAT;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE tasks ADD COLUMN code_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN is_profitable BOOLEAN DEFAULT TRUE;
ALTER TABLE team_members ADD COLUMN remote_setup_complete BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN project_team_lead_id INTEGER REFERENCES employees(id);
ALTER TABLE task_comments ADD COLUMN cross_reference_task_id INTEGER;
ALTER TABLE employees ADD COLUMN internal_account_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN marketing_campaign_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN task_severity_ranking INTEGER;
ALTER TABLE departments ADD COLUMN climate_control_status BOOLEAN DEFAULT TRUE;
ALTER TABLE team_members ADD COLUMN last_training_date DATE;
ALTER TABLE project_assignments ADD COLUMN task_priority_override BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN deleted_by_user_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_medical_info TEXT;
ALTER TABLE projects ADD COLUMN research_phase_required BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN implementation_plan_file_path VARCHAR(1024);
ALTER TABLE departments ADD COLUMN maintenance_schedule_id VARCHAR(50);
ALTER TABLE team_members ADD COLUMN preferred_working_hours VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN project_milestone_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN corporate_credit_card_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN testing_framework VARCHAR(50);
ALTER TABLE departments ADD COLUMN total_staff_capacity INTEGER;
ALTER TABLE team_members ADD COLUMN project_assignment_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_role_rank INTEGER;
ALTER TABLE task_comments ADD COLUMN moderation_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_portal_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN task_complexity_rating INTEGER;
ALTER TABLE departments ADD COLUMN security_clearance_required_level INTEGER;
ALTER TABLE team_members ADD COLUMN office_seat_number VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN hours_logged_total INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_analysis_result VARCHAR(50);
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE tasks ADD COLUMN testing_environment VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_manager_name VARCHAR(100);
ALTER TABLE team_members ADD COLUMN work_from_home_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN internal_rate_multiplier FLOAT;
ALTER TABLE task_comments ADD COLUMN is_approved_by_moderator BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN employee_badge_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN infrastructure_requirements TEXT;
ALTER TABLE tasks ADD COLUMN deployment_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN operational_cost_code VARCHAR(20);
ALTER TABLE team_members ADD COLUMN project_lead_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN project_management_portal_access BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN user_feedback_score INTEGER;
ALTER TABLE employees ADD COLUMN workstation_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE tasks ADD COLUMN validation_required BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN public_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE team_members ADD COLUMN last_promotion_date DATE;
ALTER TABLE project_assignments ADD COLUMN project_member_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN comment_thread_id INTEGER;
ALTER TABLE employees ADD COLUMN payroll_frequency VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_charter_document_path VARCHAR(1024);
ALTER TABLE tasks ADD COLUMN peer_review_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN room_count INTEGER;
ALTER TABLE team_members ADD COLUMN project_feedback_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN contribution_level_indicator VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN user_reputation_impact INTEGER;
ALTER TABLE employees ADD COLUMN job_grade_level VARCHAR(10);
ALTER TABLE projects ADD COLUMN resource_allocation_strategy VARCHAR(50);
ALTER TABLE tasks ADD COLUMN archival_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN energy_monitoring_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE team_members ADD COLUMN cross_functional_role_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN project_specific_rate NUMERIC(10, 2);
ALTER TABLE task_comments ADD COLUMN is_hidden_from_public BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN preferred_work_location VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_contact_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN task_dependency_chain TEXT;
ALTER TABLE departments ADD COLUMN safety_rating_index INTEGER;
ALTER TABLE team_members ADD COLUMN project_resource_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN internal_collaboration_score INTEGER;
ALTER TABLE task_comments ADD COLUMN auto_generated_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN visa_expiry_date DATE;
ALTER TABLE projects ADD COLUMN data_privacy_level VARCHAR(50);
ALTER TABLE tasks ADD COLUMN quality_assurance_pass BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN floor_usage_type VARCHAR(50);
ALTER TABLE team_members ADD COLUMN resource_utilization_percent INTEGER;
ALTER TABLE project_assignments ADD COLUMN time_off_blocked_dates_text TEXT;
ALTER TABLE task_comments ADD COLUMN comment_category_id INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN launch_date TIMESTAMP;
ALTER TABLE tasks ADD COLUMN resource_requirements_text TEXT;
ALTER TABLE departments ADD COLUMN waste_recycling_policy_id VARCHAR(50);
ALTER TABLE team_members ADD COLUMN skill_update_frequency_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN role_description_specific TEXT;
ALTER TABLE task_comments ADD COLUMN moderation_action_taken_by VARCHAR(100)