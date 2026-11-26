DROP TABLE IF EXISTS project_memberships;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS session_data;
DROP TABLE IF EXISTS security_tokens;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    preferences JSON
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(250) NOT NULL,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    estimated_hours INTEGER
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(250),
    due_date TIMESTAMP WITH TIME ZONE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES user_profiles(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(100)
);
CREATE TABLE project_memberships (
    membership_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES user_profiles(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_level VARCHAR(20),
    message TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_trails (
    audit_id SERIAL PRIMARY KEY,
    entity_name VARCHAR(100),
    action_type VARCHAR(50),
    performed_by INTEGER REFERENCES user_profiles(user_id),
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE session_data (
    session_id VARCHAR(255) PRIMARY KEY,
    user_id INTEGER REFERENCES user_profiles(user_id),
    data_content TEXT,
    expires_at TIMESTAMP WITH TIME ZONE
);
CREATE TABLE security_tokens (
    token_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES user_profiles(user_id),
    token_value VARCHAR(500),
    issued_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user;
ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE project_milestones ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE project_memberships ADD COLUMN access_level VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN service_name VARCHAR(100);
ALTER TABLE audit_trails ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE session_data ADD COLUMN device_info VARCHAR(255);
ALTER TABLE security_tokens ADD COLUMN revoked BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN description_extra TEXT;
ALTER TABLE project_assignments ADD COLUMN assignment_note TEXT;
ALTER TABLE project_memberships ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE system_logs ADD COLUMN node_id INTEGER;
ALTER TABLE audit_trails ADD COLUMN request_id VARCHAR(100);
ALTER TABLE session_data ADD COLUMN browser_type VARCHAR(100);
ALTER TABLE security_tokens ADD COLUMN token_scope VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN avatar_url TEXT;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];
ALTER TABLE project_milestones ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN effective_date DATE;
ALTER TABLE project_memberships ADD COLUMN status_notes TEXT;
ALTER TABLE system_logs ADD COLUMN trace_id VARCHAR(100);
ALTER TABLE audit_trails ADD COLUMN previous_state TEXT;
ALTER TABLE session_data ADD COLUMN geolocation VARCHAR(255);
ALTER TABLE security_tokens ADD COLUMN purpose VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN language_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE project_milestones ADD COLUMN version_number VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN end_date_actual DATE;
ALTER TABLE project_memberships ADD COLUMN custom_role_id INTEGER;
ALTER TABLE system_logs ADD COLUMN environment VARCHAR(50);
ALTER TABLE audit_trails ADD COLUMN new_state TEXT;
ALTER TABLE session_data ADD COLUMN last_activity_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE security_tokens ADD COLUMN expires_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(100);
ALTER TABLE projects ADD COLUMN industry_category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN reminder_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_milestones ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20);
ALTER TABLE project_memberships ADD COLUMN project_role_notes TEXT;
ALTER TABLE system_logs ADD COLUMN severity_code INTEGER;
ALTER TABLE audit_trails ADD COLUMN metadata_info TEXT;
ALTER TABLE session_data ADD COLUMN user_agent VARCHAR(500);
ALTER TABLE security_tokens ADD COLUMN security_level INTEGER;