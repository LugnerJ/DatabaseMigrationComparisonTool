DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    preferences TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'active'
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 0,
    estimated_hours INTEGER,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_user_id INTEGER REFERENCES users(id)
);
CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES users(id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_attachments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    file_path VARCHAR(500),
    uploaded_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    file_size_bytes BIGINT
);
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_app;
GRANT SELECT, INSERT ON task_comments TO service_app;
GRANT SELECT, INSERT ON task_attachments TO service_app;
INSERT INTO users (username, email, full_name, preferences) VALUES ('admin', 'admin@sys.local', 'System Administrator', 'theme: dark');
INSERT INTO projects (name, description, owner_id, budget) VALUES ('Migration Project', 'Database schema migration', 1, 5000.00);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Initial Schema Design', 10, 40);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial migration setup complete.');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE task_attachments ADD COLUMN mime_type VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN flag_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE users ADD COLUMN profile_summary TEXT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE tasks ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ADD COLUMN theme_color VARCHAR(20);
ALTER TABLE tasks ADD COLUMN tag_list TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE task_attachments ADD COLUMN creator_id INTEGER;
ALTER TABLE tasks ADD COLUMN time_spent INTEGER;
ALTER TABLE projects ADD COLUMN location_region VARCHAR(100);
ALTER TABLE users ADD COLUMN region_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reaction_data TEXT;
ALTER TABLE tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE projects ADD COLUMN approval_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN timezone_offset VARCHAR(10);
ALTER TABLE tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE tasks ADD COLUMN archived_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(255);
ALTER TABLE task_attachments ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE projects ADD COLUMN audit_log_id INTEGER;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN quality_rating INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN status_history TEXT;
ALTER TABLE users ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE projects ADD COLUMN legal_terms_accepted BOOLEAN;
ALTER TABLE tasks ADD COLUMN external_id VARCHAR(100);
ALTER TABLE users ADD COLUMN marketing_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN internal_note TEXT;
ALTER TABLE projects ADD COLUMN contact_person VARCHAR(255);
ALTER TABLE tasks ADD COLUMN blocked_reason TEXT;
ALTER TABLE users ADD COLUMN subscription_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN resource_group_id INTEGER;
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE users ADD COLUMN referral_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN impact_analysis TEXT;
ALTER TABLE projects ADD COLUMN growth_metric_target NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN effort_estimate_low INTEGER;
ALTER TABLE users ADD COLUMN session_timeout_mins INTEGER;
ALTER TABLE tasks ADD COLUMN effort_estimate_high INTEGER;
ALTER TABLE projects ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE tasks ADD COLUMN color_label VARCHAR(20);
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN related_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN sla_level VARCHAR(50);
ALTER TABLE tasks ADD COLUMN validation_rules TEXT;
ALTER TABLE users ADD COLUMN recovery_token VARCHAR(255);
ALTER TABLE tasks ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN infrastructure_cost_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN archival_policy VARCHAR(50)