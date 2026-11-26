DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS service_admin;
DROP ROLE IF EXISTS app_user;

CREATE ROLE service_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    bio TEXT,
    preferences_data TEXT,
    login_count INT DEFAULT 0,
    failed_attempts INT DEFAULT 0,
    security_level INT DEFAULT 1,
    department VARCHAR(50),
    office_location VARCHAR(100),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    is_public BOOLEAN DEFAULT FALSE,
    owner_id INT REFERENCES users_profiles(user_id),
    status VARCHAR(20) DEFAULT 'planned',
    priority INT DEFAULT 1,
    tags TEXT[],
    git_repository_url TEXT,
    wiki_url TEXT,
    documentation_path TEXT,
    archived_at TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_profiles(user_id),
    role_name VARCHAR(50) DEFAULT 'contributor',
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    can_edit BOOLEAN DEFAULT TRUE,
    can_delete BOOLEAN DEFAULT FALSE,
    hours_allocated INT DEFAULT 0,
    notes TEXT,
    is_manager BOOLEAN DEFAULT FALSE,
    is_reviewer BOOLEAN DEFAULT FALSE,
    last_review_date TIMESTAMP,
    review_score INT,
    status_flag VARCHAR(10) DEFAULT 'active'
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users_profiles(user_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP,
    completed_at TIMESTAMP,
    estimated_hours INT,
    actual_hours INT,
    task_priority INT DEFAULT 3,
    status VARCHAR(20) DEFAULT 'todo',
    is_blocked BOOLEAN DEFAULT FALSE,
    blocker_reason TEXT,
    dependencies INT[],
    milestone_name VARCHAR(100),
    created_by INT,
    updated_at TIMESTAMP,
    version_number INT DEFAULT 1,
    is_internal BOOLEAN DEFAULT TRUE,
    category VARCHAR(50)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS language_pref VARCHAR(10);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS category_id INT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS company_division VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS cost_center VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS effort_estimate INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_score INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS quality_gate_status VARCHAR(20);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS assignment_type VARCHAR(20);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS contract_id VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS timezone VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS avatar_url TEXT;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS bio_metadata TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_level INT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sprint_number INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS story_points INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS acceptance_criteria TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS testing_framework VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS deployment_environment VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS internal_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS performance_rating INT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS training_completed BOOLEAN;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS security_token_expiry TIMESTAMP;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS password_reset_token VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS session_id VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS budget_currency VARCHAR(5);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS funding_source VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS work_item_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS parent_task_id INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS recurrence_rule TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS is_urgent BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS label_color VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS custom_field_one TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS custom_field_two TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS custom_field_three TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS custom_field_four TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS custom_field_five TEXT