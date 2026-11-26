DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_editor;

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    account_status VARCHAR(50) DEFAULT 'active',
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITHOUT TIME ZONE,
    is_admin BOOLEAN DEFAULT FALSE,
    failed_attempts INTEGER DEFAULT 0,
    department VARCHAR(100),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    office_location VARCHAR(100),
    preferred_language VARCHAR(10),
    timezone VARCHAR(50),
    avatar_url VARCHAR(500)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority VARCHAR(20),
    completion_percentage INTEGER DEFAULT 0,
    is_public BOOLEAN DEFAULT TRUE,
    category VARCHAR(100),
    tags TEXT[],
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE,
    permission_level INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP WITHOUT TIME ZONE,
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    dependency_task_id INTEGER,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    modified_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users_profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO project_manager;

GRANT SELECT, UPDATE ON TABLE users_profiles TO project_editor;
GRANT SELECT, UPDATE ON TABLE projects TO project_editor;
GRANT SELECT ON TABLE project_members TO project_editor;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO project_editor;

INSERT INTO users_profiles (username, email, department) VALUES ('admin_user', 'admin@corp.com', 'IT');
INSERT INTO projects (name, description, status) VALUES ('Migration Alpha', 'Initial database setup', 'In Progress');

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN audit_log_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN archive_path VARCHAR(255);
ALTER TABLE projects ADD COLUMN secondary_contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN encryption_key_ref VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN manager_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN security_clearance_level INTEGER DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN notification_preferences TEXT;
ALTER TABLE users_profiles ADD COLUMN session_timeout_mins INTEGER DEFAULT 30;
ALTER TABLE users_profiles ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;

COMMENT ON TABLE users_profiles IS 'Central storage for all application users';
COMMENT ON COLUMN users_profiles.email IS 'Primary contact email for the user';
COMMENT ON TABLE projects IS 'Main tracking table for company projects';
COMMENT ON TABLE project_tasks IS 'Granular tasks associated with specific projects';

INSERT INTO projects (name, description) VALUES ('System Integration', 'Connecting internal APIs');
INSERT INTO projects (name, description) VALUES ('Cloud Migration', 'Moving local assets to cloud');
INSERT INTO projects (name, description) VALUES ('Security Audit', 'Reviewing compliance standards');

UPDATE users_profiles SET account_status = 'verified' WHERE username = 'admin_user';
UPDATE projects SET status = 'Completed' WHERE name = 'Migration Alpha';

ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN last_accessed TIMESTAMP WITHOUT TIME ZONE;
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2);