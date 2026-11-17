DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    country VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES users(user_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 1
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role VARCHAR(50) DEFAULT 'contributor',
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score INTEGER,
    task_category VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@system.local');
INSERT INTO projects (owner_id, project_name, budget, status) VALUES (1, 'Alpha Project', 50000.00, 'active');
INSERT INTO project_tasks (project_id, task_name, description, estimated_hours) VALUES (1, 'Database Schema Setup', 'Initial migration and structure', 20);
INSERT INTO project_tasks (project_id, task_name, description, estimated_hours) VALUES (1, 'Backend Integration', 'API development', 40);
INSERT INTO project_tasks (project_id, task_name, description, estimated_hours) VALUES (1, 'Frontend Layout', 'Responsive UI implementation', 30);
INSERT INTO project_tasks (project_id, task_name, description, estimated_hours) VALUES (1, 'Security Audit', 'Checking for vulnerabilities', 10);
INSERT INTO project_tasks (project_id, task_name, description, estimated_hours) VALUES (1, 'Performance Optimization', 'Query tuning', 15);
INSERT INTO project_tasks (project_id, task_name, description, estimated_hours) VALUES (1, 'Unit Testing', 'Verification of core logic', 25);
INSERT INTO project_tasks (project_id, task_name, description, estimated_hours) VALUES (1, 'Deployment Pipeline', 'CI/CD automation', 12);
INSERT INTO project_tasks (project_id, task_name, description, estimated_hours) VALUES (1, 'Documentation', 'Technical manual', 8);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN last_reviewed_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN labels TEXT[];
ALTER TABLE projects ADD COLUMN organization_id INTEGER;
ALTER TABLE project_members ADD COLUMN permissions_level INTEGER;
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20) DEFAULT 'light';
ALTER TABLE user_profiles ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE projects ADD COLUMN access_scope VARCHAR(20) DEFAULT 'private';
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN actual_cost NUMERIC(12, 2);
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5) DEFAULT 'en';
ALTER TABLE projects ADD COLUMN owner_department VARCHAR(100);
ALTER TABLE project_members ADD COLUMN invites_sent INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE project_tasks ADD COLUMN impact_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN contingency_plan TEXT;
ALTER TABLE project_tasks ADD COLUMN sign_off_by INTEGER;
ALTER TABLE projects ADD COLUMN region_id INTEGER;
ALTER TABLE projects ADD COLUMN currency_code CHAR(3);
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE projects ADD COLUMN retention_policy_years INTEGER;
ALTER TABLE users ADD COLUMN notification_preferences TEXT;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_graph TEXT;
ALTER TABLE users ADD COLUMN security_question_hash TEXT;
ALTER TABLE projects ADD COLUMN billing_cycle_days INTEGER;
ALTER TABLE users ADD COLUMN is_temp_account BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN feedback_required BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN stakeholder_emails TEXT;
ALTER TABLE project_tasks ADD COLUMN resource_allocations TEXT;
ALTER TABLE projects ADD COLUMN project_logo_path TEXT;
ALTER TABLE users ADD COLUMN subscription_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN auto_archive_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN execution_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_log_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE projects ADD COLUMN color_code VARCHAR(7);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN flagged_for_review BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN max_concurrent_tasks INTEGER;
ALTER TABLE projects ADD COLUMN project_visibility VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_tags TEXT[];
ALTER TABLE projects ADD COLUMN base_template_version VARCHAR(20);
ALTER TABLE projects ADD COLUMN custom_metadata_json TEXT;
ALTER TABLE users ADD COLUMN alias_name VARCHAR(100);
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE users ADD COLUMN terms_accepted_date TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN public_profile_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN display_order INTEGER;
ALTER TABLE project_tasks ADD COLUMN work_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE projects ADD COLUMN migration_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE projects ADD COLUMN project_objective TEXT;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE project_tasks ADD COLUMN reference_url TEXT;
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archived_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];
ALTER TABLE projects ADD COLUMN project_category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN assigned_role_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE users ADD COLUMN registration_source VARCHAR(50);
ALTER TABLE projects ADD COLUMN owner_team_id INTEGER;
ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN clone_of_id INTEGER;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN vendor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN external_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN discord_webhook_url TEXT;
ALTER TABLE project_tasks ADD COLUMN jira_issue_key VARCHAR(50);
ALTER TABLE users ADD COLUMN bio_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN validation_rules TEXT;
ALTER TABLE projects ADD COLUMN reporting_period_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN escalation_path TEXT;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_uuid UUID DEFAULT gen_random_uuid();
ALTER TABLE project_tasks ADD COLUMN task_uuid UUID DEFAULT gen_random_uuid()