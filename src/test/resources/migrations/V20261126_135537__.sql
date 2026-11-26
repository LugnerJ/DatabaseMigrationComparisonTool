DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS project_viewer;

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department VARCHAR(100),
    phone_number VARCHAR(20),
    address_line_1 TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20),
    FOREIGN KEY (user_id) REFERENCES system_users(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (manager_id) REFERENCES system_users(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INTEGER,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (assigned_to) REFERENCES system_users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    comment_text TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (task_id) REFERENCES project_tasks(task_id),
    FOREIGN KEY (user_id) REFERENCES system_users(user_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role_description TEXT,
    assigned_on TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (user_id) REFERENCES system_users(user_id)
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO project_viewer;

ALTER TABLE system_users ADD COLUMN temporary_access_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN description_metadata TEXT;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN status_update VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE system_users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER DEFAULT 100;
ALTER TABLE users_profiles ADD COLUMN hire_date DATE;
ALTER TABLE system_users ADD COLUMN authentication_method VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE users_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE system_users ADD COLUMN password_reset_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE users_profiles ADD COLUMN bio TEXT;
ALTER TABLE system_users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN risk_rating INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_assignments ADD COLUMN performance_score INTEGER;
ALTER TABLE users_profiles ADD COLUMN workspace_location VARCHAR(100);
ALTER TABLE system_users ADD COLUMN security_question_id INTEGER;
ALTER TABLE projects ADD COLUMN archival_date DATE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN approval_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE system_users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN revenue_projection NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN workflow_stage VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN original_comment_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE users_profiles ADD COLUMN skills_list TEXT;
ALTER TABLE system_users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN education_level VARCHAR(50);
ALTER TABLE system_users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN contract_number VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN birth_date DATE;
ALTER TABLE system_users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE project_tasks ADD COLUMN external_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN system_log_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN daily_rate NUMERIC(10, 2);
ALTER TABLE users_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE system_users ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN currency VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_type VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN reaction_emojis TEXT;
ALTER TABLE project_assignments ADD COLUMN billing_cycle VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN availability_status VARCHAR(50);
ALTER TABLE system_users ADD COLUMN api_key_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN encryption_key_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN manager_approval_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_profiles ADD COLUMN certification_list TEXT;
ALTER TABLE system_users ADD COLUMN role_code VARCHAR(20) DEFAULT 'USER'