DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS project_teams;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_settings;
DROP USER IF EXISTS service_user_alpha;
DROP USER IF EXISTS service_user_beta;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_teams (
    team_id SERIAL PRIMARY KEY,
    team_name VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    lead_manager VARCHAR(255),
    established_date DATE
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email_address VARCHAR(255) NOT NULL,
    team_id INTEGER REFERENCES project_teams(team_id),
    account_status VARCHAR(50),
    last_login TIMESTAMP,
    internal_rating INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_title VARCHAR(500),
    assigned_user_id INTEGER REFERENCES user_profiles(user_id),
    priority_level INTEGER,
    deadline_date DATE,
    task_description TEXT,
    estimated_hours INTEGER
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(100),
    performed_by VARCHAR(100),
    timestamp_recorded TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    affected_table VARCHAR(100),
    details_log TEXT
);

CREATE TABLE system_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE USER service_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO service_user_alpha;
GRANT INSERT, UPDATE ON project_tasks TO service_user_alpha;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO service_user_beta;

INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Human Resources', 'Building C', 100000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Legal', 'Building D', 150000.00);
INSERT INTO project_teams (team_name, department_id, lead_manager, established_date) VALUES ('DevOps', 1, 'Alice Smith', '2023-01-10');
INSERT INTO project_teams (team_name, department_id, lead_manager, established_date) VALUES ('Growth', 2, 'Bob Jones', '2023-02-15');
INSERT INTO user_profiles (username, email_address, team_id, account_status, last_login, internal_rating) VALUES ('jdoe', 'jdoe@corp.com', 1, 'active', CURRENT_TIMESTAMP, 5);
INSERT INTO user_profiles (username, email_address, team_id, account_status, last_login, internal_rating) VALUES ('asmith', 'asmith@corp.com', 1, 'active', CURRENT_TIMESTAMP, 4);
INSERT INTO project_tasks (project_title, assigned_user_id, priority_level, deadline_date, task_description, estimated_hours) VALUES ('Migration Script', 1, 1, '2024-12-31', 'Complete database migration', 40);
INSERT INTO project_tasks (project_title, assigned_user_id, priority_level, deadline_date, task_description, estimated_hours) VALUES ('Security Audit', 2, 2, '2024-11-20', 'Audit all system permissions', 20);
INSERT INTO audit_logs (action_type, performed_by, affected_table, details_log) VALUES ('INSERT', 'admin', 'user_profiles', 'Created initial test user records');
INSERT INTO system_settings (setting_key, setting_value) VALUES ('max_connections', '100');
INSERT INTO system_settings (setting_key, setting_value) VALUES ('maintenance_mode', 'false');

ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(50);
ALTER TABLE project_teams ADD COLUMN project_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_extension INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE system_settings ADD COLUMN description TEXT;
ALTER TABLE user_profiles ADD COLUMN date_of_birth DATE;
ALTER TABLE project_tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE project_teams ADD COLUMN budget_year INTEGER;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE system_settings ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN home_address TEXT;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_teams ADD COLUMN team_capacity INTEGER;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE system_settings ADD COLUMN retry_policy VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_teams ADD COLUMN project_vision TEXT;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN user_agent VARCHAR(500);
ALTER TABLE system_settings ADD COLUMN timeout_ms INTEGER;
ALTER TABLE user_profiles ADD COLUMN skill_set VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_teams ADD COLUMN vendor_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN compliance_level VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE system_settings ADD COLUMN cache_enabled BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE project_teams ADD COLUMN infrastructure_node VARCHAR(50);
ALTER TABLE departments ADD COLUMN billing_code VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN module_name VARCHAR(100);
ALTER TABLE system_settings ADD COLUMN thread_count INTEGER;
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN verification_hash VARCHAR(100);
ALTER TABLE project_teams ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(30);
ALTER TABLE audit_logs ADD COLUMN trace_id VARCHAR(100);
ALTER TABLE system_settings ADD COLUMN log_retention_days INTEGER;
ALTER TABLE user_profiles ADD COLUMN salary_grade INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_list TEXT;
ALTER TABLE project_teams ADD COLUMN cluster_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE system_settings ADD COLUMN encryption_standard VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN payroll_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN git_repository_url VARCHAR(500);
ALTER TABLE project_teams ADD COLUMN deployment_region VARCHAR(50);
ALTER TABLE departments ADD COLUMN sub_department_code VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN resource_url VARCHAR(500);
ALTER TABLE system_settings ADD COLUMN backup_interval_minutes INTEGER;