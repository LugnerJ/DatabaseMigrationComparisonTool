DROP TABLE IF EXISTS project_memberships;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS app_developer;
DROP ROLE IF EXISTS app_manager;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'active',
    failed_login_attempts INTEGER DEFAULT 0,
    last_password_change TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50) DEFAULT 'planning',
    priority INTEGER DEFAULT 1,
    is_template BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(250) NOT NULL,
    details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    assigned_by INTEGER REFERENCES users(user_id),
    status VARCHAR(50) DEFAULT 'todo',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_description VARCHAR(100)
);
CREATE TABLE project_memberships (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    access_level VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE app_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_developer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_assignments TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_memberships TO app_manager;
GRANT SELECT ON users TO app_developer;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_developer;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO app_developer;
GRANT SELECT ON projects TO app_developer;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN department_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE tasks ADD COLUMN effort_actual INTEGER;
ALTER TABLE tasks ADD COLUMN version_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN category VARCHAR(100);
ALTER TABLE project_memberships ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE project_memberships ADD COLUMN is_primary_contact BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_reference_code VARCHAR(100);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN tag_list TEXT[];
ALTER TABLE tasks ADD COLUMN dependencies_list INTEGER[];
ALTER TABLE task_assignments ADD COLUMN efficiency_rating INTEGER;
ALTER TABLE task_assignments ADD COLUMN feedback_notes TEXT;
ALTER TABLE project_memberships ADD COLUMN role_notes TEXT;
ALTER TABLE users ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN mfa_secret VARCHAR(100);
ALTER TABLE projects ADD COLUMN retention_policy_years INTEGER;
ALTER TABLE projects ADD COLUMN audit_required BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN milestone_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN job_title VARCHAR(150);
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE users ADD COLUMN termination_date DATE;
ALTER TABLE users ADD COLUMN salary_band VARCHAR(20);
ALTER TABLE users ADD COLUMN manager_user_id INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN original_estimate_hours INTEGER;
ALTER TABLE tasks ADD COLUMN remaining_hours INTEGER;
ALTER TABLE task_assignments ADD COLUMN hours_logged NUMERIC(10, 2);
ALTER TABLE task_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_memberships ADD COLUMN access_start_date DATE;
ALTER TABLE project_memberships ADD COLUMN access_end_date DATE;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN twitter_handle VARCHAR(50);
ALTER TABLE users ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_folder_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN wiki_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(10);
ALTER TABLE tasks ADD COLUMN jira_issue_key VARCHAR(20);
ALTER TABLE tasks ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE task_assignments ADD COLUMN skill_tags TEXT[];
ALTER TABLE project_memberships ADD COLUMN reporting_line VARCHAR(100);
ALTER TABLE users ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE users ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE users ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE projects ADD COLUMN archieved_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN archieved_by INTEGER;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN epic_id INTEGER;
ALTER TABLE tasks ADD COLUMN sort_order INTEGER;
ALTER TABLE task_assignments ADD COLUMN vacation_coverage_user_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN override_hourly_rate NUMERIC(10, 2);
ALTER TABLE project_memberships ADD COLUMN status_updates_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_memberships ADD COLUMN weekly_summary_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE users ADD COLUMN certification_list TEXT[];
ALTER TABLE users ADD COLUMN clearance_expiration_date DATE;
ALTER TABLE projects ADD COLUMN geographic_region VARCHAR(100);
ALTER TABLE projects ADD COLUMN legal_entity VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN testing_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN is_on_call BOOLEAN DEFAULT FALSE;
ALTER TABLE project_memberships ADD COLUMN is_active_contributor BOOLEAN DEFAULT TRUE;
ALTER TABLE project_memberships ADD COLUMN hours_allocated_weekly NUMERIC(5, 2);