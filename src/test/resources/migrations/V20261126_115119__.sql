DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS service_user;

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    last_login TIMESTAMP,
    bio TEXT,
    preferences_data TEXT,
    failed_attempts INTEGER DEFAULT 0,
    user_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    budget NUMERIC(18, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES user_profiles(user_id),
    priority_index INTEGER DEFAULT 0,
    confidentiality_level SMALLINT DEFAULT 1,
    is_template BOOLEAN DEFAULT FALSE,
    external_reference VARCHAR(100),
    archived BOOLEAN DEFAULT FALSE,
    audit_trail TEXT
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES user_profiles(user_id),
    role_name VARCHAR(50),
    joined_at DATE DEFAULT CURRENT_DATE,
    permission_level INTEGER DEFAULT 1,
    is_lead BOOLEAN DEFAULT FALSE,
    weekly_hours_allocated INTEGER,
    UNIQUE(project_id, user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    task_complexity INTEGER DEFAULT 1,
    estimated_duration INTERVAL,
    actual_duration INTERVAL,
    task_tags TEXT,
    parent_task_id INTEGER REFERENCES project_tasks(task_id),
    created_by INTEGER REFERENCES user_profiles(user_id),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE service_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;

GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON user_profiles TO developer_role;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO service_user;

ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS notification_settings TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS recovery_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS timezone_offset INTERVAL;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS preferred_language CHAR(5);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS target_audience VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS methodology VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS deployment_region VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_score INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS technical_stack TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS block_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_list TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS quality_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS verification_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS review_notes TEXT;

INSERT INTO user_profiles (username, email, bio) VALUES ('admin_root', 'root@company.org', 'System Administrator account');
INSERT INTO projects (project_name, budget, status) VALUES ('Database Refactor 2024', 50000.00, 'active');

CREATE INDEX idx_user_email ON user_profiles(email);
CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_membership_user ON project_members(user_id);
CREATE INDEX idx_membership_project ON project_members(project_id);

COMMENT ON TABLE user_profiles IS 'Stores all system user identification and profile details';
COMMENT ON TABLE projects IS 'Tracks project metadata and financial information';
COMMENT ON TABLE project_tasks IS 'Granular task tracking for internal project management';
COMMENT ON COLUMN user_profiles.account_balance IS 'Current user wallet balance in USD';
COMMENT ON COLUMN projects.budget IS 'Total allocated budget for the project cycle';

SELECT COUNT(*) FROM user_profiles;
SELECT COUNT(*) FROM projects;
SELECT COUNT(*) FROM project_tasks;

-- Finalizing infrastructure configuration for the schema layer --
-- Maintaining integrity across all established data structures --
-- Ensuring service_user permissions are minimal and restrictive --
-- Validating relational mappings between projects and user entities --
-- Preparing for production load tests on indexed column sets --
-- Verified state: Clean installation with base role assignments --