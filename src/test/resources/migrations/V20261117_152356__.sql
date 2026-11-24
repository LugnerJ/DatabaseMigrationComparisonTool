DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_user;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget_limit NUMERIC(15, 2),
    location_id INTEGER,
    manager_id INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(100),
    is_full_time BOOLEAN DEFAULT TRUE,
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(50),
    office_room_number VARCHAR(20)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    priority_level INTEGER DEFAULT 1,
    status_code VARCHAR(20),
    total_estimated_hours INTEGER,
    is_internal BOOLEAN DEFAULT FALSE,
    project_lead_id INTEGER REFERENCES employees(id),
    notes TEXT
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    progress_percentage INTEGER DEFAULT 0,
    complexity_score INTEGER DEFAULT 5,
    tag_list TEXT[],
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_pinned BOOLEAN DEFAULT FALSE,
    edited_at TIMESTAMP WITH TIME ZONE
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    allocated_hours_per_week INTEGER,
    start_date DATE NOT NULL,
    is_primary_assignment BOOLEAN DEFAULT TRUE,
    UNIQUE(project_id, employee_id)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
INSERT INTO departments (name, code, budget_limit, description) VALUES ('Engineering', 'ENG', 500000.00, 'Software development and hardware engineering');
INSERT INTO departments (name, code, budget_limit, description) VALUES ('Human Resources', 'HR', 100000.00, 'Recruitment and personnel management');
INSERT INTO departments (name, code, budget_limit, description) VALUES ('Marketing', 'MKT', 250000.00, 'Public relations and advertising');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, job_title) VALUES ('Bob', 'Johnson', 'bob@company.com', '2021-03-22', 1, 'Junior Developer');
INSERT INTO projects (title, start_date, department_id, project_lead_id, status_code) VALUES ('Cloud Migration', '2023-06-01', 1, 1, 'IN_PROGRESS');
INSERT INTO tasks (project_id, title, assigned_to, due_date, complexity_score) VALUES (1, 'Setup Kubernetes', 2, '2023-12-31', 8);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Ensure the nodes are scaled correctly.');
INSERT INTO project_assignments (project_id, employee_id, role_description, allocated_hours_per_week, start_date) VALUES (1, 2, 'DevOps support', 40, '2023-06-01');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN category_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'public';
ALTER TABLE departments ADD COLUMN site_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN target_budget NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN escalation_path VARCHAR(255);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_relationship VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE tasks ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN previous_experience_years INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN exit_interview_date DATE;
ALTER TABLE departments ADD COLUMN founding_year INTEGER;
ALTER TABLE projects ADD COLUMN stakeholders_list TEXT[];
ALTER TABLE employees ADD COLUMN remote_work_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN flagged_as_spam BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_wiki_link TEXT;
ALTER TABLE projects ADD COLUMN methodology_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN bonus_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE projects ADD COLUMN technical_debt_ratio NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE tasks ADD COLUMN dependency_graph_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN cost_rate_per_hour NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN active_project_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN data_classification_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN sub_department_of INTEGER;
ALTER TABLE projects ADD COLUMN sustainability_impact_score INTEGER;
ALTER TABLE employees ADD COLUMN badge_access_id VARCHAR(20);
ALTER TABLE tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN primary_technology_stack TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN archival_date DATE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_sector VARCHAR(5);
ALTER TABLE projects ADD COLUMN financial_model_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN current_manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN recurring_frequency VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN project_role_level INTEGER;
ALTER TABLE departments ADD COLUMN procurement_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN marketing_campaign_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN employee_status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE task_comments ADD COLUMN platform_source VARCHAR(20);
ALTER TABLE departments ADD COLUMN physical_access_restriction BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN architecture_diagram_link TEXT;
ALTER TABLE employees ADD COLUMN contract_end_date DATE;
ALTER TABLE tasks ADD COLUMN automated_deployment_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN department_recharge_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN safety_rating INTEGER;
ALTER TABLE projects ADD COLUMN project_owner_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN certifications_list TEXT[];
ALTER TABLE tasks ADD COLUMN resolution_reason_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN attachment_exists BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN maintenance_schedule_day VARCHAR(10);
ALTER TABLE projects ADD COLUMN quality_assurance_lead_id INTEGER;
ALTER TABLE employees ADD COLUMN full_time_equivalent_ratio NUMERIC(3, 2);
ALTER TABLE tasks ADD COLUMN quality_check_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN availability_percent INTEGER;
ALTER TABLE departments ADD COLUMN energy_usage_metric NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN external_party_reference VARCHAR(100);
ALTER TABLE employees ADD COLUMN retirement_eligibility_date DATE;
ALTER TABLE tasks ADD COLUMN complexity_multiplier NUMERIC(4, 2);
ALTER TABLE task_comments ADD COLUMN thread_depth INTEGER;
ALTER TABLE departments ADD COLUMN ventilation_system_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_charter_url TEXT;
ALTER TABLE employees ADD COLUMN workstation_id VARCHAR(20);
ALTER TABLE tasks ADD COLUMN test_coverage_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_allocation_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN project_template_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN language_proficiency_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN review_cycle_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN visibility_group_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN storage_capacity_limit INTEGER;
ALTER TABLE projects ADD COLUMN data_retention_policy_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN payroll_bank_account_hash VARCHAR(255);
ALTER TABLE tasks ADD COLUMN task_type_id VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN utilization_rate_target INTEGER;
ALTER TABLE departments ADD COLUMN lighting_system_zone VARCHAR(10);
ALTER TABLE projects ADD COLUMN regulatory_body_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN health_insurance_plan_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_mask_id INTEGER;
ALTER TABLE departments ADD COLUMN occupancy_threshold INTEGER;
ALTER TABLE projects ADD COLUMN resource_group_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_login_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN sprint_velocity_impact NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN project_access_level_id INTEGER;
ALTER TABLE departments ADD COLUMN building_id_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN disability_accommodation_needs TEXT;
ALTER TABLE tasks ADD COLUMN milestone_marker_id VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN metadata_payload_raw TEXT;
ALTER TABLE departments ADD COLUMN waste_disposal_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN governance_committee_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN travel_authorization_level INTEGER;
ALTER TABLE tasks ADD COLUMN bug_severity_id VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN override_hourly_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN emergency_exit_point_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN audit_requirement_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN work_visa_expiration_date DATE;
ALTER TABLE tasks ADD COLUMN parallel_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN response_time_seconds INTEGER;
ALTER TABLE departments ADD COLUMN parking_spot_allocation_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN funding_source_account_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN training_status_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN resource_dependency_lock BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN cross_functional_role_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN cooling_system_efficiency_score NUMERIC(4, 2);
ALTER TABLE projects ADD COLUMN environment_stage_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN security_clearance_expiry_date DATE;
ALTER TABLE tasks ADD COLUMN batch_processing_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN session_id_reference VARCHAR(50);
ALTER TABLE departments ADD COLUMN water_usage_metric NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN primary_language_used VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_notification_preference VARCHAR(20);
ALTER TABLE tasks ADD COLUMN validation_logic_hash VARCHAR(64);
ALTER TABLE project_assignments ADD COLUMN access_expiry_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN solar_panel_id_reference VARCHAR(20);
ALTER TABLE projects ADD COLUMN vendor_contract_identifier VARCHAR(50);
ALTER TABLE employees ADD COLUMN dietary_requirement_details TEXT;
ALTER TABLE tasks ADD COLUMN auto_complete_condition_string TEXT;
ALTER TABLE task_comments ADD COLUMN moderation_status_id VARCHAR(20)