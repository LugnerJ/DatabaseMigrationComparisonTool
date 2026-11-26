DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_roles;
DROP TABLE IF EXISTS system_audit_logs;
DROP TABLE IF EXISTS application_configurations;
DROP TABLE IF EXISTS server_metrics;
DROP TABLE IF EXISTS resource_usage;
DROP USER IF EXISTS service_account_admin;
DROP USER IF EXISTS service_account_reader;
CREATE USER service_account_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_account_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE company_roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL,
    priority_level INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_code VARCHAR(20) UNIQUE NOT NULL,
    dept_name VARCHAR(255),
    budget NUMERIC(15, 2),
    location_region VARCHAR(100)
);
CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    role_id INTEGER REFERENCES company_roles(role_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    base_salary NUMERIC(12, 2)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employee_details(emp_id)
);
CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    completion_status VARCHAR(50)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_details(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    assigned_date DATE,
    role_description TEXT
);
CREATE TABLE system_audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_data TEXT,
    actor_user VARCHAR(100),
    occured_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE application_configurations (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value VARCHAR(500),
    is_active BOOLEAN DEFAULT TRUE,
    environment_tag VARCHAR(50)
);
CREATE TABLE server_metrics (
    metric_id BIGINT PRIMARY KEY,
    server_node VARCHAR(50),
    cpu_usage_pct NUMERIC(5, 2),
    mem_usage_pct NUMERIC(5, 2),
    timestamp_recorded TIMESTAMP WITH TIME ZONE
);
CREATE TABLE resource_usage (
    usage_id BIGINT PRIMARY KEY,
    resource_name VARCHAR(100),
    units_consumed INTEGER,
    billing_cycle_month INTEGER,
    is_billed BOOLEAN DEFAULT FALSE
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_account_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO service_account_reader;
ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN office_building_id INTEGER;
ALTER TABLE employee_details ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_details ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN pension_fund_code VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN current_tax_residency VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employee_details ADD COLUMN certification_date DATE;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN security_clearance_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN client_representative VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_reference_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN primary_technology_stack TEXT;
ALTER TABLE projects ADD COLUMN projected_roi NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN compliance_standard_id INTEGER;
ALTER TABLE projects ADD COLUMN maintenance_window_start TIME;
ALTER TABLE projects ADD COLUMN maintenance_window_end TIME;
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE departments ADD COLUMN conference_room_count INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN is_subsidiary BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN regional_headquarters_address TEXT;
ALTER TABLE departments ADD COLUMN annual_energy_consumption_kwh NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN department_mission_statement TEXT;
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE project_milestones ADD COLUMN weightage_percentage NUMERIC(5, 2);
ALTER TABLE project_milestones ADD COLUMN risk_score INTEGER;
ALTER TABLE project_milestones ADD COLUMN mitigation_strategy TEXT;
ALTER TABLE project_milestones ADD COLUMN quality_assurance_lead_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN vendor_dependency_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN documentation_link TEXT;
ALTER TABLE project_milestones ADD COLUMN prerequisite_milestone_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_milestones ADD COLUMN actual_completion_date DATE;
ALTER TABLE project_milestones ADD COLUMN feedback_notes TEXT;
ALTER TABLE system_audit_logs ADD COLUMN session_id UUID;
ALTER TABLE system_audit_logs ADD COLUMN ip_address_origin VARCHAR(45);
ALTER TABLE system_audit_logs ADD COLUMN user_agent_string TEXT;
ALTER TABLE system_audit_logs ADD COLUMN transaction_id BIGINT;
ALTER TABLE system_audit_logs ADD COLUMN previous_state_snapshot TEXT;
ALTER TABLE system_audit_logs ADD COLUMN new_state_snapshot TEXT;
ALTER TABLE system_audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE system_audit_logs ADD COLUMN is_processed BOOLEAN DEFAULT FALSE;
ALTER TABLE system_audit_logs ADD COLUMN data_integrity_hash VARCHAR(128);
ALTER TABLE system_audit_logs ADD COLUMN execution_time_ms INTEGER;