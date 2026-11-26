DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_manager;
DROP ROLE IF EXISTS app_viewer;
CREATE ROLE app_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_viewer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    manager_email VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    role_title VARCHAR(100)
);
CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_on_project VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_viewer;
INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employees (dept_id, first_name, last_name, email, salary, role_title) VALUES (1, 'John', 'Doe', 'jdoe@company.com', 85000, 'Lead Developer');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, role_title) VALUES (1, 'Jane', 'Smith', 'jsmith@company.com', 92000, 'Senior Engineer');
INSERT INTO projects (project_name, start_date, priority) VALUES ('Alpha Migration', '2023-01-01', 3);
INSERT INTO projects (project_name, start_date, priority) VALUES ('Beta Release', '2023-06-01', 2);
INSERT INTO tasks (proj_id, assigned_to, task_description, estimated_hours) VALUES (1, 1, 'Database Schema Design', 40);
INSERT INTO tasks (proj_id, assigned_to, task_description, estimated_hours) VALUES (1, 2, 'API Implementation', 80);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Design looks good, proceed.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'API structure is finalized.');
INSERT INTO project_assignments (proj_id, emp_id, role_on_project) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (proj_id, emp_id, role_on_project) VALUES (1, 2, 'Support');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE employees RENAME COLUMN salary TO annual_compensation;
ALTER TABLE tasks RENAME COLUMN deadline TO due_date;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER REFERENCES employees(emp_id);
ALTER TABLE tasks ADD COLUMN priority_rank INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN phone_number SET DATA TYPE VARCHAR(30);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(500);
ALTER TABLE tasks ALTER COLUMN task_description SET DATA TYPE TEXT;
ALTER TABLE task_comments ALTER COLUMN comment_text SET DATA TYPE VARCHAR(1000);
ALTER TABLE departments ALTER COLUMN location SET DATA TYPE TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN project_tags TEXT[];
ALTER TABLE projects ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE departments ADD COLUMN building_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE tasks ADD COLUMN blockers_list TEXT[];
ALTER TABLE projects ADD COLUMN currency_type VARCHAR(10) DEFAULT 'USD';
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE task_comments ADD COLUMN original_message_id INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE projects ADD COLUMN archival_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN certification_list TEXT[];
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN temporary_access_token VARCHAR(255);
ALTER TABLE tasks ADD COLUMN audit_trail TEXT[];
ALTER TABLE projects ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE employees ADD COLUMN social_security_number_hash VARCHAR(255);
ALTER TABLE departments ADD COLUMN operational_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN end_date_of_assignment DATE;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE employees ADD COLUMN last_login_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN public_contact_email VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN regional_headquarters VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN reporting_manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE tasks ADD COLUMN feature_flag_key VARCHAR(100);
ALTER TABLE projects ADD COLUMN roadmap_link TEXT;
ALTER TABLE employees ADD COLUMN team_leads_ids INTEGER[];
ALTER TABLE departments ADD COLUMN department_website_url TEXT;
ALTER TABLE task_comments ADD COLUMN attachments_count INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN max_employee_capacity INTEGER;
ALTER TABLE project_assignments ADD COLUMN workspace_location VARCHAR(255);
ALTER TABLE tasks ADD COLUMN regression_suite_link TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT[];
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN cost_code_prefix VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN validation_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_path TEXT;
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN timezone_offset INTERVAL;
ALTER TABLE project_assignments ADD COLUMN internal_notes TEXT;
ALTER TABLE tasks ADD COLUMN feedback_summary TEXT;
ALTER TABLE projects ADD COLUMN sustainability_index NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5,2);
ALTER TABLE departments ADD COLUMN supply_chain_id INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3,2);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN tech_stack_list TEXT[];
ALTER TABLE employees ADD COLUMN hardware_serial_number VARCHAR(100);
ALTER TABLE departments ADD COLUMN overhead_rate NUMERIC(5,4);
ALTER TABLE project_assignments ADD COLUMN access_level_code INTEGER;
ALTER TABLE tasks ADD COLUMN story_points INTEGER;
ALTER TABLE projects ADD COLUMN infrastructure_cost_estimate NUMERIC(15,2);
ALTER TABLE employees ADD COLUMN home_office_address TEXT;
ALTER TABLE departments ADD COLUMN access_card_prefix VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN badge_access_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_audit_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN project_role_description TEXT;
ALTER TABLE tasks ADD COLUMN parent_epic_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(30);
ALTER TABLE departments ADD COLUMN floor_plan_url TEXT;
ALTER TABLE task_comments ADD COLUMN reply_count INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN blocking_priority VARCHAR(20);
ALTER TABLE projects ADD COLUMN status_code_id INTEGER;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE departments ADD COLUMN service_level_agreement_url TEXT;
ALTER TABLE project_assignments ADD COLUMN manager_approval_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN time_spent_total_seconds INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN reporting_hierarchy_level INTEGER;
ALTER TABLE task_comments ADD COLUMN signature_text VARCHAR(255);
ALTER TABLE tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN is_automated_billing_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN payroll_bank_account_hash VARCHAR(255);
ALTER TABLE departments ADD COLUMN building_access_key VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN project_start_date DATE;
ALTER TABLE tasks ADD COLUMN last_modified_by_user_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN target_market_segment VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_access_vpn_account VARCHAR(100);
ALTER TABLE departments ADD COLUMN budget_review_frequency VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN edit_history_count INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN initial_estimate_snapshot INTEGER;
ALTER TABLE projects ADD COLUMN marketing_campaign_id INTEGER;
ALTER TABLE employees ADD COLUMN disciplinary_record_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN energy_efficiency_score NUMERIC(5,2);
ALTER TABLE project_assignments ADD COLUMN resource_allocation_percentage NUMERIC(5,2);
ALTER TABLE tasks ADD COLUMN original_request_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN strategic_objective_id INTEGER;
ALTER TABLE employees ADD COLUMN career_path_status VARCHAR(100);
ALTER TABLE departments ADD COLUMN compliance_officer_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE task_comments ADD COLUMN system_generated_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN resolution_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN client_portal_access_url TEXT;
ALTER TABLE employees ADD COLUMN background_check_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN audit_trail_path TEXT;
ALTER TABLE project_assignments ADD COLUMN shift_pattern_id INTEGER;
ALTER TABLE tasks ADD COLUMN workflow_state_id INTEGER;
ALTER TABLE projects ADD COLUMN data_classification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN training_completion_date DATE;
ALTER TABLE departments ADD COLUMN fire_safety_contact_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE task_comments ADD COLUMN flag_reason_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN priority_weighting_factor NUMERIC(5,4);
ALTER TABLE projects ADD COLUMN launch_phase_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN professional_license_number VARCHAR(100);
ALTER TABLE departments ADD COLUMN security_zone_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN billable_hours_rate NUMERIC(10,2);
ALTER TABLE tasks ADD COLUMN test_case_id_list INTEGER[];
ALTER TABLE projects ADD COLUMN stakeholder_meeting_frequency VARCHAR(50);
ALTER TABLE employees ADD COLUMN previous_employer_reference_id INTEGER;
ALTER TABLE departments ADD COLUMN janitorial_service_provider_id INTEGER;
ALTER TABLE task_comments ADD COLUMN metadata_json VARCHAR(2000);
ALTER TABLE tasks ADD COLUMN failure_rate_percentage NUMERIC(5,2);
ALTER TABLE projects ADD COLUMN project_phase_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN biometric_id_hash VARCHAR(255);
ALTER TABLE departments ADD COLUMN sustainability_goal_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN assignment_priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN error_log_path TEXT;
ALTER TABLE projects ADD COLUMN fiscal_quarter_id INTEGER;
ALTER TABLE employees ADD COLUMN work_from_home_percentage NUMERIC(5,2);
ALTER TABLE departments ADD COLUMN visitor_policy_version VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN thread_root_id INTEGER REFERENCES task_comments(comment_id);
ALTER TABLE tasks ADD COLUMN escalation_path_list TEXT[];
ALTER TABLE projects ADD COLUMN resource_utilization_rate NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN payroll_group_id INTEGER;
ALTER TABLE departments ADD COLUMN lobby_security_protocol_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN offboarding_required_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN automated_deployment_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN external_integration_config_id INTEGER;
ALTER TABLE employees ADD COLUMN corporate_credit_card_limit NUMERIC(15,2);
ALTER TABLE departments ADD COLUMN waste_disposal_guideline_id INTEGER;
ALTER TABLE task_comments ADD COLUMN content_checksum VARCHAR(64);
ALTER TABLE tasks ADD COLUMN linked_document_ids INTEGER[];
ALTER TABLE projects ADD COLUMN priority_index_numeric NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN health_plan_id INTEGER;
ALTER TABLE departments ADD COLUMN maintenance_schedule_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_phase_allocation_id INTEGER;
ALTER TABLE tasks ADD COLUMN task_type_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN billing_cycle_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_evacuation_route_id INTEGER;
ALTER TABLE departments ADD COLUMN inventory_tracking_system_id INTEGER;
ALTER TABLE task_comments ADD COLUMN read_by_ids INTEGER[];
ALTER TABLE tasks ADD COLUMN review_queue_position INTEGER;
ALTER TABLE projects ADD COLUMN total_budget_allocated NUMERIC(15,2);
ALTER TABLE employees ADD COLUMN pension_fund_account_id INTEGER;
ALTER TABLE departments ADD COLUMN parking_lot_zone_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN task_access_scope VARCHAR(100);
ALTER TABLE tasks ADD COLUMN validation_signature VARCHAR(255);
ALTER TABLE projects ADD COLUMN archival_status_code VARCHAR(20)