DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_manager;
DROP USER IF EXISTS app_user_reporter;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    budget NUMERIC(15, 2)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    priority INTEGER DEFAULT 1,
    progress INTEGER DEFAULT 0
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_user_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_profiles TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO app_user_manager;

GRANT SELECT ON TABLE users TO app_user_reporter;
GRANT SELECT ON TABLE user_profiles TO app_user_reporter;
GRANT SELECT ON TABLE projects TO app_user_reporter;
GRANT SELECT ON TABLE project_members TO app_user_reporter;
GRANT SELECT ON TABLE project_tasks TO app_user_reporter;
GRANT SELECT ON TABLE project_assignments TO app_user_reporter;

INSERT INTO users (username, email) VALUES ('admin', 'admin@system.local');
INSERT INTO projects (name, description, budget) VALUES ('Migration Project', 'Database schema migration', 50000.00);

ALTER TABLE users ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE user_profiles ADD COLUMN address TEXT;
ALTER TABLE project_members ADD COLUMN permission_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN note TEXT;
ALTER TABLE users ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_spent INTEGER;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE project_members ADD COLUMN department_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN reviewer_id INTEGER;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_members ADD COLUMN salary_impact NUMERIC(12,2);
ALTER TABLE project_assignments ADD COLUMN quality_rating INTEGER;
ALTER TABLE users ADD COLUMN onboarding_date DATE;
ALTER TABLE projects ADD COLUMN audit_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN access_key VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN task_milestone VARCHAR(100);
ALTER TABLE users ADD COLUMN session_timeout INTEGER;
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blockers VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN github_url VARCHAR(255);
ALTER TABLE project_members ADD COLUMN remote_access BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE users ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN archived_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN validation_code VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE project_members ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN owner_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN environment VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE project_members ADD COLUMN performance_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN sub_task_count INTEGER;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN jira_ticket_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE project_members ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN review_status VARCHAR(20);