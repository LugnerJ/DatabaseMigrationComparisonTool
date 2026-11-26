DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS report_viewer;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    account_status VARCHAR(20) DEFAULT 'active',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    is_admin BOOLEAN DEFAULT FALSE
);

CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department VARCHAR(100),
    bio TEXT,
    phone_number VARCHAR(20),
    office_location VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    project_code VARCHAR(50) UNIQUE,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE,
    created_by INTEGER REFERENCES system_users(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    assigned_to INTEGER REFERENCES system_users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'todo',
    complexity_score INTEGER DEFAULT 0
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES system_users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;

ALTER TABLE system_users ADD COLUMN IF NOT EXISTS internal_code VARCHAR(10);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS theme_preference VARCHAR(20);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS notification_enabled BOOLEAN;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS timezone_offset INTERVAL;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS bio_metadata TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS avatar_url VARCHAR(500);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS login_attempts INTEGER DEFAULT 0;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS security_question TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS security_answer TEXT;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS manager_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS objective_statement TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS resource_allocation_percentage INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS public_access_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS classification_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archived_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS version_number INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS compliance_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS estimated_hours_total INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_assessment_level INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS quality_audit_status VARCHAR(50);

ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS estimated_effort_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blocker_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS tags_list VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS reviewer_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS resolution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS automated_test_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS deployment_target VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS severity_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS verification_timestamp TIMESTAMP WITH TIME ZONE;

ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_pinned BOOLEAN;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reaction_count INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS attachment_reference_id INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS visibility_scope VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS thread_id INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS original_author_id INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_system_generated BOOLEAN;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS encrypted_comment_key VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS read_by_count INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS sentiment_score NUMERIC(5,2);

ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS access_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS expiration_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS is_primary_assignment BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS approval_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS approved_by_user_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS internal_reference_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS hourly_rate_override NUMERIC(15,2);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS contract_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS department_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS shift_identifier VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS cost_center_id INTEGER;