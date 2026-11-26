DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    bio TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    failed_attempts INTEGER DEFAULT 0,
    account_locked BOOLEAN DEFAULT FALSE,
    theme_preference VARCHAR(50) DEFAULT 'light',
    notification_enabled BOOLEAN DEFAULT TRUE,
    profile_picture_url VARCHAR(500),
    timezone VARCHAR(100) DEFAULT 'UTC',
    preferred_language VARCHAR(10) DEFAULT 'en'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES user_profiles(user_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planning',
    priority INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    repository_url VARCHAR(500),
    documentation_url VARCHAR(500),
    jira_link VARCHAR(500),
    slack_channel VARCHAR(255),
    client_contact VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    hourly_rate NUMERIC(10, 2),
    vacation_days_allocated INTEGER DEFAULT 0,
    has_admin_access BOOLEAN DEFAULT FALSE,
    remote_worker BOOLEAN DEFAULT TRUE,
    contract_start DATE,
    contract_end DATE,
    performance_score INTEGER,
    emergency_contact VARCHAR(255)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50) DEFAULT 'todo',
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP,
    is_blocked BOOLEAN DEFAULT FALSE,
    blocked_reason TEXT,
    dependency_task_id INTEGER,
    severity VARCHAR(50),
    labels TEXT,
    attachment_path VARCHAR(500),
    reviewer_id INTEGER REFERENCES user_profiles(user_id),
    is_approved BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON user_profiles TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN birth_date DATE;
ALTER TABLE user_profiles ADD COLUMN social_security_hash VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN security_question_1 VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN security_answer_1 VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN preferred_color_hex VARCHAR(7);
ALTER TABLE user_profiles ADD COLUMN bio_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN remote_vpn_enabled BOOLEAN DEFAULT FALSE;

ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN sector VARCHAR(100);
ALTER TABLE projects ADD COLUMN external_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archived_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN devops_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);

ALTER TABLE project_tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN git_branch_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN commit_hash VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN test_coverage_percentage NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN bugs_found INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN code_review_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN last_deploy_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN environment_target VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;

INSERT INTO user_profiles (username, email) VALUES ('admin_user', 'admin@company.com');
INSERT INTO projects (project_name, status) VALUES ('Migration Alpha', 'in-progress');
INSERT INTO project_tasks (task_name, status) VALUES ('Setup Database', 'done');