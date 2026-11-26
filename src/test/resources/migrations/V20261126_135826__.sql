DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS service_app_user;

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES app_users(user_id),
    full_name VARCHAR(200),
    bio TEXT,
    location_city VARCHAR(100),
    date_of_birth DATE,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES app_users(user_id),
    project_name VARCHAR(150) NOT NULL,
    description TEXT,
    budget_limit NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    status_code VARCHAR(20) DEFAULT 'OPEN'
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES app_users(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES app_users(user_id),
    task_title VARCHAR(200),
    task_description TEXT,
    estimated_hours INTEGER,
    completed_at TIMESTAMP,
    severity_rank INTEGER,
    task_category VARCHAR(50),
    is_archived BOOLEAN DEFAULT FALSE
);

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON app_users TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app_user;

INSERT INTO app_users (username, email, account_balance) VALUES ('admin_sys', 'admin@internal.com', 999999.99);

INSERT INTO projects (owner_id, project_name, description, budget_limit) VALUES (1, 'Legacy Migration', 'Large scale data migration project', 50000.00);

INSERT INTO project_tasks (project_id, task_title, task_description, estimated_hours) VALUES (1, 'Database Schema Setup', 'Initialize the base tables', 10);
INSERT INTO project_tasks (project_id, task_title, task_description, estimated_hours) VALUES (1, 'User Authentication', 'Build signin logic', 25);
INSERT INTO project_tasks (project_id, task_title, task_description, estimated_hours) VALUES (1, 'Permission Matrix', 'Define roles', 5);
INSERT INTO project_tasks (project_id, task_title, task_description, estimated_hours) VALUES (1, 'Reporting Engine', 'Setup metrics', 40);
INSERT INTO project_tasks (project_id, task_title, task_description, estimated_hours) VALUES (1, 'UI Components', 'Refactor dashboard', 15);
INSERT INTO project_tasks (project_id, task_title, task_description, estimated_hours) VALUES (1, 'API Documentation', 'Write swagger specs', 20);
INSERT INTO project_tasks (project_id, task_title, task_description, estimated_hours) VALUES (1, 'Cloud Deployment', 'IaC setup', 50);
INSERT INTO project_tasks (project_id, task_title, task_description, estimated_hours) VALUES (1, 'Logging Module', 'Integrate ELK stack', 12);
INSERT INTO project_tasks (project_id, task_title, task_description, estimated_hours) VALUES (1, 'Caching Logic', 'Redis implementation', 30);
INSERT INTO project_tasks (project_id, task_title, task_description, estimated_hours) VALUES (1, 'Security Audit', 'Penetration testing', 60);

INSERT INTO user_profiles (user_id, full_name, bio) VALUES (1, 'System Administrator', 'Infrastructure lead for migration projects.');

ALTER TABLE app_users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN configuration_blob TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE app_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN deadline TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN social_handle VARCHAR(50);
ALTER TABLE app_users ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE user_profiles ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE app_users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE user_profiles ADD COLUMN organization_name VARCHAR(100);
ALTER TABLE app_users ADD COLUMN two_factor_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE app_users ADD COLUMN password_reset_token VARCHAR(100);
ALTER TABLE projects ADD COLUMN billing_cycle_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_status VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN department_id INTEGER;
ALTER TABLE app_users ADD COLUMN mfa_secret_key VARCHAR(100);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN milestone_marker VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE app_users ADD COLUMN salt_value VARCHAR(100);
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN time_spent_total INTEGER;
ALTER TABLE user_profiles ADD COLUMN citizenship VARCHAR(50);
ALTER TABLE app_users ADD COLUMN identity_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment_rating VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE user_profiles ADD COLUMN office_building_code VARCHAR(20);
ALTER TABLE app_users ADD COLUMN temporary_access_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN infrastructure_region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resource_allocation_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE app_users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE projects ADD COLUMN service_level_agreement VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN verification_hash VARCHAR(64);
ALTER TABLE user_profiles ADD COLUMN background_check_status VARCHAR(20);
ALTER TABLE app_users ADD COLUMN notification_preferences TEXT;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN ticket_system_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN education_level VARCHAR(50);
ALTER TABLE app_users ADD COLUMN usage_tier VARCHAR(20);
ALTER TABLE projects ADD COLUMN disaster_recovery_plan TEXT;
ALTER TABLE project_tasks ADD COLUMN incident_response_level INTEGER;
ALTER TABLE user_profiles ADD COLUMN clearance_level VARCHAR(20)