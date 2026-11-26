DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    preferences_theme VARCHAR(50) DEFAULT 'light',
    account_status VARCHAR(20) DEFAULT 'pending'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    deadline DATE,
    priority_level INTEGER,
    status VARCHAR(50),
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50) DEFAULT 'open',
    complexity_score INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

INSERT INTO users (username, email, account_status) VALUES ('admin_user', 'admin@corp.local', 'active');
INSERT INTO users (username, email, account_status) VALUES ('manager_user', 'manager@corp.local', 'active');
INSERT INTO projects (project_name, owner_id, budget, status) VALUES ('Alpha Project', 1, 50000.00, 'active');
INSERT INTO project_tasks (project_id, title, status, complexity_score) VALUES (1, 'Database Initialization', 'in_progress', 5);
INSERT INTO project_tasks (project_id, title, status, complexity_score) VALUES (1, 'UI Design', 'open', 3);
INSERT INTO project_tasks (project_id, title, status, complexity_score) VALUES (1, 'API Documentation', 'open', 2);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial setup started');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Lead Developer');

GRANT SELECT ON users TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON project_tasks TO app_user_read;
GRANT SELECT ON task_comments TO app_user_read;
GRANT SELECT ON project_assignments TO app_user_read;

GRANT SELECT, INSERT, UPDATE ON projects TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user_write;

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN last_modified_by INTEGER REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE projects ADD COLUMN category_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN permissions_level INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN region_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE projects ADD COLUMN archive_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN engagement_type VARCHAR(50);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN work_hours_allocation NUMERIC(5,2);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN qa_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE users ADD COLUMN display_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3) DEFAULT 'USD';
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE users ADD COLUMN language_preference VARCHAR(10) DEFAULT 'en';
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN access_key VARCHAR(100);
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN epic_id INTEGER;
ALTER TABLE projects ADD COLUMN total_milestones INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN mailing_address TEXT;
ALTER TABLE project_assignments ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN quality_score NUMERIC(3,2);
ALTER TABLE project_tasks ADD COLUMN blocked_reason TEXT;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN team_name VARCHAR(100);
ALTER TABLE users ADD COLUMN preferred_timezone VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER REFERENCES users(user_id);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN cost_rate NUMERIC(10,2);
ALTER TABLE task_comments ADD COLUMN hidden_by_moderator BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE projects ADD COLUMN estimated_roi NUMERIC(10,2);
ALTER TABLE users ADD COLUMN signup_ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN contractor_id INTEGER;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3,2);
ALTER TABLE project_tasks ADD COLUMN last_status_update TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN account_expiry_date DATE;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN work_type VARCHAR(50);
ALTER TABLE users ADD COLUMN security_question VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN training_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN branding_template_id INTEGER;
ALTER TABLE task_comments ADD COLUMN user_agent_info VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN performance_metric_id INTEGER;
ALTER TABLE users ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN sustainability_impact_score NUMERIC(3,2);
ALTER TABLE task_comments ADD COLUMN signature_text VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE users ADD COLUMN sso_provider_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN resource_group_id INTEGER;
ALTER TABLE projects ADD COLUMN marketing_campaign_id INTEGER;
ALTER TABLE task_comments ADD COLUMN view_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN priority_weighting NUMERIC(5,2);
ALTER TABLE users ADD COLUMN temporary_access_token VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN utilization_target NUMERIC(5,2);
ALTER TABLE projects ADD COLUMN vendor_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_resolved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN kanban_column_id INTEGER;
ALTER TABLE users ADD COLUMN federation_id VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN skill_level INTEGER;
ALTER TABLE projects ADD COLUMN audit_trail_log_id INTEGER;
ALTER TABLE task_comments ADD COLUMN client_visible BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN bug_severity_level VARCHAR(20);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_primary_role BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN business_unit_id INTEGER;
ALTER TABLE task_comments ADD COLUMN archival_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE users ADD COLUMN employee_id_number VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE projects ADD COLUMN data_classification_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN mention_list TEXT;
ALTER TABLE project_tasks ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE users ADD COLUMN job_title VARCHAR(150);
ALTER TABLE project_assignments ADD COLUMN project_access_group_id INTEGER;
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(50)