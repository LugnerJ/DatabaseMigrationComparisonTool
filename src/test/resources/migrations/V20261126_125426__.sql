DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS service_account_dev;
DROP USER IF EXISTS read_only_analyst;

CREATE USER service_account_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    user_role VARCHAR(50),
    department VARCHAR(100),
    office_location VARCHAR(100),
    phone_number VARCHAR(20),
    bio TEXT,
    timezone VARCHAR(50),
    language_pref VARCHAR(10)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    manager_id INT REFERENCES users_profiles(user_id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    priority INT,
    description TEXT,
    tags TEXT[],
    is_public BOOLEAN DEFAULT FALSE,
    client_name VARCHAR(200),
    contract_number VARCHAR(100)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INT REFERENCES users_profiles(user_id),
    due_date TIMESTAMP,
    status VARCHAR(50),
    estimated_hours INT,
    actual_hours INT,
    severity VARCHAR(20),
    task_type VARCHAR(50),
    created_by INT REFERENCES users_profiles(user_id),
    updated_at TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    author_id INT REFERENCES users_profiles(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT TRUE,
    reply_to_id INT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_profiles(user_id),
    role_description VARCHAR(100),
    assigned_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    weekly_hours_allocation INT
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_analyst;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_account_dev;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_account_dev;

INSERT INTO users_profiles (username, email, user_role, department) VALUES ('admin_user', 'admin@corp.com', 'ADMIN', 'IT');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Alpha', 50000.00, 'PLANNING');
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Initial Setup', 'OPEN', 10);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Database Schema Migration', 'IN_PROGRESS', 40);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Security Audit', 'TODO', 20);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Documentation', 'TODO', 5);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Performance Tuning', 'TODO', 15);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('User Acceptance Test', 'TODO', 10);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Deploy Production', 'TODO', 5);
INSERT INTO task_comments (comment_text) VALUES ('Starting initial phase');
INSERT INTO task_comments (comment_text) VALUES ('Review pending');
INSERT INTO task_comments (comment_text) VALUES ('Infrastructure ready');
INSERT INTO task_comments (comment_text) VALUES ('Waiting for approval');
INSERT INTO task_comments (comment_text) VALUES ('Bug found in module A');
INSERT INTO task_comments (comment_text) VALUES ('Fixed module A');
INSERT INTO task_comments (comment_text) VALUES ('Verified by QA');
INSERT INTO task_comments (comment_text) VALUES ('Final check complete');
INSERT INTO task_comments (comment_text) VALUES ('Moving to production');
INSERT INTO task_comments (comment_text) VALUES ('Deployment successful');

ALTER TABLE users_profiles ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN sso_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocker_id INT;
ALTER TABLE tasks ADD COLUMN labels VARCHAR(50)[];
ALTER TABLE project_assignments ADD COLUMN engagement_type VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN avatar_url TEXT;
ALTER TABLE projects ADD COLUMN owner_team VARCHAR(100);
ALTER TABLE tasks ADD COLUMN complexity_level INT;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE users_profiles ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE projects ADD COLUMN risk_score INT;
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN billing_code VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE users_profiles ADD COLUMN login_attempts INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN audit_trail_ref VARCHAR(100);
ALTER TABLE tasks ADD COLUMN dependencies VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN project_access_level INT;
ALTER TABLE task_comments ADD COLUMN thread_root_id INT;
ALTER TABLE users_profiles ADD COLUMN mfa_secret VARCHAR(256);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN sprint_id INT;
ALTER TABLE project_assignments ADD COLUMN onboarding_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN visibility_group VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN preferred_theme VARCHAR(20);
ALTER TABLE projects ADD COLUMN external_link TEXT;
ALTER TABLE tasks ADD COLUMN board_column_id INT;
ALTER TABLE project_assignments ADD COLUMN exit_reason TEXT;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3,2);
ALTER TABLE users_profiles ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN story_points INT;
ALTER TABLE project_assignments ADD COLUMN access_expiry TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN is_system_generated BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE project_assignments ADD COLUMN hours_logged INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN steering_committee VARCHAR(255);
ALTER TABLE tasks ADD COLUMN qa_owner_id INT;
ALTER TABLE project_assignments ADD COLUMN manager_approval_date TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN metadata_json TEXT;
ALTER TABLE users_profiles ADD COLUMN license_key VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN sprint_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN performance_rating INT;
ALTER TABLE task_comments ADD COLUMN thread_depth INT DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN work_anniversary DATE;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dev_estimate INT;
ALTER TABLE project_assignments ADD COLUMN department_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN ip_origin VARCHAR(45);
ALTER TABLE users_profiles ADD COLUMN secondary_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_notes TEXT;
ALTER TABLE tasks ADD COLUMN qa_estimate INT;
ALTER TABLE project_assignments ADD COLUMN security_clearance_level INT;
ALTER TABLE task_comments ADD COLUMN encryption_version VARCHAR(10);