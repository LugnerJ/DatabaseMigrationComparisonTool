DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_metadata;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_metadata (
    id SERIAL PRIMARY KEY,
    key_name VARCHAR(255) NOT NULL,
    key_value TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget_code VARCHAR(20),
    region_code INTEGER
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary_grade INTEGER,
    status_flag BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    project_lead_id INTEGER REFERENCES employees(emp_id),
    total_budget NUMERIC(15, 2)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    assignment_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst_user;

INSERT INTO departments (dept_name, budget_code, region_code) VALUES ('Engineering', 'ENG-001', 10);
INSERT INTO departments (dept_name, budget_code, region_code) VALUES ('Marketing', 'MKT-002', 20);
INSERT INTO employees (full_name, email, dept_id, hire_date, salary_grade) VALUES ('Alice Smith', 'alice@company.com', 1, '2020-01-15', 5);
INSERT INTO employees (full_name, email, dept_id, hire_date, salary_grade) VALUES ('Bob Jones', 'bob@company.com', 1, '2021-03-22', 4);
INSERT INTO projects (project_name, start_date, end_date, project_lead_id, total_budget) VALUES ('Data Migration', '2023-01-01', '2023-12-31', 1, 500000.00);
INSERT INTO project_tasks (project_id, task_description, priority_level, assigned_to, estimated_hours) VALUES (1, 'Schema design', 1, 2, 40);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE company_metadata ADD COLUMN version_major INTEGER;
ALTER TABLE company_metadata ADD COLUMN version_minor INTEGER;
ALTER TABLE company_metadata ADD COLUMN release_date DATE;
ALTER TABLE company_metadata ADD COLUMN maintainer_name VARCHAR(100);
ALTER TABLE company_metadata ADD COLUMN active_flag BOOLEAN;
ALTER TABLE company_metadata ADD COLUMN environment_type VARCHAR(50);
ALTER TABLE company_metadata ADD COLUMN node_identifier VARCHAR(100);
ALTER TABLE company_metadata ADD COLUMN audit_timestamp TIMESTAMP;
ALTER TABLE company_metadata ADD COLUMN configuration_blob TEXT;
ALTER TABLE company_metadata ADD COLUMN system_reference_id INTEGER;
ALTER TABLE company_metadata ADD COLUMN deployment_group VARCHAR(100);
ALTER TABLE company_metadata ADD COLUMN last_synced_at TIMESTAMP;
ALTER TABLE company_metadata ADD COLUMN retry_count INTEGER;
ALTER TABLE company_metadata ADD COLUMN priority_weight REAL;
ALTER TABLE company_metadata ADD COLUMN owner_id INTEGER;
ALTER TABLE company_metadata ADD COLUMN backup_enabled BOOLEAN;
ALTER TABLE company_metadata ADD COLUMN archive_path TEXT;
ALTER TABLE company_metadata ADD COLUMN log_level_setting VARCHAR(20);
ALTER TABLE company_metadata ADD COLUMN feature_flags TEXT;
ALTER TABLE company_metadata ADD COLUMN service_account_ref VARCHAR(100);
ALTER TABLE company_metadata ADD COLUMN license_key VARCHAR(255);
ALTER TABLE company_metadata ADD COLUMN data_retention_days INTEGER;
ALTER TABLE company_metadata ADD COLUMN cache_duration_seconds INTEGER;
ALTER TABLE company_metadata ADD COLUMN security_zone VARCHAR(50);
ALTER TABLE company_metadata ADD COLUMN failover_host VARCHAR(255);
ALTER TABLE company_metadata ADD COLUMN master_node_id INTEGER;
ALTER TABLE company_metadata ADD COLUMN slave_node_id INTEGER;
ALTER TABLE company_metadata ADD COLUMN cluster_id VARCHAR(100);
ALTER TABLE company_metadata ADD COLUMN load_balancer_config TEXT;
ALTER TABLE company_metadata ADD COLUMN metric_collection_enabled BOOLEAN;
ALTER TABLE company_metadata ADD COLUMN monitoring_endpoint VARCHAR(255);
ALTER TABLE company_metadata ADD COLUMN alert_threshold_value REAL;
ALTER TABLE company_metadata ADD COLUMN report_generation_enabled BOOLEAN;
ALTER TABLE company_metadata ADD COLUMN database_engine_version VARCHAR(20);
ALTER TABLE company_metadata ADD COLUMN region_zone_id VARCHAR(50);
ALTER TABLE company_metadata ADD COLUMN instance_type VARCHAR(50);
ALTER TABLE company_metadata ADD COLUMN storage_capacity_gb INTEGER;
ALTER TABLE company_metadata ADD COLUMN network_interface_id VARCHAR(100);
ALTER TABLE company_metadata ADD COLUMN vpc_id VARCHAR(100);
ALTER TABLE company_metadata ADD COLUMN subnet_mask VARCHAR(20);
ALTER TABLE company_metadata ADD COLUMN gateway_address VARCHAR(50);
ALTER TABLE company_metadata ADD COLUMN dns_server_primary VARCHAR(50);
ALTER TABLE company_metadata ADD COLUMN dns_server_secondary VARCHAR(50);
ALTER TABLE company_metadata ADD COLUMN proxy_url VARCHAR(255);
ALTER TABLE company_metadata ADD COLUMN encryption_algorithm VARCHAR(50);
ALTER TABLE company_metadata ADD COLUMN key_rotation_date DATE;
ALTER TABLE company_metadata ADD COLUMN ssl_certificate_id VARCHAR(100);
ALTER TABLE company_metadata ADD COLUMN firewall_rule_set_id VARCHAR(100);
ALTER TABLE company_metadata ADD COLUMN session_timeout_minutes INTEGER;
ALTER TABLE company_metadata ADD COLUMN mfa_required BOOLEAN;
ALTER TABLE company_metadata ADD COLUMN oauth_provider_url VARCHAR(255);
ALTER TABLE company_metadata ADD COLUMN client_id_public VARCHAR(100);
ALTER TABLE company_metadata ADD COLUMN api_rate_limit INTEGER;
ALTER TABLE company_metadata ADD COLUMN webhook_url VARCHAR(255);
ALTER TABLE company_metadata ADD COLUMN notification_group_id INTEGER;
ALTER TABLE company_metadata ADD COLUMN incident_priority_default INTEGER;
ALTER TABLE company_metadata ADD COLUMN dashboard_theme VARCHAR(50);
ALTER TABLE company_metadata ADD COLUMN user_interface_language VARCHAR(10);
ALTER TABLE company_metadata ADD COLUMN accessibility_mode BOOLEAN;
ALTER TABLE company_metadata ADD COLUMN time_zone_offset VARCHAR(10);
ALTER TABLE company_metadata ADD COLUMN daylight_savings_active BOOLEAN;
ALTER TABLE company_metadata ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE company_metadata ADD COLUMN holiday_calendar_id VARCHAR(50);
ALTER TABLE company_metadata ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE company_metadata ADD COLUMN base_unit_measurement VARCHAR(20);
ALTER TABLE company_metadata ADD COLUMN precision_decimal_places INTEGER;
ALTER TABLE company_metadata ADD COLUMN rounding_method VARCHAR(20);
ALTER TABLE company_metadata ADD COLUMN tax_calculation_enabled BOOLEAN;
ALTER TABLE company_metadata ADD COLUMN vat_registration_number VARCHAR(50);
ALTER TABLE company_metadata ADD COLUMN billing_cycle_days INTEGER;
ALTER TABLE company_metadata ADD COLUMN invoice_prefix VARCHAR(10);
ALTER TABLE company_metadata ADD COLUMN payment_gateway_id VARCHAR(50);
ALTER TABLE company_metadata ADD COLUMN auto_renew_subscription BOOLEAN;
ALTER TABLE company_metadata ADD COLUMN trial_period_days INTEGER;
ALTER TABLE company_metadata ADD COLUMN account_manager_email VARCHAR(255);
ALTER TABLE company_metadata ADD COLUMN support_level_code VARCHAR(20);
ALTER TABLE company_metadata ADD COLUMN sla_service_level_agreement_code VARCHAR(20);
ALTER TABLE company_metadata ADD COLUMN ticketing_system_integration_id VARCHAR(100);
ALTER TABLE company_metadata ADD COLUMN knowledge_base_url VARCHAR(255);
ALTER TABLE company_metadata ADD COLUMN community_forum_url VARCHAR(255);
ALTER TABLE company_metadata ADD COLUMN blog_url VARCHAR(255);
ALTER TABLE company_metadata ADD COLUMN newsletter_subscriber_list_id VARCHAR(100);
ALTER TABLE company_metadata ADD COLUMN social_media_handle_twitter VARCHAR(100);
ALTER TABLE company_metadata ADD COLUMN social_media_handle_linkedin VARCHAR(100);
ALTER TABLE company_metadata ADD COLUMN social_media_handle_github VARCHAR(100);
ALTER TABLE company_metadata ADD COLUMN white_paper_download_count INTEGER;
ALTER TABLE company_metadata ADD COLUMN case_study_featured BOOLEAN;
ALTER TABLE company_metadata ADD COLUMN press_release_last_published TIMESTAMP;
ALTER TABLE company_metadata ADD COLUMN annual_report_url VARCHAR(255);
ALTER TABLE company_metadata ADD COLUMN corporate_vision_statement TEXT;
ALTER TABLE company_metadata ADD COLUMN employee_handbook_version VARCHAR(20);
ALTER TABLE company_metadata ADD COLUMN code_of_conduct_last_updated TIMESTAMP;
ALTER TABLE company_metadata ADD COLUMN ethics_compliance_officer_id INTEGER;
ALTER TABLE company_metadata ADD COLUMN whistleblower_hotline_number VARCHAR(50)