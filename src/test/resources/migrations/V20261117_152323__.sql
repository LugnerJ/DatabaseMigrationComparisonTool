DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INT,
    region_code VARCHAR(10),
    is_active BOOLEAN DEFAULT TRUE,
    cost_center_id INT,
    description TEXT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INT REFERENCES departments(id),
    hire_date DATE,
    salary_grade INT,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address VARCHAR(500),
    date_of_birth DATE,
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20),
    is_manager BOOLEAN DEFAULT FALSE,
    years_of_experience INT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT,
    budget_allocated NUMERIC(15, 2),
    department_id INT REFERENCES departments(id),
    lead_employee_id INT REFERENCES employees(id),
    objective TEXT,
    milestones_total INT,
    is_internal BOOLEAN,
    client_name VARCHAR(255),
    contract_reference VARCHAR(100)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_name VARCHAR(255),
    assigned_to_id INT REFERENCES employees(id),
    due_date DATE,
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    status VARCHAR(50),
    complexity_level INT,
    notes TEXT,
    created_at TIMESTAMP,
    last_modified TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    author_id INT REFERENCES employees(id),
    content TEXT,
    comment_date TIMESTAMP,
    is_private BOOLEAN,
    edit_count INT
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_description VARCHAR(255),
    assignment_start_date DATE,
    assignment_end_date DATE,
    utilization_percentage NUMERIC(5, 2),
    is_lead BOOLEAN
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment_score INT;
ALTER TABLE tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN bonus_eligible BOOLEAN;
ALTER TABLE departments ADD COLUMN primary_contact_id INT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN audit_trail_ref VARCHAR(255);
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE task_comments ADD COLUMN reaction_emoji VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN skill_tags TEXT;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_medication_required BOOLEAN;
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE task_comments ADD COLUMN thread_depth INT;
ALTER TABLE project_assignments ADD COLUMN travel_required BOOLEAN;
ALTER TABLE departments ADD COLUMN building_id INT;
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE projects ADD COLUMN sustainability_rating INT;
ALTER TABLE tasks ADD COLUMN retry_count INT;
ALTER TABLE task_comments ADD COLUMN flag_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN hourly_bill_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE employees ADD COLUMN license_plate VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_logo_url TEXT;
ALTER TABLE tasks ADD COLUMN external_link TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_exists BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN security_clearance_level INT;
ALTER TABLE departments ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN environmental_impact_score INT;
ALTER TABLE tasks ADD COLUMN sprint_name VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN visibility_group VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN reporting_line_id INT;
ALTER TABLE departments ADD COLUMN waste_disposal_protocol TEXT;
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(100);
ALTER TABLE projects ADD COLUMN cloud_infrastructure_provider VARCHAR(50);
ALTER TABLE tasks ADD COLUMN cpu_priority_class VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN encryption_method VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN overtime_approved BOOLEAN;
ALTER TABLE departments ADD COLUMN supply_vendor_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_workspace_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN dependency_graph_nodes TEXT;
ALTER TABLE tasks ADD COLUMN validation_checksum VARCHAR(64);
ALTER TABLE task_comments ADD COLUMN system_log_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN training_hours_completed INT;
ALTER TABLE departments ADD COLUMN security_protocol_version VARCHAR(20);
ALTER TABLE employees ADD COLUMN disability_accommodations_needed BOOLEAN;
ALTER TABLE projects ADD COLUMN maintenance_window_start TIMESTAMP;
ALTER TABLE tasks ADD COLUMN storage_bucket_path TEXT;
ALTER TABLE task_comments ADD COLUMN session_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN equipment_issued_id INT;
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE employees ADD COLUMN work_from_home_allowance_usd NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependency_order_id INT;
ALTER TABLE task_comments ADD COLUMN signature_hash VARCHAR(128);
ALTER TABLE project_assignments ADD COLUMN workspace_access_key VARCHAR(100);
ALTER TABLE departments ADD COLUMN fire_safety_training_completed BOOLEAN;
ALTER TABLE employees ADD COLUMN remote_connection_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN staging_server_url TEXT;
ALTER TABLE tasks ADD COLUMN task_template_id INT;
ALTER TABLE task_comments ADD COLUMN author_timezone VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN office_key_card_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN electrical_load_kw NUMERIC(8, 2);
ALTER TABLE employees ADD COLUMN emergency_contact_relationship VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE task_comments ADD COLUMN word_count INT;
ALTER TABLE project_assignments ADD COLUMN vehicle_assigned_id INT;
ALTER TABLE departments ADD COLUMN janitorial_service_provider VARCHAR(100);
ALTER TABLE employees ADD COLUMN pension_fund_account_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN intellectual_property_rights VARCHAR(255);
ALTER TABLE tasks ADD COLUMN workflow_stage_id INT;
ALTER TABLE task_comments ADD COLUMN emoji_count INT;
ALTER TABLE project_assignments ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN parking_lot_zone VARCHAR(10);
ALTER TABLE employees ADD COLUMN social_security_ref VARCHAR(50);
ALTER TABLE projects ADD COLUMN legal_hold_status BOOLEAN;
ALTER TABLE tasks ADD COLUMN min_team_size INT;
ALTER TABLE task_comments ADD COLUMN browser_info VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN security_check_date DATE;
ALTER TABLE departments ADD COLUMN ventilation_filter_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_residency_country VARCHAR(50);
ALTER TABLE projects ADD COLUMN archival_status BOOLEAN;
ALTER TABLE tasks ADD COLUMN error_threshold NUMERIC(4, 2);
ALTER TABLE task_comments ADD COLUMN mobile_app_version VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN health_screening_completed BOOLEAN;
ALTER TABLE departments ADD COLUMN primary_language_tag VARCHAR(5);
ALTER TABLE employees ADD COLUMN health_insurance_plan_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN legacy_system_migration_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN memory_limit_mb INT;
ALTER TABLE task_comments ADD COLUMN interaction_score INT;
ALTER TABLE project_assignments ADD COLUMN performance_rating_scale VARCHAR(20);
ALTER TABLE departments ADD COLUMN emergency_exit_plan_url TEXT;
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE projects ADD COLUMN funding_source_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN execution_timeout_seconds INT;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN training_certification_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN access_control_policy VARCHAR(50);
ALTER TABLE employees ADD COLUMN career_path_tier VARCHAR(20);
ALTER TABLE projects ADD COLUMN disaster_recovery_site VARCHAR(100);
ALTER TABLE tasks ADD COLUMN isolation_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN thread_root_id INT;
ALTER TABLE project_assignments ADD COLUMN access_rights_mask INT;
ALTER TABLE departments ADD COLUMN capacity_limit_persons INT;
ALTER TABLE employees ADD COLUMN fitness_membership_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN marketing_campaign_tag VARCHAR(100);
ALTER TABLE tasks ADD COLUMN thread_priority INT;
ALTER TABLE task_comments ADD COLUMN original_content_hash VARCHAR(128);
ALTER TABLE project_assignments ADD COLUMN project_site_visit_count INT;
ALTER TABLE departments ADD COLUMN noise_cancellation_rating INT;
ALTER TABLE employees ADD COLUMN home_office_equipment_list TEXT;
ALTER TABLE projects ADD COLUMN uptime_sla_percentage NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN retry_policy_type VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN render_mode VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN workspace_id INT;
ALTER TABLE departments ADD COLUMN floor_plan_url TEXT;
ALTER TABLE employees ADD COLUMN travel_preference_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN geo_fencing_coordinates VARCHAR(500);
ALTER TABLE tasks ADD COLUMN gpu_required BOOLEAN;
ALTER TABLE task_comments ADD COLUMN response_latency_ms INT;
ALTER TABLE project_assignments ADD COLUMN internal_access_token VARCHAR(255)