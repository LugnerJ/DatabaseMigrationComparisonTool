DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INT DEFAULT 1,
    department_code VARCHAR(10)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INT REFERENCES users(user_id),
    name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'draft',
    priority INT DEFAULT 0,
    tags TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_title VARCHAR(100)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users(user_id),
    title VARCHAR(500),
    description TEXT,
    priority INT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    task_type VARCHAR(50),
    severity_score INT,
    last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO users (username, email, role_level, department_code) VALUES ('admin_user', 'admin@example.com', 10, 'IT');
INSERT INTO projects (owner_id, name, budget, status) VALUES (1, 'Alpha Initiative', 50000.00, 'active');
GRANT SELECT, INSERT, UPDATE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
ALTER TABLE users ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN internal_id UUID DEFAULT gen_random_uuid();
ALTER TABLE projects ADD COLUMN client_ref_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN complexity_rating INT;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE project_tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(150);
ALTER TABLE project_tasks ALTER COLUMN title TYPE VARCHAR(1000);
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'planning';
ALTER TABLE users ADD COLUMN temporary_access_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN regional_code VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE project_members ADD COLUMN joined_via_invite BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_estimate INT;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN category_id INT;
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN flag_priority BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN security_question_hash TEXT;
ALTER TABLE projects ADD COLUMN legacy_system_id INT;
ALTER TABLE project_tasks ADD COLUMN workflow_stage VARCHAR(50);
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE users ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN milestone_count INT;
ALTER TABLE project_tasks ADD COLUMN dependency_graph TEXT;
ALTER TABLE users ADD COLUMN region_id INT;
ALTER TABLE projects ADD COLUMN risk_score INT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE users ADD COLUMN manager_id INT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INT;
ALTER TABLE users ADD COLUMN authentication_method VARCHAR(20);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN assignee_notes TEXT;
ALTER TABLE users ADD COLUMN avatar_url TEXT;
ALTER TABLE projects ADD COLUMN department_id INT;
ALTER TABLE project_tasks ADD COLUMN resource_group_id INT;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN total_expense NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN time_logged_sum INT;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE users ADD COLUMN public_profile_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN data_integrity_checked BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN email_notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN encryption_level INT;
ALTER TABLE project_tasks ADD COLUMN access_required_level INT;
ALTER TABLE users ADD COLUMN external_auth_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN cross_departmental BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN environment_target VARCHAR(50);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN retry_count INT DEFAULT 0;
ALTER TABLE users ADD COLUMN session_timeout_minutes INT;
ALTER TABLE projects ADD COLUMN operational_cost NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN feature_flag_id VARCHAR(50);
ALTER TABLE users ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE projects ADD COLUMN sustainability_impact_score INT;
ALTER TABLE project_tasks ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN failed_login_attempts INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN legal_clearance_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN execution_time_ms INT;
ALTER TABLE users ADD COLUMN identity_verification_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN data_retention_policy_years INT;
ALTER TABLE project_tasks ADD COLUMN batch_processing_id VARCHAR(50);
ALTER TABLE users ADD COLUMN account_creation_method VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_platform VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deployment_env_id INT;
ALTER TABLE users ADD COLUMN marketing_consent BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN data_classification_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN incident_report_id VARCHAR(50);
ALTER TABLE users ADD COLUMN partner_id INT;
ALTER TABLE projects ADD COLUMN geo_fencing_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN log_level_severity INT;