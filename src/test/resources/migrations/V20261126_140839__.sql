DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users_auth;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    hashed_password VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    login_attempts INT DEFAULT 0,
    security_level INT DEFAULT 1,
    department_code VARCHAR(10)
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT UNIQUE REFERENCES users_auth(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email_address VARCHAR(255),
    phone_number VARCHAR(20),
    office_location VARCHAR(50),
    employment_date DATE,
    years_of_experience INT,
    preferred_language VARCHAR(5),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget_allocated NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level INT,
    status_code VARCHAR(20),
    owner_id INT REFERENCES users_auth(user_id),
    description TEXT,
    confidentiality_level INT,
    tags VARCHAR(500)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_title VARCHAR(255),
    assigned_to INT REFERENCES users_auth(user_id),
    due_date TIMESTAMP,
    progress_percentage INT DEFAULT 0,
    is_milestone BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    complexity_score INT,
    dependency_task_id INT
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    user_id INT REFERENCES users_auth(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT TRUE,
    attachment_ref VARCHAR(255)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_auth(user_id),
    role_description VARCHAR(100),
    assignment_start_date DATE,
    assignment_end_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    allocation_percentage INT,
    reporting_manager_id INT REFERENCES users_auth(user_id)
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

ALTER TABLE users_auth ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE users_auth ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE users_auth ADD COLUMN preferred_theme VARCHAR(20);
ALTER TABLE users_auth ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users_auth ADD COLUMN session_timeout_seconds INT;
ALTER TABLE user_profiles ADD COLUMN bio_text TEXT;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN skill_set TEXT;
ALTER TABLE user_profiles ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN review_cycle_days INT;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE projects ADD COLUMN risk_rating INT;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN escalation_path VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN quality_gate_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN verification_signature VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN edit_count INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN last_edited_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN system_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN thread_id INT;
ALTER TABLE project_assignments ADD COLUMN override_hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN performance_rating INT;
ALTER TABLE project_assignments ADD COLUMN leave_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN supervisor_notes TEXT;

INSERT INTO users_auth (username, hashed_password) VALUES ('admin_sys', 'iAmAHighlySecure!Password!1');
INSERT INTO projects (project_name, budget_allocated) VALUES ('Migration Alpha', 15000.00);
INSERT INTO project_tasks (task_title, progress_percentage) VALUES ('Initialize Schema', 100);
INSERT INTO user_profiles (first_name, last_name) VALUES ('System', 'Admin');
INSERT INTO task_comments (comment_text) VALUES ('Initial migration setup complete');
INSERT INTO project_assignments (role_description) VALUES ('Lead Architect');