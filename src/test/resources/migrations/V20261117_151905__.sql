DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS system_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS system_projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_worker;
DROP USER IF EXISTS reporting_analyst;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'active',
    last_login_date TIMESTAMP,
    login_attempt_count INTEGER DEFAULT 0,
    password_hash VARCHAR(512) NOT NULL
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio_text TEXT,
    date_of_birth DATE,
    phone_number VARCHAR(20),
    profile_picture_url TEXT,
    preferred_language VARCHAR(10),
    timezone VARCHAR(50)
);

CREATE TABLE system_projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    owner_user_id INTEGER REFERENCES system_users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES system_projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_name VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE system_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES system_projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    priority_level INTEGER,
    assigned_to_user_id INTEGER REFERENCES system_users(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(5, 1)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES system_tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES system_tasks(task_id),
    project_id INTEGER REFERENCES system_projects(project_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_worker WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON system_users TO application_worker;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO application_worker;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_projects TO application_worker;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_worker;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_tasks TO application_worker;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_worker;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_worker;

GRANT SELECT ON system_users TO reporting_analyst;
GRANT SELECT ON user_profiles TO reporting_analyst;
GRANT SELECT ON system_projects TO reporting_analyst;
GRANT SELECT ON project_members TO reporting_analyst;
GRANT SELECT ON system_tasks TO reporting_analyst;
GRANT SELECT ON task_comments TO reporting_analyst;
GRANT SELECT ON project_assignments TO reporting_analyst;

ALTER TABLE system_users ADD COLUMN IF NOT EXISTS internal_code VARCHAR(50);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS remote_id VARCHAR(100);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS security_clearance INTEGER;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS social_handle VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS mailing_address TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS emergency_contact_name VARCHAR(100);
ALTER TABLE system_projects ADD COLUMN IF NOT EXISTS risk_factor INTEGER;
ALTER TABLE system_projects ADD COLUMN IF NOT EXISTS priority_score INTEGER;
ALTER TABLE system_projects ADD COLUMN IF NOT EXISTS kpi_target_value NUMERIC(10, 2);
ALTER TABLE system_tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER;
ALTER TABLE system_tasks ADD COLUMN IF NOT EXISTS milestone_name VARCHAR(100);
ALTER TABLE system_tasks ADD COLUMN IF NOT EXISTS progress_percentage INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_internal_note BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reference_url VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS efficiency_rating NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS override_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS last_audit_date TIMESTAMP;