DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS report_viewer;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) DEFAULT 0.00,
    active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE NOT NULL,
    bio TEXT,
    theme_preference VARCHAR(50),
    last_login TIMESTAMP,
    CONSTRAINT fk_employee FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER,
    due_date DATE,
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_assigned_to FOREIGN KEY (assigned_to) REFERENCES employees(employee_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    author_id INTEGER NOT NULL,
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_task FOREIGN KEY (task_id) REFERENCES tasks(task_id),
    CONSTRAINT fk_author FOREIGN KEY (author_id) REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    employee_id INTEGER NOT NULL,
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_proj FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_emp FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;

GRANT SELECT ON employees TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON tasks TO report_viewer;

INSERT INTO employees (first_name, last_name, email, department_code) VALUES ('John', 'Doe', 'john.doe@example.com', 'HR');
INSERT INTO employees (first_name, last_name, email, department_code) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 'IT');
INSERT INTO projects (project_name, status, budget) VALUES ('Migration Alpha', 'In Progress', 50000.00);
INSERT INTO tasks (project_id, task_name, priority) VALUES (1, 'Initial Setup', 1);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(50);
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN primary_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN hardware_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_token VARCHAR(255);
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_score NUMERIC(5,2);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN quality_rating INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_status BOOLEAN;
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN;
ALTER TABLE tasks ADD COLUMN audit_trail_log TEXT;
ALTER TABLE tasks ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_factor INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN epic_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN environment_tag VARCHAR(50);
ALTER TABLE tasks ADD COLUMN is_archived BOOLEAN;
ALTER TABLE tasks ADD COLUMN attachment_count INTEGER;
ALTER TABLE tasks ADD COLUMN testing_phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN deployment_gate BOOLEAN;
ALTER TABLE tasks ADD COLUMN release_version VARCHAR(20);
ALTER TABLE tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE tasks ADD COLUMN approval_date DATE;
ALTER TABLE tasks ADD COLUMN approved_by VARCHAR(100);
ALTER TABLE tasks ADD COLUMN compliance_check BOOLEAN;
ALTER TABLE tasks ADD COLUMN security_review_date DATE;
ALTER TABLE tasks ADD COLUMN architecture_board_id INTEGER;
ALTER TABLE tasks ADD COLUMN business_unit_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN target_market VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sales_lead_id INTEGER;
ALTER TABLE tasks ADD COLUMN marketing_campaign_id INTEGER;
ALTER TABLE tasks ADD COLUMN legal_clearance_required BOOLEAN;
ALTER TABLE tasks ADD COLUMN external_partner_id INTEGER;
ALTER TABLE tasks ADD COLUMN data_classification_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN incident_priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN downtime_impact_hours INTEGER;
ALTER TABLE tasks ADD COLUMN contingency_plan_id INTEGER;
ALTER TABLE tasks ADD COLUMN resource_request_id INTEGER;
ALTER TABLE tasks ADD COLUMN budget_code_reference VARCHAR(50);
ALTER TABLE tasks ADD COLUMN cost_center_id INTEGER;
ALTER TABLE tasks ADD COLUMN payroll_integration_flag BOOLEAN;
ALTER TABLE tasks ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN contract_id_reference VARCHAR(50);
ALTER TABLE tasks ADD COLUMN renewal_due_date DATE;
ALTER TABLE tasks ADD COLUMN service_level_agreement_id INTEGER;
ALTER TABLE tasks ADD COLUMN escalation_contact_id INTEGER;
ALTER TABLE tasks ADD COLUMN troubleshooting_guide_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN log_retention_days INTEGER;
ALTER TABLE tasks ADD COLUMN server_cluster_id INTEGER;
ALTER TABLE tasks ADD COLUMN database_instance_id INTEGER;
ALTER TABLE tasks ADD COLUMN cache_invalidation_strategy VARCHAR(50);
ALTER TABLE tasks ADD COLUMN api_endpoint_path VARCHAR(255);
ALTER TABLE tasks ADD COLUMN http_method_type VARCHAR(10);
ALTER TABLE tasks ADD COLUMN authentication_method_used VARCHAR(50);
ALTER TABLE tasks ADD COLUMN encryption_standard_used VARCHAR(50);
ALTER TABLE tasks ADD COLUMN disaster_recovery_group_id INTEGER;
ALTER TABLE tasks ADD COLUMN backup_frequency_hours INTEGER;
ALTER TABLE tasks ADD COLUMN storage_bucket_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN cache_expiry_seconds INTEGER;
ALTER TABLE tasks ADD COLUMN retry_policy_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN rate_limit_value INTEGER;
ALTER TABLE tasks ADD COLUMN traffic_source_origin VARCHAR(100);
ALTER TABLE tasks ADD COLUMN proxy_configuration_id INTEGER;
ALTER TABLE tasks ADD COLUMN vpc_id_tag VARCHAR(50);
ALTER TABLE tasks ADD COLUMN load_balancer_id INTEGER;
ALTER TABLE tasks ADD COLUMN firewall_rule_id INTEGER;
ALTER TABLE tasks ADD COLUMN monitoring_alert_policy_id INTEGER;
ALTER TABLE tasks ADD COLUMN log_level_setting VARCHAR(20);
ALTER TABLE tasks ADD COLUMN trace_id_reference VARCHAR(100);
ALTER TABLE tasks ADD COLUMN feature_flag_key VARCHAR(50);
ALTER TABLE tasks ADD COLUMN user_segment_target VARCHAR(50);
ALTER TABLE tasks ADD COLUMN localization_language_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN currency_code_display VARCHAR(5);
ALTER TABLE tasks ADD COLUMN time_format_preference VARCHAR(20);
ALTER TABLE tasks ADD COLUMN date_format_preference VARCHAR(20);
ALTER TABLE tasks ADD COLUMN theme_color_hex VARCHAR(10);
ALTER TABLE tasks ADD COLUMN font_size_setting VARCHAR(10);
ALTER TABLE tasks ADD COLUMN access_control_list_id INTEGER;
ALTER TABLE tasks ADD COLUMN user_role_permission_id INTEGER;
ALTER TABLE tasks ADD COLUMN activity_stream_enabled BOOLEAN;
ALTER TABLE tasks ADD COLUMN notification_preference_flag BOOLEAN;
ALTER TABLE tasks ADD COLUMN export_permission_level INTEGER;
ALTER TABLE tasks ADD COLUMN dashboard_widget_config_id INTEGER;
ALTER TABLE tasks ADD COLUMN session_timeout_minutes INTEGER;
ALTER TABLE tasks ADD COLUMN multi_factor_auth_required BOOLEAN;
ALTER TABLE tasks ADD COLUMN session_ip_validation_enabled BOOLEAN;
ALTER TABLE tasks ADD COLUMN last_login_ip_address VARCHAR(45);
ALTER TABLE tasks ADD COLUMN browser_fingerprint_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN account_status_locked_flag BOOLEAN;
ALTER TABLE tasks ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE tasks ADD COLUMN password_expiry_date DATE;
ALTER TABLE tasks ADD COLUMN audit_event_id INTEGER;