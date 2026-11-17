DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS editor_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location_code INTEGER,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    budget_allocated INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id),
    description TEXT,
    is_internal BOOLEAN
);
CREATE TABLE project_members (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER,
    access_level VARCHAR(20)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority VARCHAR(20),
    comments TEXT
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE editor_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO editor_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO editor_user;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN category_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resource_group_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN technical_notes TEXT;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN building_access_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN retirement_eligibility_date DATE;
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE departments ADD COLUMN head_office_location VARCHAR(255);
ALTER TABLE departments ADD COLUMN reporting_entity_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN kpi_threshold INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_members ADD COLUMN team_lead_id INTEGER;
ALTER TABLE project_members ADD COLUMN training_completed_flag BOOLEAN;
ALTER TABLE project_members ADD COLUMN certification_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN qc_passed_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE project_tasks ADD COLUMN error_log_path TEXT;
ALTER TABLE project_tasks ADD COLUMN client_approval_date DATE;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE employees ADD COLUMN social_security_fragment VARCHAR(10);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN vpn_access_required BOOLEAN;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN functional_area VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_sponsor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN regulatory_compliance_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN data_privacy_level INTEGER;
ALTER TABLE project_members ADD COLUMN hourly_billing_rate INTEGER;
ALTER TABLE project_members ADD COLUMN over_time_eligible BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN task_type_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN escalation_contact_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_identifier VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN story_point_value INTEGER;
ALTER TABLE project_tasks ADD COLUMN testing_phase_duration INTEGER;
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN subsidiary_id INTEGER;
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN phase_identifier VARCHAR(20);
ALTER TABLE project_members ADD COLUMN direct_manager_emp_id INTEGER;
ALTER TABLE project_members ADD COLUMN workspace_location_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN rollback_procedure_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN rollback_script_link TEXT;
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN production_ready_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN legacy_support_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN data_retention_period_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN log_level_setting VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN cluster_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN instance_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN load_balancer_config TEXT;
ALTER TABLE project_tasks ADD COLUMN failover_strategy VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN backup_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN encryption_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN migration_group_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN traffic_weight INTEGER;
ALTER TABLE project_tasks ADD COLUMN canary_deployment_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN archive_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN review_comments_blob TEXT;
ALTER TABLE project_tasks ADD COLUMN client_signature_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN billable_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN time_zone_offset VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN language_locale VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN sync_status_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN last_sync_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN local_storage_path TEXT;
ALTER TABLE project_tasks ADD COLUMN remote_storage_endpoint TEXT;
ALTER TABLE project_tasks ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN alert_threshold_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN maintenance_window_start TIME;
ALTER TABLE project_tasks ADD COLUMN maintenance_window_end TIME;
ALTER TABLE project_tasks ADD COLUMN active_connection_limit INTEGER;
ALTER TABLE project_tasks ADD COLUMN max_retry_attempts INTEGER;
ALTER TABLE project_tasks ADD COLUMN circuit_breaker_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN request_timeout_ms INTEGER;
ALTER TABLE project_tasks ADD COLUMN cache_strategy VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN ttl_seconds INTEGER;
ALTER TABLE project_tasks ADD COLUMN version_tag VARCHAR(50)