DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS company_roles;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_configurations;
DROP TABLE IF EXISTS application_settings;
DROP TABLE IF EXISTS resource_usage;
DROP TABLE IF EXISTS data_imports;
DROP TABLE IF EXISTS security_tokens;
DROP TABLE IF EXISTS authentication_history;
DROP TABLE IF EXISTS session_manager;
DROP TABLE IF EXISTS email_queues;
DROP TABLE IF EXISTS notifications;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS attachment_links;
DROP USER IF EXISTS service_account_manager;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE company_roles (
    role_id INT PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL,
    access_level INT DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    role_id INT REFERENCES company_roles(role_id),
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    is_manager BOOLEAN DEFAULT FALSE,
    salary_grade INT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_title VARCHAR(255) NOT NULL,
    start_date DATE,
    deadline DATE,
    status_code VARCHAR(20),
    priority_score INT,
    manager_id INT REFERENCES employees(emp_id)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    assigned_role VARCHAR(50),
    join_date DATE
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INT REFERENCES employees(emp_id),
    due_date DATE,
    completed_percentage INT,
    is_urgent BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    executed_by VARCHAR(100),
    execution_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    affected_table VARCHAR(50),
    query_fragment TEXT
);

CREATE TABLE user_profiles (
    profile_id INT PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    bio_text TEXT,
    display_settings TEXT,
    last_login TIMESTAMP
);

CREATE TABLE system_configurations (
    config_key VARCHAR(50) PRIMARY KEY,
    config_value TEXT,
    updated_at TIMESTAMP
);

CREATE TABLE application_settings (
    setting_id INT PRIMARY KEY,
    setting_name VARCHAR(100),
    value_enabled BOOLEAN,
    environment_type VARCHAR(20)
);

CREATE TABLE resource_usage (
    usage_id INT PRIMARY KEY,
    resource_name VARCHAR(100),
    cpu_load FLOAT,
    memory_load FLOAT,
    timestamp_recorded TIMESTAMP
);

CREATE TABLE data_imports (
    import_id INT PRIMARY KEY,
    source_file_name VARCHAR(255),
    record_count INT,
    import_status VARCHAR(20)
);

CREATE TABLE security_tokens (
    token_id INT PRIMARY KEY,
    user_identifier VARCHAR(100),
    token_hash VARCHAR(512),
    expires_at TIMESTAMP
);

CREATE TABLE authentication_history (
    auth_id INT PRIMARY KEY,
    username VARCHAR(100),
    login_ip VARCHAR(45),
    success_status BOOLEAN
);

CREATE TABLE session_manager (
    session_id VARCHAR(100) PRIMARY KEY,
    created_at TIMESTAMP,
    user_agent_info TEXT
);

CREATE TABLE email_queues (
    email_id INT PRIMARY KEY,
    recipient_email VARCHAR(255),
    subject_line TEXT,
    retry_count INT
);

CREATE TABLE notifications (
    notif_id INT PRIMARY KEY,
    receiver_id INT REFERENCES employees(emp_id),
    message_body TEXT,
    read_status BOOLEAN
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INT
);

CREATE TABLE attachment_links (
    attach_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    file_path TEXT,
    uploaded_at TIMESTAMP
);

CREATE USER service_account_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO service_account_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO service_account_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_account_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst_user;

ALTER TABLE employees ADD COLUMN last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN progress_bar_value INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE system_configurations ADD COLUMN description TEXT;
ALTER TABLE application_settings ADD COLUMN default_theme VARCHAR(20);
ALTER TABLE resource_usage ADD COLUMN disk_io_speed INT;
ALTER TABLE data_imports ADD COLUMN error_log_path TEXT;
ALTER TABLE security_tokens ADD COLUMN revoked_at TIMESTAMP;
ALTER TABLE authentication_history ADD COLUMN device_info TEXT;
ALTER TABLE session_manager ADD COLUMN last_activity TIMESTAMP;
ALTER TABLE email_queues ADD COLUMN priority_level INT;
ALTER TABLE notifications ADD COLUMN delivery_time TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN;
ALTER TABLE attachment_links ADD COLUMN file_extension VARCHAR(10);
ALTER TABLE company_roles ADD COLUMN permissions_mask INT;
ALTER TABLE project_members ADD COLUMN hours_allocated FLOAT;
ALTER TABLE company_roles ADD COLUMN description_text TEXT;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_web_url TEXT;
ALTER TABLE projects ADD COLUMN budget_estimated NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(15);
ALTER TABLE audit_logs ADD COLUMN request_id UUID;
ALTER TABLE user_profiles ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE system_configurations ADD COLUMN created_by VARCHAR(50);
ALTER TABLE application_settings ADD COLUMN maintenance_mode BOOLEAN;
ALTER TABLE resource_usage ADD COLUMN total_cores INT;
ALTER TABLE data_imports ADD COLUMN processing_duration INT;
ALTER TABLE security_tokens ADD COLUMN grant_type VARCHAR(20);
ALTER TABLE authentication_history ADD COLUMN browser_version VARCHAR(50);
ALTER TABLE session_manager ADD COLUMN host_name VARCHAR(100);
ALTER TABLE email_queues ADD COLUMN body_content TEXT;
ALTER TABLE notifications ADD COLUMN type_category VARCHAR(30);
ALTER TABLE task_comments ADD COLUMN reaction_code INT;
ALTER TABLE attachment_links ADD COLUMN file_size_bytes BIGINT;
ALTER TABLE company_roles ADD COLUMN parent_role_id INT;
ALTER TABLE project_members ADD COLUMN team_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE employees ADD COLUMN employment_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE audit_logs ADD COLUMN event_label VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE system_configurations ADD COLUMN is_locked BOOLEAN;
ALTER TABLE application_settings ADD COLUMN logging_level VARCHAR(10);
ALTER TABLE resource_usage ADD COLUMN network_bandwidth_limit INT;
ALTER TABLE data_imports ADD COLUMN schema_version VARCHAR(10);
ALTER TABLE security_tokens ADD COLUMN scope_claims TEXT;
ALTER TABLE authentication_history ADD COLUMN os_platform VARCHAR(50);
ALTER TABLE session_manager ADD COLUMN session_timeout_sec INT;
ALTER TABLE email_queues ADD COLUMN attachment_exists BOOLEAN;
ALTER TABLE notifications ADD COLUMN sender_id INT;
ALTER TABLE task_comments ADD COLUMN hidden_flag BOOLEAN;
ALTER TABLE attachment_links ADD COLUMN checksum_value VARCHAR(128);
ALTER TABLE company_roles ADD COLUMN seniority_rank INT;
ALTER TABLE project_members ADD COLUMN reporting_to INT;
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE employees ADD COLUMN home_office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN objective_description TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_rating INT;
ALTER TABLE audit_logs ADD COLUMN remote_host_ip VARCHAR(45);
ALTER TABLE user_profiles ADD COLUMN profile_picture_uri TEXT;
ALTER TABLE system_configurations ADD COLUMN environment_scope VARCHAR(20);
ALTER TABLE application_settings ADD COLUMN batch_size_limit INT;
ALTER TABLE resource_usage ADD COLUMN kernel_version VARCHAR(50);
ALTER TABLE data_imports ADD COLUMN is_validated BOOLEAN;
ALTER TABLE security_tokens ADD COLUMN client_id VARCHAR(50);
ALTER TABLE authentication_history ADD COLUMN retry_attempt_count INT;
ALTER TABLE session_manager ADD COLUMN is_permanent BOOLEAN;
ALTER TABLE email_queues ADD COLUMN smtp_server_id INT;
ALTER TABLE notifications ADD COLUMN expiry_date TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN edit_timestamp TIMESTAMP;
ALTER TABLE attachment_links ADD COLUMN visibility_flag VARCHAR(10);
ALTER TABLE company_roles ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE project_members ADD COLUMN work_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN fiscal_year INT;
ALTER TABLE employees ADD COLUMN work_phone_ext VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_tag_list TEXT;
ALTER TABLE audit_logs ADD COLUMN user_agent_string TEXT;
ALTER TABLE user_profiles ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE system_configurations ADD COLUMN validation_regex TEXT;
ALTER TABLE application_settings ADD COLUMN cache_enabled BOOLEAN;
ALTER TABLE resource_usage ADD COLUMN uptime_seconds BIGINT;
ALTER TABLE data_imports ADD COLUMN target_table_name VARCHAR(50);
ALTER TABLE security_tokens ADD COLUMN issuer_name VARCHAR(100);
ALTER TABLE authentication_history ADD COLUMN auth_method VARCHAR(20);
ALTER TABLE session_manager ADD COLUMN encryption_key_id INT;
ALTER TABLE email_queues ADD COLUMN cc_recipient_list TEXT;
ALTER TABLE notifications ADD COLUMN link_to_resource TEXT;
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INT;
ALTER TABLE attachment_links ADD COLUMN owner_id INT