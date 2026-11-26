DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS service_manager;
DROP USER IF EXISTS read_only_analyst;

CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    account_status VARCHAR(50) DEFAULT 'active',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    is_locked BOOLEAN DEFAULT FALSE,
    preferences_theme VARCHAR(20) DEFAULT 'dark',
    bio TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users_profiles(id),
    project_name VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    is_public BOOLEAN DEFAULT TRUE,
    priority_level INTEGER DEFAULT 1,
    tags VARCHAR(100)[],
    internal_code VARCHAR(20) UNIQUE
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_profiles(id),
    role_type VARCHAR(50) NOT NULL,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    permission_level INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_user_id INTEGER REFERENCES users_profiles(id),
    task_title VARCHAR(1000) NOT NULL,
    task_description TEXT,
    estimated_hours INTEGER,
    status VARCHAR(50) DEFAULT 'todo',
    due_date TIMESTAMP WITH TIME ZONE,
    completion_percentage INTEGER DEFAULT 0,
    is_urgent BOOLEAN DEFAULT FALSE,
    dependency_task_id INTEGER
);

CREATE USER service_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users_profiles TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_manager;

GRANT SELECT ON users_profiles TO read_only_analyst;
GRANT SELECT ON projects TO read_only_analyst;
GRANT SELECT ON project_members TO read_only_analyst;
GRANT SELECT ON project_tasks TO read_only_analyst;

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN last_audit_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN encryption_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN maintenance_window_day VARCHAR(20);
ALTER TABLE projects ADD COLUMN auto_backup_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN resource_group VARCHAR(100);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN support_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE projects ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN audit_trail_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN custom_metadata_json TEXT;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN created_by_service VARCHAR(100);
ALTER TABLE projects ADD COLUMN modified_by_service VARCHAR(100);
ALTER TABLE projects ADD COLUMN approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN geo_fencing_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_gate_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sprint_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_start_date DATE;
ALTER TABLE project_tasks ADD COLUMN actual_end_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN feedback_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN password_expires_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_profiles ADD COLUMN temp_access_code VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE users_profiles ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN city VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN country_code VARCHAR(5);
ALTER TABLE users_profiles ADD COLUMN timezone VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN language_preference VARCHAR(10);