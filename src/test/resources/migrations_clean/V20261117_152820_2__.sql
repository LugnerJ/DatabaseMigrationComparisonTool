DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    profile_bio TEXT,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'open',
    is_archived BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(200) NOT NULL,
    details TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_comments (
    comment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assignment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_comments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_admin;

GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_user;
GRANT SELECT ON users TO app_user;

ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE users ADD COLUMN country VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(150);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE tasks ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE project_comments ADD COLUMN visibility VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN priority_override BOOLEAN;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE users ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN impact_score INTEGER;
ALTER TABLE projects ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN last_reviewed_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN block_reason TEXT;
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN geo_region VARCHAR(100);
ALTER TABLE tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE tasks ADD COLUMN quality_gate_id INTEGER;
ALTER TABLE tasks ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_comments ADD COLUMN sentiment_score INTEGER;
ALTER TABLE project_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_assignments ADD COLUMN task_load_factor INTEGER;
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE users ADD COLUMN linkedin_url TEXT;
ALTER TABLE users ADD COLUMN twitter_handle VARCHAR(50);
ALTER TABLE users ADD COLUMN profile_picture_path TEXT;
ALTER TABLE users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN registration_source VARCHAR(50);
ALTER TABLE projects ADD COLUMN primary_technology VARCHAR(50);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN infrastructure_cost NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN hardware_required BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN software_required BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN dependency_graph TEXT;
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE project_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_comments ADD COLUMN upvotes INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN status_code INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN risk_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN mentor_id INTEGER;
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE users ADD COLUMN skill_set TEXT;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN regulatory_compliance VARCHAR(200);
ALTER TABLE tasks ADD COLUMN ticket_reference VARCHAR(50);
ALTER TABLE tasks ADD COLUMN story_points INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_comments ADD COLUMN reply_to_comment_id INTEGER;
ALTER TABLE project_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_deadline TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN task_dependency_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE users ADD COLUMN last_updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN account_locked_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN team_size_estimate INTEGER;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE projects ADD COLUMN exit_criteria TEXT;
ALTER TABLE tasks ADD COLUMN validation_rules TEXT;
ALTER TABLE tasks ADD COLUMN owner_team_id INTEGER;
ALTER TABLE tasks ADD COLUMN peer_review_status VARCHAR(20);
ALTER TABLE project_comments ADD COLUMN edit_history TEXT;
ALTER TABLE project_comments ADD COLUMN formatting_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN utilization_rate INTEGER;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN overtime_approved BOOLEAN DEFAULT FALSE;