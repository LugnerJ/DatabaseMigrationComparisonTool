DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS service_app_user;

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'verified'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE project_categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    parent_category_id INTEGER,
    description VARCHAR(500)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role VARCHAR(50),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES users_profiles(user_id),
    task_title VARCHAR(255) NOT NULL,
    task_details TEXT,
    deadline TIMESTAMP,
    completion_percentage INTEGER,
    task_priority VARCHAR(20)
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_level VARCHAR(20),
    event_message TEXT,
    source_component VARCHAR(100),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app_user;

INSERT INTO users_profiles (username, email, first_name, last_name) VALUES ('admin_user', 'admin@corp.com', 'Admin', 'Root');
INSERT INTO project_categories (category_name, description) VALUES ('Software Development', 'Projects related to coding'), ('Infrastructure', 'Network and server projects'), ('Marketing', 'Promotion and outreach'), ('Research', 'Exploratory studies'), ('Finance', 'Budget and planning');
INSERT INTO projects (project_name, description, status, priority_level) VALUES ('Alpha', 'First internal product', 'In Progress', 1), ('Beta', 'Next generation platform', 'Planning', 2), ('Gamma', 'Optimization strategy', 'Review', 3);

ALTER TABLE projects ADD COLUMN version_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users_profiles ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_code UUID;
ALTER TABLE project_categories ADD COLUMN created_by_user INTEGER;
ALTER TABLE system_logs ADD COLUMN transaction_id BIGINT;
ALTER TABLE system_logs ADD COLUMN raw_data TEXT;
ALTER TABLE project_members ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN emergency_contact_info VARCHAR(255);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE users_profiles ADD COLUMN profile_picture_url VARCHAR(1000);
ALTER TABLE users_profiles ADD COLUMN bio TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_categories ADD COLUMN color_code VARCHAR(7);
ALTER TABLE system_logs ADD COLUMN request_ip_address VARCHAR(45);
ALTER TABLE system_logs ADD COLUMN user_agent TEXT;
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN department_code VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN timezone_offset VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN file_attachment_path VARCHAR(1000);
ALTER TABLE project_categories ADD COLUMN slug VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN access_level_bits INTEGER;
ALTER TABLE projects ADD COLUMN approval_required BOOLEAN;
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN;
ALTER TABLE project_categories ADD COLUMN icon_name VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN contract_expiry_date DATE;
ALTER TABLE projects ADD COLUMN migration_date TIMESTAMP;
ALTER TABLE users_profiles ADD COLUMN two_factor_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN audit_trail_ref VARCHAR(100);
ALTER TABLE project_categories ADD COLUMN display_order INTEGER;
ALTER TABLE system_logs ADD COLUMN performance_metric_ms INTEGER;
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE users_profiles ADD COLUMN registration_ip VARCHAR(45);
ALTER TABLE project_tasks ADD COLUMN color_label VARCHAR(7);
ALTER TABLE project_categories ADD COLUMN meta_data_json TEXT;
ALTER TABLE system_logs ADD COLUMN environment_flag VARCHAR(10);
ALTER TABLE project_members ADD COLUMN internal_rank INTEGER;
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(1000);
ALTER TABLE users_profiles ADD COLUMN security_question VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;
ALTER TABLE project_categories ADD COLUMN is_hidden BOOLEAN DEFAULT FALSE;
ALTER TABLE system_logs ADD COLUMN execution_time_seconds NUMERIC(10,3);
ALTER TABLE project_members ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN internal_project_code VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN reset_token VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_categories ADD COLUMN search_keywords TEXT;
ALTER TABLE system_logs ADD COLUMN process_id INTEGER;
ALTER TABLE project_members ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN archival_status BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN referral_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_categories ADD COLUMN image_path VARCHAR(1000);
ALTER TABLE system_logs ADD COLUMN stack_trace TEXT;