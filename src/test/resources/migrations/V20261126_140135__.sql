DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_user_app;
CREATE USER service_user_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    owner_id INTEGER REFERENCES users(user_id),
    start_date DATE DEFAULT CURRENT_DATE,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50) DEFAULT 'contributor',
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 3,
    due_date TIMESTAMP WITH TIME ZONE,
    created_by INTEGER REFERENCES users(user_id)
);
INSERT INTO users (username, email, access_level) VALUES ('admin_user', 'admin@internal.com', 99);
INSERT INTO projects (project_name, owner_id, budget, status) VALUES ('Migration Alpha', 1, 50000.00, 'active');
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Initialize Database', 'Setting up schema structures', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Data Migration', 'Importing legacy assets', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Testing phase', 'Validation of constraints', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Deployment', 'Push to production environment', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Security Review', 'Ensuring row level permissions', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Backup Setup', 'Configuring automated jobs', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Monitoring Integration', 'Connecting telemetry services', 4);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Cache optimization', 'Improving query speeds', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Log rotation', 'Defining retention policy', 5);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'User Auth Implementation', 'OAuth2 setup', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Refactoring core modules', 'Clean code effort', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'UI Component Library', 'Creating shared styleguide', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Database Indexing', 'Primary key optimization', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Endpoint Versioning', 'v1 to v2 transition', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Dependency Update', 'Patching CVE vulnerabilities', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Documentation Update', 'API Swagger definitions', 4);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Cloud Bucket Setup', 'Storage configuration', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'CDN Configuration', 'Performance optimization', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Mail Server integration', 'Transactional emails', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Localization', 'i18n support', 4);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_user_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_user_app;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN permissions_mask INTEGER DEFAULT 0;
ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 5;
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_members ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN salary_grade VARCHAR(10);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_members ADD COLUMN onboarding_status VARCHAR(50);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE project_members ADD COLUMN internal_id VARCHAR(20);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN sustainability_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE project_members ADD COLUMN access_expiry TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE project_members ADD COLUMN workspace_id INTEGER;
ALTER TABLE users ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN maintenance_window VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE project_members ADD COLUMN manager_id INTEGER;
ALTER TABLE users ADD COLUMN referral_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_repetitive BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN team_name VARCHAR(100);
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN cloud_infrastructure_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN validation_rules TEXT;
ALTER TABLE project_members ADD COLUMN certification_level INTEGER;
ALTER TABLE users ADD COLUMN salary_package_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN error_log_path TEXT;
ALTER TABLE project_members ADD COLUMN skill_tags TEXT;
ALTER TABLE users ADD COLUMN hardware_uuid VARCHAR(100);
ALTER TABLE projects ADD COLUMN delivery_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN time_spent_total INTEGER;
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE users ADD COLUMN security_question_id INTEGER;
ALTER TABLE projects ADD COLUMN technical_stack TEXT;
ALTER TABLE project_tasks ADD COLUMN documentation_url TEXT;
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE users ADD COLUMN identity_provider_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN staging_url TEXT;
ALTER TABLE project_tasks ADD COLUMN test_coverage_pct INTEGER;
ALTER TABLE project_members ADD COLUMN training_completed_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN organization_id INTEGER;
ALTER TABLE projects ADD COLUMN development_methodology VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_graph_id INTEGER;
ALTER TABLE project_members ADD COLUMN remote_work_status BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_members ADD COLUMN access_logs_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN badge_id VARCHAR(50);
ALTER TABLE users ADD COLUMN work_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE users ADD COLUMN profile_privacy_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN quality_gate_status VARCHAR(20);
ALTER TABLE project_members ADD COLUMN project_allocation_pct INTEGER;
ALTER TABLE users ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN emergency_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN session_timeout_minutes INTEGER DEFAULT 30;
ALTER TABLE projects ADD COLUMN primary_technology VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE project_members ADD COLUMN last_activity_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE