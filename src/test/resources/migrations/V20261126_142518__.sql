DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    profile_bio TEXT,
    login_count INTEGER DEFAULT 0,
    last_login TIMESTAMP,
    user_settings_theme VARCHAR(20) DEFAULT 'light',
    notification_enabled BOOLEAN DEFAULT TRUE,
    account_type VARCHAR(20) DEFAULT 'standard',
    preferred_language VARCHAR(5) DEFAULT 'en',
    timezone VARCHAR(50) DEFAULT 'UTC',
    user_reputation INTEGER DEFAULT 0,
    verification_code VARCHAR(10),
    is_verified BOOLEAN DEFAULT FALSE,
    password_hash VARCHAR(255) NOT NULL
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planning',
    priority_level INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    tags TEXT[],
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    version_number INTEGER DEFAULT 1,
    category VARCHAR(50),
    department VARCHAR(50)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(30),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    difficulty_score INTEGER DEFAULT 0,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    milestone_name VARCHAR(100),
    dependency_task_id INTEGER,
    priority VARCHAR(20),
    attachment_path VARCHAR(500),
    audit_log TEXT
);

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO app_user;

INSERT INTO users (username, email, password_hash) VALUES ('admin_user', 'admin@corp.com', 'hashed_pass_001');
INSERT INTO users (username, email, password_hash) VALUES ('dev_user', 'dev@corp.com', 'hashed_pass_002');
INSERT INTO users (username, email, password_hash) VALUES ('qa_user', 'qa@corp.com', 'hashed_pass_003');
INSERT INTO users (username, email, password_hash) VALUES ('manager_user', 'manager@corp.com', 'hashed_pass_004');

INSERT INTO projects (owner_id, title, description, budget) VALUES (1, 'Alpha Project', 'Core architecture migration', 50000.00);
INSERT INTO projects (owner_id, title, description, budget) VALUES (1, 'Beta Project', 'Frontend redesign', 25000.00);

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'QA Tester');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 4, 'Project Manager');

INSERT INTO project_tasks (project_id, assigned_user_id, title, deadline) VALUES (1, 2, 'Setup DB schema', '2025-01-01 12:00:00');
INSERT INTO project_tasks (project_id, assigned_user_id, title, deadline) VALUES (1, 3, 'Run integration tests', '2025-01-05 18:00:00');
INSERT INTO project_tasks (project_id, assigned_user_id, title, deadline) VALUES (2, 4, 'Finalize UI wireframes', '2025-02-01 09:00:00');

ALTER TABLE users ALTER COLUMN username SET DATA TYPE VARCHAR(100);
ALTER TABLE users ALTER COLUMN email SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN title SET DATA TYPE VARCHAR(250);
ALTER TABLE project_tasks ALTER COLUMN title SET DATA TYPE VARCHAR(300);
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'draft';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 'medium';
ALTER TABLE users ALTER COLUMN user_reputation SET DEFAULT 100;
ALTER TABLE users ALTER COLUMN login_count SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN version_number SET DEFAULT 1;
ALTER TABLE project_members ALTER COLUMN access_level SET DEFAULT 2;
ALTER TABLE project_tasks ALTER COLUMN difficulty_score SET DEFAULT 5;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE project_tasks ADD COLUMN labels TEXT[];
ALTER TABLE projects ADD COLUMN source_repository VARCHAR(255);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE projects ADD COLUMN team_name VARCHAR(100);
ALTER TABLE users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE projects ADD COLUMN meeting_link VARCHAR(500);
ALTER TABLE users ADD COLUMN subscription_end_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN referral_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE projects ADD COLUMN encryption_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN email_verified_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN migration_status VARCHAR(50);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sub_tasks_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE users ADD COLUMN registration_ip VARCHAR(45);
ALTER TABLE project_tasks ADD COLUMN external_ticket_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN maintenance_window VARCHAR(100);
ALTER TABLE users ADD COLUMN backup_email VARCHAR(150);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE users ADD COLUMN user_role_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN flagged_for_review BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE users ADD COLUMN temp_password_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN environment VARCHAR(20);
ALTER TABLE projects ADD COLUMN data_center_region VARCHAR(50);
ALTER TABLE users ADD COLUMN session_timeout_minutes INTEGER DEFAULT 30;
ALTER TABLE project_tasks ADD COLUMN deployment_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE users ADD COLUMN oauth_provider VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN license_key VARCHAR(100);
ALTER TABLE users ADD COLUMN organization_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN technical_debt_points INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN service_level_agreement VARCHAR(100);
ALTER TABLE users ADD COLUMN login_attempts_blocked_until TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN qa_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN uptime_tracking_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN developer_comments TEXT;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100)