DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_dependencies;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(500),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    department VARCHAR(100),
    phone_number VARCHAR(20),
    office_location VARCHAR(100),
    employment_status VARCHAR(50),
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    two_factor_enabled BOOLEAN DEFAULT FALSE,
    preferred_language VARCHAR(10) DEFAULT 'en'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    manager_id INTEGER REFERENCES users(user_id),
    priority INTEGER,
    tags VARCHAR(255),
    is_public BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0,
    repository_url VARCHAR(500),
    documentation_link VARCHAR(500),
    metadata_info TEXT
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    status VARCHAR(50),
    severity VARCHAR(20),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_by INTEGER REFERENCES users(user_id),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_billable BOOLEAN DEFAULT TRUE,
    category VARCHAR(100),
    milestone_id INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE,
    hourly_rate NUMERIC(10, 2),
    is_lead BOOLEAN DEFAULT FALSE,
    performance_rating INTEGER,
    notes TEXT,
    assignment_type VARCHAR(50),
    max_weekly_hours INTEGER,
    is_remote BOOLEAN DEFAULT FALSE,
    emergency_contact VARCHAR(255),
    security_clearance VARCHAR(50),
    contract_expiry DATE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE,
    attachment_path VARCHAR(500),
    visibility_scope VARCHAR(50),
    likes_count INTEGER DEFAULT 0,
    mentioned_users VARCHAR(255),
    ip_address VARCHAR(45),
    session_id VARCHAR(100),
    user_agent VARCHAR(500),
    is_flagged BOOLEAN DEFAULT FALSE,
    reply_to_comment_id INTEGER
);
CREATE TABLE task_dependencies (
    dependency_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    depends_on_task_id INTEGER REFERENCES tasks(task_id),
    dependency_type VARCHAR(50),
    lag_time_days INTEGER,
    is_hard_constraint BOOLEAN DEFAULT TRUE,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_verified TIMESTAMP,
    verified_by INTEGER REFERENCES users(user_id),
    is_active BOOLEAN DEFAULT TRUE,
    priority_override INTEGER,
    auto_trigger_enabled BOOLEAN DEFAULT FALSE,
    risk_factor FLOAT,
    documentation_ref VARCHAR(255)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_dependencies TO project_manager;
GRANT SELECT ON users TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
ALTER TABLE users ADD COLUMN social_security_hash VARCHAR(256);
ALTER TABLE users ADD COLUMN internal_notes TEXT;
ALTER TABLE users ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE users ADD COLUMN department_head_id INTEGER;
ALTER TABLE users ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN quality_score FLOAT;
ALTER TABLE projects ADD COLUMN environmental_impact_rating VARCHAR(20);
ALTER TABLE tasks ADD COLUMN bug_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN git_branch_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN environment_target VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN reaction_data TEXT;
ALTER TABLE task_comments ADD COLUMN sentiment_score FLOAT;
ALTER TABLE task_comments ADD COLUMN thread_depth INTEGER;
ALTER TABLE task_comments ADD COLUMN related_url VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN system_message BOOLEAN DEFAULT FALSE;
ALTER TABLE task_dependencies ADD COLUMN review_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_dependencies ADD COLUMN notification_group VARCHAR(100);
ALTER TABLE task_dependencies ADD COLUMN automated_action_script VARCHAR(500);
ALTER TABLE task_dependencies ADD COLUMN grace_period_days INTEGER;
ALTER TABLE task_dependencies ADD COLUMN validation_logic TEXT;