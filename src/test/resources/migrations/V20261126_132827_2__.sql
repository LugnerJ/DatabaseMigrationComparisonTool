DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_projects;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_reader;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department VARCHAR(50),
    bio TEXT,
    preferences JSON
);

CREATE TABLE project_metadata (
    project_id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20)
);

CREATE TABLE user_projects (
    rel_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    project_id INTEGER REFERENCES project_metadata(project_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_metadata(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader;

INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@company.com');
INSERT INTO system_users (username, email) VALUES ('dev_user', 'dev@company.com');

INSERT INTO project_metadata (project_code, project_name, status) VALUES ('PRJ001', 'Database Migration', 'ACTIVE');
INSERT INTO project_metadata (project_code, project_name, status) VALUES ('PRJ002', 'API Redesign', 'PENDING');

INSERT INTO user_projects (user_id, project_id, role) VALUES (1, 1, 'Manager');
INSERT INTO user_projects (user_id, project_id, role) VALUES (2, 2, 'Developer');

INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Initial Schema Design', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'User Migration Script', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Auth Middleware', 1);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting design phase.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Working on user role mapping.');

INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (1, 1, 40);
INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (2, 2, 20);

ALTER TABLE system_users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_metadata ADD COLUMN manager_id INTEGER REFERENCES system_users(user_id);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE user_projects ADD COLUMN joined_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN completion_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_metadata ADD COLUMN git_repository_url TEXT;
ALTER TABLE user_projects ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE system_users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE project_metadata ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE system_users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE project_metadata ADD COLUMN encryption_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN assigned_by INTEGER REFERENCES system_users(user_id);
ALTER TABLE task_comments ADD COLUMN is_hidden BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN version_number VARCHAR(10);
ALTER TABLE user_projects ADD COLUMN is_primary_project BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN bio_summary TEXT;
ALTER TABLE project_metadata ADD COLUMN audit_trail_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN workload_weight INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];
ALTER TABLE user_profiles ADD COLUMN custom_theme VARCHAR(50);
ALTER TABLE system_users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE project_metadata ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN is_blocking BOOLEAN DEFAULT FALSE;
ALTER TABLE user_projects ADD COLUMN expiration_date DATE;
ALTER TABLE system_users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_metadata ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN daily_hours_goal NUMERIC(4, 2);
ALTER TABLE task_comments ADD COLUMN visibility_scope VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN qa_status VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN certifications TEXT;
ALTER TABLE system_users ADD COLUMN security_question VARCHAR(255);
ALTER TABLE project_metadata ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN review_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN created_by_id INTEGER REFERENCES system_users(user_id);
ALTER TABLE user_projects ADD COLUMN project_manager_id INTEGER REFERENCES system_users(user_id);
ALTER TABLE system_users ADD COLUMN two_factor_secret VARCHAR(100);
ALTER TABLE project_metadata ADD COLUMN documentation_link TEXT;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN user_agent TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE user_profiles ADD COLUMN public_profile_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN date_of_birth DATE;
ALTER TABLE project_metadata ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN manager_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_tasks ADD COLUMN sprint_cycle_id INTEGER;
ALTER TABLE user_projects ADD COLUMN billable_rate NUMERIC(10, 2);
ALTER TABLE system_users ADD COLUMN account_expiry_date DATE;
ALTER TABLE project_metadata ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN task_progress INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER REFERENCES task_comments(comment_id);
ALTER TABLE project_tasks ADD COLUMN start_date DATE;
ALTER TABLE user_profiles ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE system_users ADD COLUMN timezone_offset VARCHAR(10);
ALTER TABLE project_metadata ADD COLUMN project_owner_id INTEGER REFERENCES system_users(user_id);
ALTER TABLE project_assignments ADD COLUMN overtime_hours NUMERIC(5, 2);
ALTER TABLE task_comments ADD COLUMN markdown_content TEXT;
ALTER TABLE project_tasks ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE user_projects ADD COLUMN access_start_date DATE;
ALTER TABLE system_users ADD COLUMN status_reason TEXT;
ALTER TABLE project_metadata ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN utilization_rate NUMERIC(5, 2);
ALTER TABLE task_comments ADD COLUMN last_edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN hire_date DATE;
ALTER TABLE system_users ADD COLUMN identity_verification_level INTEGER DEFAULT 0;
ALTER TABLE project_metadata ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_assignments ADD COLUMN task_weighting INTEGER;
ALTER TABLE task_comments ADD COLUMN comment_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN auto_close_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE user_projects ADD COLUMN project_group_id INTEGER;
ALTER TABLE system_users ADD COLUMN marketing_consent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_metadata ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE project_assignments ADD COLUMN time_entry_required BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN likes_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN employee_id_string VARCHAR(50);
ALTER TABLE system_users ADD COLUMN authentication_type VARCHAR(20);
ALTER TABLE project_metadata ADD COLUMN workflow_template_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_cost NUMERIC(10, 2);
ALTER TABLE task_comments ADD COLUMN metadata_json JSON;
ALTER TABLE project_tasks ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE user_projects ADD COLUMN project_theme_color VARCHAR(10);
ALTER TABLE system_users ADD COLUMN session_timeout_minutes INTEGER DEFAULT 30;
ALTER TABLE project_metadata ADD COLUMN objective_statement TEXT;
ALTER TABLE project_assignments ADD COLUMN priority_override BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN delivery_status VARCHAR(20)