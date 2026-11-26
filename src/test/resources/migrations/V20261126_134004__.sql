DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_user_alpha;
DROP USER IF EXISTS service_user_beta;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL,
    email TEXT NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP
);

CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    role_name TEXT,
    department_code VARCHAR(10),
    joining_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_description TEXT,
    priority_level INTEGER,
    status TEXT,
    deadline TIMESTAMP
);

CREATE USER service_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user_alpha;
GRANT SELECT ON team_members TO service_user_alpha;

GRANT SELECT ON users TO service_user_beta;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user_beta;

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE users ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE users ADD COLUMN avatar_url TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN external_id UUID;
ALTER TABLE users ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE users ADD COLUMN session_timeout INTEGER;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;

ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN cloud_provider TEXT;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE projects ADD COLUMN jira_link TEXT;

ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_blocking BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_gate_passed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_comment TEXT;
ALTER TABLE project_tasks ADD COLUMN iteration_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_name TEXT;

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@internal.corp');
INSERT INTO projects (project_name, budget) VALUES ('Migration Project', 500000.00);
INSERT INTO team_members (role_name, department_code) VALUES ('Lead Engineer', 'DEV-01');
INSERT INTO project_tasks (task_description, priority_level) VALUES ('Refactor DB Schema', 1);

-- Additional metadata columns to reach requested length
ALTER TABLE team_members ADD COLUMN skills_list TEXT;
ALTER TABLE team_members ADD COLUMN office_location TEXT;
ALTER TABLE team_members ADD COLUMN security_clearance TEXT;
ALTER TABLE team_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE team_members ADD COLUMN direct_report_count INTEGER;
ALTER TABLE team_members ADD COLUMN employment_status TEXT;
ALTER TABLE team_members ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE team_members ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE team_members ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE team_members ADD COLUMN years_of_experience INTEGER;

ALTER TABLE project_tasks ADD COLUMN log_entry_id TEXT;
ALTER TABLE project_tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE project_tasks ADD COLUMN error_threshold INTEGER;
ALTER TABLE project_tasks ADD COLUMN retry_policy TEXT;
ALTER TABLE project_tasks ADD COLUMN hardware_requirement TEXT;
ALTER TABLE project_tasks ADD COLUMN software_stack TEXT;
ALTER TABLE project_tasks ADD COLUMN performance_benchmark_id TEXT;
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN audit_timestamp TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN version_tag VARCHAR(50);

ALTER TABLE projects ADD COLUMN resource_group_name TEXT;
ALTER TABLE projects ADD COLUMN owner_team_id INTEGER;
ALTER TABLE projects ADD COLUMN data_classification_level TEXT;
ALTER TABLE projects ADD COLUMN retention_policy_years INTEGER;
ALTER TABLE projects ADD COLUMN disaster_recovery_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN sla_percentage DECIMAL(5,2);
ALTER TABLE projects ADD COLUMN regulatory_compliance_id TEXT;
ALTER TABLE projects ADD COLUMN encryption_protocol TEXT;
ALTER TABLE projects ADD COLUMN access_control_list_id TEXT;
ALTER TABLE projects ADD COLUMN deployment_frequency_goal TEXT;

ALTER TABLE users ADD COLUMN secondary_email TEXT;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE users ADD COLUMN password_last_changed TIMESTAMP;
ALTER TABLE users ADD COLUMN account_locked BOOLEAN;
ALTER TABLE users ADD COLUMN failed_login_timestamp TIMESTAMP;
ALTER TABLE users ADD COLUMN temporary_access_code TEXT;
ALTER TABLE users ADD COLUMN profile_completion_score INTEGER;
ALTER TABLE users ADD COLUMN referral_source TEXT;
ALTER TABLE users ADD COLUMN marketing_opt_in BOOLEAN;
ALTER TABLE users ADD COLUMN terms_accepted_version TEXT;