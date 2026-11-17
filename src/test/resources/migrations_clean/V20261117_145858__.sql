DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_sessions;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP USER IF EXISTS service_account;

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    tax_id VARCHAR(50) UNIQUE,
    founded_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    registration_code VARCHAR(100)
);

CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    address_line_1 TEXT,
    address_line_2 TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    capacity INTEGER
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    location_id INTEGER REFERENCES office_locations(location_id),
    name VARCHAR(100) NOT NULL,
    department_code VARCHAR(20),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority SMALLINT,
    description TEXT,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    estimated_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    changed_by_user VARCHAR(100),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE user_sessions (
    session_id SERIAL PRIMARY KEY,
    username VARCHAR(100),
    login_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    user_agent TEXT
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE USER service_account WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON companies TO analyst_role;
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO manager_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO analyst_role;
GRANT manager_role TO service_account;

INSERT INTO companies (name, tax_id) VALUES ('Global Tech Solutions', 'TX123456789');
INSERT INTO office_locations (company_id, city, country) VALUES (1, 'New York', 'USA');
INSERT INTO departments (location_id, name, budget) VALUES (1, 'Engineering', 500000.00);
INSERT INTO employees (department_id, first_name, last_name, email) VALUES (1, 'John', 'Doe', 'john.doe@example.com');
INSERT INTO projects (name, status) VALUES ('Cloud Migration', 'IN_PROGRESS');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Database Design', 1);

ALTER TABLE companies ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN difficulty_level INTEGER;
ALTER TABLE user_sessions ADD COLUMN logout_time TIMESTAMP;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE office_locations ADD COLUMN floor_number INTEGER;
ALTER TABLE companies ADD COLUMN website_url TEXT;
ALTER TABLE departments ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE user_sessions ADD COLUMN device_type VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN affected_row_id INTEGER;
ALTER TABLE office_locations ADD COLUMN security_level VARCHAR(20);
ALTER TABLE companies ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN remote_friendly BOOLEAN;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE user_sessions ADD COLUMN session_token VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN parking_available BOOLEAN;
ALTER TABLE companies ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_mail_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN linkedin_url TEXT;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE user_sessions ADD COLUMN browser_version VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN internet_speed_mbps INTEGER;
ALTER TABLE companies ADD COLUMN industry_type VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN currency_code CHAR(3);
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE user_sessions ADD COLUMN is_active_session BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN client_ip_address VARCHAR(45);
ALTER TABLE office_locations ADD COLUMN is_primary_site BOOLEAN;
ALTER TABLE companies ADD COLUMN revenue_range VARCHAR(50);
ALTER TABLE departments ADD COLUMN headcount_limit INTEGER;
ALTER TABLE employees ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE user_sessions ADD COLUMN latitude NUMERIC(9, 6);
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE office_locations ADD COLUMN site_manager_name VARCHAR(100);
ALTER TABLE companies ADD COLUMN stock_symbol VARCHAR(10);
ALTER TABLE departments ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE employees ADD COLUMN slack_username VARCHAR(100);
ALTER TABLE projects ADD COLUMN external_link TEXT;
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN;
ALTER TABLE user_sessions ADD COLUMN longitude NUMERIC(9, 6);
ALTER TABLE audit_logs ADD COLUMN app_version VARCHAR(20);
ALTER TABLE office_locations ADD COLUMN building_code VARCHAR(10);
ALTER TABLE companies ADD COLUMN parent_company_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_location INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN department_owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN color_label VARCHAR(20);
ALTER TABLE user_sessions ADD COLUMN is_mobile_device BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN trace_id VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN climate_controlled BOOLEAN;
ALTER TABLE companies ADD COLUMN headquarters_city VARCHAR(100);
ALTER TABLE departments ADD COLUMN team_size_estimate INTEGER;
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN effort_unit VARCHAR(20);
ALTER TABLE user_sessions ADD COLUMN authentication_method VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN source_module VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN accessibility_compliant BOOLEAN;
ALTER TABLE companies ADD COLUMN founding_member_list TEXT;
ALTER TABLE departments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_graph TEXT;
ALTER TABLE user_sessions ADD COLUMN is_vpn_connected BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN severity_score INTEGER;
ALTER TABLE office_locations ADD COLUMN max_network_users INTEGER;
ALTER TABLE companies ADD COLUMN sector_id INTEGER;
ALTER TABLE departments ADD COLUMN work_from_home_policy VARCHAR(255);
ALTER TABLE employees ADD COLUMN personal_web_url TEXT;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE user_sessions ADD COLUMN screen_resolution VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN event_origin VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN emergency_exit_count INTEGER;
ALTER TABLE companies ADD COLUMN holding_group VARCHAR(255);
ALTER TABLE departments ADD COLUMN profit_center_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN salary_band VARCHAR(20);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN linked_document_url TEXT;
ALTER TABLE user_sessions ADD COLUMN session_duration_seconds INTEGER;
ALTER TABLE audit_logs ADD COLUMN machine_name VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN evacuation_floor_map_url TEXT;
ALTER TABLE companies ADD COLUMN public_listing_exchange VARCHAR(50);
ALTER TABLE departments ADD COLUMN accounting_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN is_recurrent BOOLEAN;
ALTER TABLE user_sessions ADD COLUMN proxy_server_used VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN database_node VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN room_count INTEGER;
ALTER TABLE companies ADD COLUMN ceo_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_office_dependency VARCHAR(100);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN expected_roi_percentage NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN resource_group_id INTEGER;
ALTER TABLE user_sessions ADD COLUMN user_timezone VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN query_execution_time_ms INTEGER;
ALTER TABLE office_locations ADD COLUMN bike_rack_capacity INTEGER;
ALTER TABLE companies ADD COLUMN ticker_symbol VARCHAR(10);
ALTER TABLE departments ADD COLUMN room_access_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_charter_url TEXT;
ALTER TABLE project_tasks ADD COLUMN estimation_methodology VARCHAR(50);
ALTER TABLE user_sessions ADD COLUMN is_bot_detected BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN app_user_identity VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN ventilation_rating VARCHAR(10);
ALTER TABLE companies ADD COLUMN global_headquarters_address TEXT;
ALTER TABLE departments ADD COLUMN access_key_card_required BOOLEAN;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_template_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_category_id INTEGER;
ALTER TABLE user_sessions ADD COLUMN is_shared_computer BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN log_event_category VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN window_count INTEGER;
ALTER TABLE companies ADD COLUMN is_subsidiary BOOLEAN;
ALTER TABLE departments ADD COLUMN department_manager_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN tax_residency_country VARCHAR(100);
ALTER TABLE projects ADD COLUMN target_completion_date DATE;
ALTER TABLE project_tasks ADD COLUMN checklist_data TEXT;
ALTER TABLE user_sessions ADD COLUMN browser_language VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN request_headers TEXT;
ALTER TABLE office_locations ADD COLUMN parking_zone_name VARCHAR(50);
ALTER TABLE companies ADD COLUMN compliance_certification_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN archive_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN owner_team_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_locked BOOLEAN;
ALTER TABLE user_sessions ADD COLUMN is_incognito_mode BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN response_code INTEGER;
ALTER TABLE office_locations ADD COLUMN building_owner_name VARCHAR(100);
ALTER TABLE companies ADD COLUMN website_last_crawled_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN department_alias VARCHAR(50);
ALTER TABLE employees ADD COLUMN salary_currency CHAR(3);
ALTER TABLE projects ADD COLUMN kpi_goal_value NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN sprint_id VARCHAR(50);
ALTER TABLE user_sessions ADD COLUMN hardware_acceleration_enabled BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN log_priority_level INTEGER;
ALTER TABLE office_locations ADD COLUMN solar_panels_installed BOOLEAN;
ALTER TABLE companies ADD COLUMN last_audit_date DATE;
ALTER TABLE departments ADD COLUMN room_capacity_override INTEGER;
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_task_ids_array TEXT;
ALTER TABLE user_sessions ADD COLUMN battery_level_percentage INTEGER;
ALTER TABLE audit_logs ADD COLUMN log_message_template TEXT;
ALTER TABLE office_locations ADD COLUMN server_room_temperature_celsius INTEGER;
ALTER TABLE companies ADD COLUMN parent_company_id INTEGER;
ALTER TABLE departments ADD COLUMN budget_currency CHAR(3);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_phase_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN time_spent_manual_entry BOOLEAN;
ALTER TABLE user_sessions ADD COLUMN connection_type VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN correlation_id VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN elevator_access_floor_list TEXT;
ALTER TABLE companies ADD COLUMN active_legal_disputes BOOLEAN;
ALTER TABLE departments ADD COLUMN floor_load_capacity_kg INTEGER;
ALTER TABLE employees ADD COLUMN driving_license_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN governance_board_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN validation_ruleset_id INTEGER;
ALTER TABLE user_sessions ADD COLUMN last_heartbeat_time TIMESTAMP;
ALTER TABLE audit_logs ADD COLUMN audit_event_status VARCHAR(20);
ALTER TABLE office_locations ADD COLUMN security_guard_on_duty BOOLEAN;
ALTER TABLE companies ADD COLUMN internal_wiki_page_url TEXT;
ALTER TABLE departments ADD COLUMN default_printer_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_rating_score NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN project_charter_approval_date DATE;
ALTER TABLE project_tasks ADD COLUMN dependency_type_id INTEGER;
ALTER TABLE user_sessions ADD COLUMN window_focus_status BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN data_diff_payload TEXT;
ALTER TABLE office_locations ADD COLUMN ceiling_height_meters NUMERIC(4, 2)