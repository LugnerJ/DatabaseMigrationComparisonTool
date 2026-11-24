DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users_profiles(id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    deadline DATE,
    status VARCHAR(50) DEFAULT 'draft'
);

CREATE TABLE project_categories (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    category_name VARCHAR(100) NOT NULL,
    priority_level INTEGER DEFAULT 0
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_profiles(id),
    role_type VARCHAR(100) DEFAULT 'contributor'
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users_profiles(id),
    task_name VARCHAR(255) NOT NULL,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_level VARCHAR(20),
    message TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    source_table VARCHAR(100)
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON users_profiles TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON project_categories TO app_user_read;
GRANT SELECT ON project_members TO app_user_read;
GRANT SELECT ON project_tasks TO app_user_read;
GRANT SELECT ON system_logs TO app_user_read;

GRANT SELECT, INSERT, UPDATE ON users_profiles TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_categories TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user_write;
GRANT SELECT, INSERT ON system_logs TO app_user_write;

INSERT INTO users_profiles (username, email) VALUES ('admin_root', 'admin@internal.local');
INSERT INTO projects (owner_id, title, description, budget, status) VALUES (1, 'Alpha Migration', 'Core system migration phase one', 50000.00, 'active');
INSERT INTO project_categories (project_id, category_name, priority_level) VALUES (1, 'Database', 1);
INSERT INTO project_members (project_id, user_id, role_type) VALUES (1, 1, 'manager');
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 1, 'Initialize Schema', 10);
INSERT INTO system_logs (log_level, message, source_table) VALUES ('INFO', 'Migration sequence initialized', 'projects');

INSERT INTO users_profiles (username, email) VALUES ('dev_user', 'dev@internal.local');
INSERT INTO projects (owner_id, title, description, budget, status) VALUES (1, 'Beta Analytics', 'System performance telemetry', 12000.00, 'planning');
INSERT INTO project_categories (project_id, category_name, priority_level) VALUES (2, 'Analytics', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (2, 2, 'Configure Logs', 5);
INSERT INTO system_logs (log_level, message, source_table) VALUES ('DEBUG', 'New project created', 'projects');

INSERT INTO users_profiles (username, email) VALUES ('qa_user', 'qa@internal.local');
INSERT INTO projects (owner_id, title, description, budget, status) VALUES (1, 'Gamma Security', 'Infrastructure hardening', 25000.00, 'in_progress');
INSERT INTO project_categories (project_id, category_name, priority_level) VALUES (3, 'Security', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (3, 3, 'Audit Permissions', 20);
INSERT INTO system_logs (log_level, message, source_table) VALUES ('WARN', 'Security audit triggered', 'system_logs');

INSERT INTO project_members (project_id, user_id, role_type) VALUES (2, 2, 'developer');
INSERT INTO project_members (project_id, user_id, role_type) VALUES (3, 3, 'tester');
INSERT INTO system_logs (log_level, message, source_table) VALUES ('INFO', 'Batch insert complete', 'all');

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20) DEFAULT 'normal';
ALTER TABLE users_profiles ADD COLUMN internal_code UUID DEFAULT gen_random_uuid();
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_categories ADD COLUMN category_code VARCHAR(10) DEFAULT 'GENERIC';
ALTER TABLE system_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN created_by VARCHAR(100) DEFAULT 'system';
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE system_logs ADD COLUMN execution_time_ms INTEGER;
ALTER TABLE project_members ADD COLUMN status VARCHAR(20) DEFAULT 'active';
ALTER TABLE projects ADD COLUMN department VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_categories ADD COLUMN description_text TEXT;
ALTER TABLE users_profiles ADD COLUMN profile_settings TEXT;
ALTER TABLE system_logs ADD COLUMN client_ip VARCHAR(45);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255)[];
ALTER TABLE project_members ADD COLUMN department_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE project_categories ADD COLUMN icon_name VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN severity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN organization_id INTEGER;
ALTER TABLE project_members ADD COLUMN project_access_level VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE project_categories ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE system_logs ADD COLUMN module_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE project_members ADD COLUMN access_expiry TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_profiles ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_categories ADD COLUMN sort_order INTEGER;
ALTER TABLE system_logs ADD COLUMN error_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN workflow_state VARCHAR(50);
ALTER TABLE projects ADD COLUMN storage_bucket VARCHAR(255);
ALTER TABLE project_members ADD COLUMN team_name VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN avatar_url TEXT;
ALTER TABLE project_categories ADD COLUMN color_hex VARCHAR(7);
ALTER TABLE system_logs ADD COLUMN processed_by VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE projects ADD COLUMN backup_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN security_clearance INTEGER;
ALTER TABLE users_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE project_categories ADD COLUMN meta_data TEXT;
ALTER TABLE system_logs ADD COLUMN server_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN validation_result BOOLEAN;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN last_password_reset TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_categories ADD COLUMN parent_category_id INTEGER;
ALTER TABLE system_logs ADD COLUMN payload TEXT;
ALTER TABLE project_tasks ADD COLUMN assignment_history TEXT;
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN employment_status VARCHAR(20);
ALTER TABLE project_categories ADD COLUMN creation_source VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN trace_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(10,2);
ALTER TABLE projects ADD COLUMN is_monitored BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN job_title VARCHAR(100);
ALTER TABLE project_categories ADD COLUMN display_name VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN application_version VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN quality_rating INTEGER;
ALTER TABLE projects ADD COLUMN access_policy TEXT;
ALTER TABLE project_members ADD COLUMN active_project_role_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN bio TEXT;
ALTER TABLE project_categories ADD COLUMN custom_properties TEXT;
ALTER TABLE system_logs ADD COLUMN db_node_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN flag_color VARCHAR(20);
ALTER TABLE projects ADD COLUMN sync_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN emergency_contact VARCHAR(20);
ALTER TABLE project_categories ADD COLUMN group_id INTEGER;
ALTER TABLE system_logs ADD COLUMN request_path VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN sequence_index INTEGER;
ALTER TABLE projects ADD COLUMN analytics_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN engagement_score INTEGER;
ALTER TABLE users_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_categories ADD COLUMN slug VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN feedback_required BOOLEAN;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_members ADD COLUMN office_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE project_categories ADD COLUMN weight_index INTEGER;
ALTER TABLE system_logs ADD COLUMN transaction_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE project_members ADD COLUMN last_contribution TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_profiles ADD COLUMN department_id INTEGER;
ALTER TABLE project_categories ADD COLUMN category_type VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN environment VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sync_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority VARCHAR(10);
ALTER TABLE project_members ADD COLUMN remote_worker BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE project_categories ADD COLUMN archived_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE system_logs ADD COLUMN retry_attempt INTEGER;
ALTER TABLE project_tasks ADD COLUMN comments TEXT;