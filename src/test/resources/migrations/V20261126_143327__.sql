DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS work_logs;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS data_manager;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned',
    description TEXT
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE work_logs (
    log_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    hours_worked NUMERIC(5, 2),
    log_date DATE NOT NULL,
    comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(50),
    affected_id INTEGER,
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO report_user;
GRANT SELECT ON projects TO report_user;
GRANT SELECT ON employees TO report_user;
GRANT SELECT ON work_logs TO report_user;
GRANT SELECT ON project_assignments TO report_user;
GRANT SELECT ON audit_logs TO report_user;

GRANT SELECT, INSERT, UPDATE ON departments TO data_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO data_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO data_manager;
GRANT SELECT, INSERT, UPDATE ON work_logs TO data_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO data_manager;
GRANT SELECT, INSERT, UPDATE ON audit_logs TO data_manager;

ALTER TABLE employees ADD COLUMN employee_date_hired DATE;
UPDATE employees SET employee_date_hired = '2023-01-01';

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE work_logs ADD COLUMN verified BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN social_security_hash TEXT;
ALTER TABLE work_logs ADD COLUMN task_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE work_logs ADD COLUMN approval_status VARCHAR(20) DEFAULT 'pending';
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE work_logs ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN objective VARCHAR(1000);
ALTER TABLE work_logs ADD COLUMN remote_work BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(20) DEFAULT 'en';
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20) DEFAULT 'low';
ALTER TABLE audit_logs ADD COLUMN user_responsible VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE work_logs ADD COLUMN quality_score INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE work_logs ADD COLUMN invoice_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN foundation_date DATE;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN error_code INTEGER;
ALTER TABLE projects ADD COLUMN feedback_score NUMERIC(3, 2);
ALTER TABLE work_logs ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN web_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN client_ip VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE work_logs ADD COLUMN currency VARCHAR(5);
ALTER TABLE departments ADD COLUMN sector VARCHAR(50);
ALTER TABLE employees ADD COLUMN git_username VARCHAR(100);
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(50);
ALTER TABLE work_logs ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN note VARCHAR(500);
ALTER TABLE work_logs ADD COLUMN internal_project_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN regional_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE audit_logs ADD COLUMN environment VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE work_logs ADD COLUMN work_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_website VARCHAR(255);
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE projects ADD COLUMN delivery_date DATE;
ALTER TABLE audit_logs ADD COLUMN application_version VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN capacity_percentage INTEGER;
ALTER TABLE work_logs ADD COLUMN device_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN direct_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN status_code INTEGER;
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE work_logs ADD COLUMN task_summary VARCHAR(255);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_sponsor VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN duration_ms INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_allocation_percentage NUMERIC(5, 2);
ALTER TABLE work_logs ADD COLUMN sync_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_international BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE projects ADD COLUMN project_goal VARCHAR(500);
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE project_assignments ADD COLUMN approval_date DATE;
ALTER TABLE work_logs ADD COLUMN overtime_hours NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN department_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE audit_logs ADD COLUMN log_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN assignment_status VARCHAR(50);
ALTER TABLE work_logs ADD COLUMN location_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN security_clearance_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN request_url TEXT;
ALTER TABLE project_assignments ADD COLUMN assignment_priority INTEGER;
ALTER TABLE work_logs ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN budget_year INTEGER;
ALTER TABLE employees ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN server_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN hours_spent INTEGER;
ALTER TABLE work_logs ADD COLUMN task_priority VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employees ADD COLUMN account_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN cluster_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE work_logs ADD COLUMN sub_task_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN hire_reason VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN metadata_info TEXT;
ALTER TABLE project_assignments ADD COLUMN assignment_reference VARCHAR(100);
ALTER TABLE work_logs ADD COLUMN time_entry_mode VARCHAR(20);
ALTER TABLE departments ADD COLUMN reporting_line VARCHAR(100);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_audience VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN performance_metric NUMERIC(10, 4);
ALTER TABLE project_assignments ADD COLUMN assignment_description TEXT;
ALTER TABLE work_logs ADD COLUMN data_source VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE projects ADD COLUMN expected_roi NUMERIC(10, 2);
ALTER TABLE audit_logs ADD COLUMN module_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN manager_approval_id INTEGER;
ALTER TABLE work_logs ADD COLUMN verified_by_id INTEGER;
ALTER TABLE departments ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_visibility VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN request_method VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE work_logs ADD COLUMN comments_count INTEGER;
ALTER TABLE departments ADD COLUMN is_taxable BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN sustainability_index INTEGER;
ALTER TABLE audit_logs ADD COLUMN response_status_code INTEGER;
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;
ALTER TABLE work_logs ADD COLUMN log_visibility VARCHAR(20);
ALTER TABLE departments ADD COLUMN operating_region VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_tags TEXT;
ALTER TABLE audit_logs ADD COLUMN is_processed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_reviewed BOOLEAN DEFAULT FALSE;
ALTER TABLE work_logs ADD COLUMN tag_list TEXT;
ALTER TABLE departments ADD COLUMN department_alias VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_rating INTEGER;
ALTER TABLE projects ADD COLUMN project_logo_path VARCHAR(500);
ALTER TABLE audit_logs ADD COLUMN processor_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN assignment_group VARCHAR(50);
ALTER TABLE work_logs ADD COLUMN is_hidden BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN budget_owner_id INTEGER;
ALTER TABLE employees ADD COLUMN payroll_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_date DATE;
ALTER TABLE audit_logs ADD COLUMN trace_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN review_comments TEXT;
ALTER TABLE work_logs ADD COLUMN work_category_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN tenure_years INTEGER;
ALTER TABLE projects ADD COLUMN is_multi_tenant BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN batch_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN extension_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE work_logs ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_count INTEGER;
ALTER TABLE employees ADD COLUMN current_project_id INTEGER;
ALTER TABLE projects ADD COLUMN creation_reason VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN request_payload TEXT;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE work_logs ADD COLUMN internal_log_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_color_hex VARCHAR(10);
ALTER TABLE employees ADD COLUMN work_location_id INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN response_time_ms INTEGER;
ALTER TABLE project_assignments ADD COLUMN skill_rating INTEGER;
ALTER TABLE work_logs ADD COLUMN is_validated BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_status_history TEXT;
ALTER TABLE audit_logs ADD COLUMN error_message TEXT;
ALTER TABLE project_assignments ADD COLUMN assignment_sequence INTEGER;
ALTER TABLE work_logs ADD COLUMN hours_category VARCHAR(20);
ALTER TABLE departments ADD COLUMN has_external_partners BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN operation_user_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN assignment_location VARCHAR(50);
ALTER TABLE work_logs ADD COLUMN verification_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_focus VARCHAR(100);
ALTER TABLE employees ADD COLUMN is_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE audit_logs ADD COLUMN is_successful BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN budget_code VARCHAR(20);
ALTER TABLE work_logs ADD COLUMN sync_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN department_summary TEXT;
ALTER TABLE employees ADD COLUMN access_rights VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_notes TEXT;
ALTER TABLE audit_logs ADD COLUMN original_table VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE work_logs ADD COLUMN data_quality_flag VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_active_dept BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN governance_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN audit_group VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN project_manager_id INTEGER;
ALTER TABLE work_logs ADD COLUMN approved_by_user_id INTEGER;
ALTER TABLE departments ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN last_updated_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN client_browser VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN assignment_priority_code VARCHAR(10);
ALTER TABLE work_logs ADD COLUMN logs_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN employee_category VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_alias VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN audit_timestamp TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN is_billable_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE work_logs ADD COLUMN sync_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_vision TEXT;
ALTER TABLE employees ADD COLUMN language_skill_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_owner_email VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN error_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_allocation_id VARCHAR(20);
ALTER TABLE work_logs ADD COLUMN is_synced BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN office_address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_relation VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_priority_project BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN audit_action VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN assignment_status_code VARCHAR(10);
ALTER TABLE work_logs ADD COLUMN is_verified_log BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN department_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN certification_date DATE;
ALTER TABLE projects ADD COLUMN is_public_project BOOLEAN DEFAULT TRUE;
ALTER TABLE audit_logs ADD COLUMN log_entry_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE work_logs ADD COLUMN work_log_description TEXT;
ALTER TABLE departments ADD COLUMN dept_description TEXT;
ALTER TABLE employees ADD COLUMN employee_notes TEXT;
ALTER TABLE projects ADD COLUMN project_internal_code VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN audit_info TEXT;
ALTER TABLE project_assignments ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE work_logs ADD COLUMN work_log_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_id_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN is_remote_allowed BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN project_description_long TEXT;
ALTER TABLE audit_logs ADD COLUMN audit_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN cost_allocation_type VARCHAR(20);
ALTER TABLE work_logs ADD COLUMN logs_date_created TIMESTAMP;
ALTER TABLE departments ADD COLUMN department_hq_id INTEGER;
ALTER TABLE employees ADD COLUMN employment_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_name VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN audit_user_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_approved_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE work_logs ADD COLUMN work_log_source VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN department_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE audit_logs ADD COLUMN audit_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN assignment_note_text TEXT;
ALTER TABLE work_logs ADD COLUMN log_entry_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_type_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN job_role VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_short_name VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN audit_date_processed TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN assignment_update_timestamp TIMESTAMP;
ALTER TABLE work_logs ADD COLUMN work_log_id_ref VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN employee_hire_date_raw DATE;
ALTER TABLE projects ADD COLUMN project_budget_total NUMERIC(15, 2);
ALTER TABLE audit_logs ADD COLUMN audit_message_short VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN assignment_meta_data TEXT;
ALTER TABLE work_logs ADD COLUMN work_log_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN department_operating_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN employment_type_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_priority_code VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN audit_source_ref VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN assignment_description_short VARCHAR(255);
ALTER TABLE work_logs ADD COLUMN work_log_processed_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_region_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN employee_status_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN project_goal_code VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN audit_log_data TEXT;
ALTER TABLE project_assignments ADD COLUMN assignment_user_ref VARCHAR(50);
ALTER TABLE work_logs ADD COLUMN work_log_category_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_parent_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN employee_access_role VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_type_name VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN audit_event_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN assignment_audit_info TEXT;
ALTER TABLE work_logs ADD COLUMN work_log_date_sync TIMESTAMP;
ALTER TABLE departments ADD COLUMN department_active_date DATE;
ALTER TABLE employees ADD COLUMN employee_role_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_status_date DATE;
ALTER TABLE audit_logs ADD COLUMN audit_log_date_raw TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN assignment_date_start DATE;
ALTER TABLE work_logs ADD COLUMN work_log_audit_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN department_group_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN employee_contract_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_parent_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN audit_entry_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN assignment_status_raw VARCHAR(20);
ALTER TABLE work_logs ADD COLUMN work_log_data_meta TEXT;
ALTER TABLE departments ADD COLUMN department_internal_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN employee_dept_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_owner_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN audit_description_long TEXT;
ALTER TABLE project_assignments ADD COLUMN assignment_id_ref VARCHAR(50);
ALTER TABLE work_logs ADD COLUMN work_log_processed_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN department_type_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN employee_role_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_code_id VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN audit_meta_info TEXT;
ALTER TABLE project_assignments ADD COLUMN assignment_audit_trail_id VARCHAR(50);
ALTER TABLE work_logs ADD COLUMN work_log_source_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN employee_alias_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_category_code VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN audit_entry_data_raw TEXT;
ALTER TABLE project_assignments ADD COLUMN assignment_date_end DATE;
ALTER TABLE work_logs ADD COLUMN work_log_meta_info TEXT;
ALTER TABLE departments ADD COLUMN department_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN employee_status_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_meta_data TEXT;
ALTER TABLE audit_logs ADD COLUMN audit_event_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN assignment_meta_info TEXT;
ALTER TABLE work_logs ADD COLUMN work_log_audit_info TEXT;
ALTER TABLE departments ADD COLUMN department_name_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN employee_internal_ref VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_audit_trail_id VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN audit_log_processed_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN assignment_source_ref VARCHAR(100);
ALTER TABLE work_logs ADD COLUMN work_log_audit_trail_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_creation_date DATE;
ALTER TABLE employees ADD COLUMN employee_audit_trail_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_date_started DATE;
ALTER TABLE audit_logs ADD COLUMN audit_audit_info TEXT;
ALTER TABLE project_assignments ADD COLUMN assignment_id_code VARCHAR(20);
ALTER TABLE work_logs ADD COLUMN work_log_data_raw TEXT;
ALTER TABLE departments ADD COLUMN department_code_ref VARCHAR(20);
ALTER TABLE employees ADD COLUMN employee_meta_data TEXT;
ALTER TABLE projects ADD COLUMN project_id_ref VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN audit_id_ref VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN assignment_active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE work_logs ADD COLUMN work_log_id_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_id_raw VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_date_completed DATE;
ALTER TABLE audit_logs ADD COLUMN audit_date_raw TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN assignment_meta_data_info TEXT;
ALTER TABLE work_logs ADD COLUMN work_log_audit_trail_raw TEXT;
ALTER TABLE departments ADD COLUMN department_meta_info TEXT;
ALTER TABLE employees ADD COLUMN employee_active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN project_active_status VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN audit_status_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN assignment_audit_trail_raw TEXT;
ALTER TABLE work_logs ADD COLUMN work_log_meta_info_raw TEXT;