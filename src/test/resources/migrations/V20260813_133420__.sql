DROP TABLE IF EXISTS users_audit_log;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_editor;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    account_locked BOOLEAN DEFAULT FALSE,
    password_hash TEXT NOT NULL
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    phone_number VARCHAR(20),
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    budget NUMERIC(15, 2),
    priority INTEGER DEFAULT 1
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    milestone_name VARCHAR(255) NOT NULL,
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_title VARCHAR(255) NOT NULL,
    task_details TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    assigned_user_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users_audit_log (
    log_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    action_type VARCHAR(50),
    action_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45)
);
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_editor;
INSERT INTO users (username, email, password_hash) VALUES ('admin_user', 'admin@sys.local', 'iAmAHighlySecure!Password!1');
INSERT INTO projects (project_name, budget, status) VALUES ('Database Migration Phase 1', 50000.00, 'active');
INSERT INTO projects (project_name, budget, status) VALUES ('System Archiving', 12000.00, 'planned');
INSERT INTO projects (project_name, budget, status) VALUES ('Security Audit', 8500.00, 'active');
INSERT INTO projects (project_name, budget, status) VALUES ('Backend Scaling', 25000.00, 'planned');
INSERT INTO projects (project_name, budget, status) VALUES ('Frontend Refactor', 15000.00, 'active');
INSERT INTO project_milestones (project_id, milestone_name) VALUES (1, 'Initial Schema');
INSERT INTO project_milestones (project_id, milestone_name) VALUES (1, 'Data Import');
INSERT INTO project_milestones (project_id, milestone_name) VALUES (2, 'Compression');
INSERT INTO project_milestones (project_id, milestone_name) VALUES (3, 'Penetration Test');
INSERT INTO project_milestones (project_id, milestone_name) VALUES (4, 'Cache Optimization');
INSERT INTO project_tasks (task_title, estimated_hours) VALUES ('Write Migration SQL', 10);
INSERT INTO project_tasks (task_title, estimated_hours) VALUES ('Test Constraints', 5);
INSERT INTO project_tasks (task_title, estimated_hours) VALUES ('Review Logs', 3);
INSERT INTO project_tasks (task_title, estimated_hours) VALUES ('Check Permissions', 2);
INSERT INTO project_tasks (task_title, estimated_hours) VALUES ('User Training', 8);
INSERT INTO project_tasks (task_title, estimated_hours) VALUES ('System Backup', 4);
INSERT INTO project_tasks (task_title, estimated_hours) VALUES ('Network Config', 6);
INSERT INTO project_tasks (task_title, estimated_hours) VALUES ('Unit Testing', 12);
INSERT INTO project_tasks (task_title, estimated_hours) VALUES ('Integration Tests', 15);
INSERT INTO project_tasks (task_title, estimated_hours) VALUES ('Performance Tuning', 20);
INSERT INTO users_audit_log (action_type) VALUES ('DB_INIT');
INSERT INTO users_audit_log (action_type) VALUES ('USER_CREATION');
INSERT INTO users_audit_log (action_type) VALUES ('PERMISSION_GRANT');
INSERT INTO users_audit_log (action_type) VALUES ('SCHEMA_DEPLOY');
INSERT INTO users_audit_log (action_type) VALUES ('INITIAL_DATA_LOAD');
INSERT INTO users_audit_log (action_type) VALUES ('TASK_ASSIGNMENT');
INSERT INTO users_audit_log (action_type) VALUES ('PROJECT_SETUP');
INSERT INTO users_audit_log (action_type) VALUES ('LOG_CLEANUP');
INSERT INTO users_audit_log (action_type) VALUES ('INDEX_REBUILD');
INSERT INTO users_audit_log (action_type) VALUES ('SYSTEM_CHECK');
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN priority_order INTEGER;
ALTER TABLE users_audit_log ADD COLUMN session_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_title SET NOT NULL;
ALTER TABLE project_milestones ALTER COLUMN milestone_name SET NOT NULL;
ALTER TABLE user_profiles ALTER COLUMN user_id SET NOT NULL;
ALTER TABLE users_audit_log ALTER COLUMN log_id SET DEFAULT nextval('users_audit_log_log_id_seq');
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE project_tasks ALTER COLUMN assigned_user_id SET DEFAULT NULL;
ALTER TABLE project_milestones ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.0;
ALTER TABLE user_profiles ALTER COLUMN first_name SET DEFAULT 'N/A';
ALTER TABLE user_profiles ALTER COLUMN last_name SET DEFAULT 'N/A';
ALTER TABLE users ALTER COLUMN password_hash SET NOT NULL;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE projects ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_milestones ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users_audit_log ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE projects ADD COLUMN classification VARCHAR(50);
ALTER TABLE users ADD COLUMN role_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users_audit_log ADD COLUMN severity VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE user_profiles ADD COLUMN linked_linkedin VARCHAR(255);
ALTER TABLE users ADD COLUMN social_login_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN recurring_pattern VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN phase_id INTEGER;
ALTER TABLE users_audit_log ADD COLUMN transaction_ref VARCHAR(100);
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN complexity_score INTEGER;
ALTER TABLE users_audit_log ADD COLUMN user_agent TEXT;
ALTER TABLE projects ADD COLUMN custom_json_data TEXT;
ALTER TABLE project_tasks ADD COLUMN custom_json_data TEXT;
ALTER TABLE user_profiles ADD COLUMN custom_json_data TEXT;
ALTER TABLE users ADD COLUMN custom_json_data TEXT;
ALTER TABLE project_milestones ADD COLUMN custom_json_data TEXT;
ALTER TABLE project_assignments ADD COLUMN custom_json_data TEXT;
ALTER TABLE users_audit_log ADD COLUMN metadata TEXT;
ALTER TABLE projects ADD COLUMN last_updated_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE project_milestones ADD COLUMN last_updated_by INTEGER;
ALTER TABLE user_profiles ADD COLUMN last_updated_by INTEGER;
ALTER TABLE users ADD COLUMN last_updated_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN last_updated_by INTEGER;
ALTER TABLE users_audit_log ADD COLUMN last_updated_by INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN security_question_hash TEXT;
ALTER TABLE project_milestones ADD COLUMN is_milestone_critical BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN availability_percent INTEGER;
ALTER TABLE users_audit_log ADD COLUMN operation_code INTEGER;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE user_profiles ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE users ADD COLUMN termination_date DATE;
ALTER TABLE project_milestones ADD COLUMN projected_cost NUMERIC(15,2);
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE users_audit_log ADD COLUMN error_code VARCHAR(20)