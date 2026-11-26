DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    preferences_data TEXT,
    profile_bio TEXT,
    phone_number VARCHAR(20),
    is_admin BOOLEAN DEFAULT FALSE,
    failed_login_attempts INTEGER DEFAULT 0
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    priority_level INTEGER,
    category VARCHAR(100),
    metadata_info TEXT
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    body TEXT,
    status VARCHAR(50),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_blocked BOOLEAN DEFAULT FALSE,
    tags TEXT,
    milestone_name VARCHAR(100)
);
CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_description VARCHAR(255)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    access_level VARCHAR(50)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_name VARCHAR(255),
    performed_by INTEGER REFERENCES users(user_id),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT,
    impact_level INTEGER,
    is_critical BOOLEAN DEFAULT FALSE,
    source_ip VARCHAR(45)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_assignments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO application_user;
INSERT INTO users (username, email, profile_bio) VALUES ('admin', 'admin@sys.local', 'System Administrator');
INSERT INTO projects (name, description, priority_level) VALUES ('Alpha Project', 'Initial development phase', 1);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Schema Initialization', 'DONE', 10);
INSERT INTO audit_logs (event_name, details, impact_level) VALUES ('MIGRATION', 'Completed initial schema load', 1);
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_assignments ADD COLUMN comment_field TEXT;
ALTER TABLE project_members ADD COLUMN is_primary BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE users ADD COLUMN temp_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN department_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE task_assignments ADD COLUMN notified_at TIMESTAMP;
ALTER TABLE project_members ADD COLUMN invited_by INTEGER;
ALTER TABLE audit_logs ADD COLUMN request_method VARCHAR(10);
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE tasks ADD COLUMN flag_color VARCHAR(20);
ALTER TABLE task_assignments ADD COLUMN hours_spent INTEGER;
ALTER TABLE project_members ADD COLUMN permissions_mask INTEGER;
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(50);
ALTER TABLE users ADD COLUMN referral_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE task_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_members ADD COLUMN status_code VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN latency_ms INTEGER;
ALTER TABLE users ADD COLUMN notification_pref TEXT;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE task_assignments ADD COLUMN approved_by INTEGER;
ALTER TABLE project_members ADD COLUMN team_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE tasks ADD COLUMN automated_test_result TEXT;
ALTER TABLE task_assignments ADD COLUMN reassignment_count INTEGER;
ALTER TABLE project_members ADD COLUMN contract_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN request_path TEXT;
ALTER TABLE users ADD COLUMN login_count INTEGER;
ALTER TABLE projects ADD COLUMN region_id INTEGER;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN priority_override BOOLEAN;
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN app_version VARCHAR(20);
ALTER TABLE users ADD COLUMN security_question TEXT;
ALTER TABLE projects ADD COLUMN objective_description TEXT;
ALTER TABLE tasks ADD COLUMN archival_date TIMESTAMP;
ALTER TABLE task_assignments ADD COLUMN work_shift VARCHAR(20);
ALTER TABLE project_members ADD COLUMN office_location VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN server_node VARCHAR(50);
ALTER TABLE users ADD COLUMN terms_accepted_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(20);
ALTER TABLE tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE task_assignments ADD COLUMN equipment_id INTEGER;
ALTER TABLE project_members ADD COLUMN department_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(10);
ALTER TABLE users ADD COLUMN theme_settings VARCHAR(50);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE tasks ADD COLUMN reminder_sent BOOLEAN;
ALTER TABLE task_assignments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE project_members ADD COLUMN salary_grade INTEGER;
ALTER TABLE audit_logs ADD COLUMN is_authenticated BOOLEAN;
ALTER TABLE users ADD COLUMN subscription_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE task_assignments ADD COLUMN review_status VARCHAR(20);
ALTER TABLE project_members ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN client_id VARCHAR(50);
ALTER TABLE users ADD COLUMN privacy_level INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE tasks ADD COLUMN feedback_required BOOLEAN;
ALTER TABLE task_assignments ADD COLUMN mentor_id INTEGER;
ALTER TABLE project_members ADD COLUMN access_expiry_date TIMESTAMP;
ALTER TABLE audit_logs ADD COLUMN response_size INTEGER;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN effort_estimate_units VARCHAR(10);
ALTER TABLE task_assignments ADD COLUMN skill_level INTEGER;
ALTER TABLE project_members ADD COLUMN last_active_date TIMESTAMP;
ALTER TABLE audit_logs ADD COLUMN log_category VARCHAR(50);
ALTER TABLE users ADD COLUMN oauth_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE task_assignments ADD COLUMN deadline_extension INTEGER;
ALTER TABLE project_members ADD COLUMN primary_role_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN geo_location VARCHAR(100);
ALTER TABLE users ADD COLUMN lock_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN archived_status BOOLEAN;
ALTER TABLE tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN payroll_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN mentor_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN debug_info TEXT;
ALTER TABLE users ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN external_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE task_assignments ADD COLUMN work_cycle_id INTEGER;
ALTER TABLE project_members ADD COLUMN task_load_capacity INTEGER;
ALTER TABLE audit_logs ADD COLUMN remote_port INTEGER;
ALTER TABLE users ADD COLUMN bio_verified BOOLEAN;
ALTER TABLE projects ADD COLUMN site_id INTEGER;
ALTER TABLE tasks ADD COLUMN owner_team_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE project_members ADD COLUMN secondary_department_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN trace_id VARCHAR(100)