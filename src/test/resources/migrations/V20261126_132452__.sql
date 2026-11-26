DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS application_viewer;
CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    internal_rating INTEGER DEFAULT 0
);
CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    bio TEXT,
    avatar_url VARCHAR(500),
    department VARCHAR(100),
    location_city VARCHAR(100),
    job_title VARCHAR(100),
    social_handle VARCHAR(100),
    years_experience INTEGER,
    work_phone VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    description TEXT,
    manager_id INTEGER REFERENCES system_users(user_id),
    created_by VARCHAR(100)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE,
    assigned_hours INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES system_users(user_id),
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    estimated_points INTEGER,
    task_type VARCHAR(50),
    difficulty_level VARCHAR(20)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    comment_text TEXT,
    comment_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT TRUE,
    edit_count INTEGER DEFAULT 0
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    member_id INTEGER REFERENCES project_members(membership_id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    hours_logged NUMERIC(5, 2),
    is_verified BOOLEAN DEFAULT FALSE,
    verification_date TIMESTAMP,
    note VARCHAR(255),
    system_log_reference VARCHAR(100)
);
INSERT INTO system_users (username, email) VALUES ('admin_root', 'admin@example.com');
INSERT INTO projects (project_name, start_date, budget, manager_id) VALUES ('Alpha System', '2023-01-01', 50000.00, 1);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO application_viewer;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_viewer;
ALTER TABLE system_users ADD COLUMN middle_name VARCHAR(255);
ALTER TABLE system_users ADD COLUMN country_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN internal_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN phase_id INTEGER;
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(100);
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE system_users ADD COLUMN salt VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN completion_percentage NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN deleted_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE system_users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE users_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN task_status_history VARCHAR(500);
ALTER TABLE system_users ADD COLUMN organization_unit VARCHAR(100);
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN contract_expiry DATE;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN approval_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE system_users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN flagged_for_review BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate_override NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN remote_work_status BOOLEAN DEFAULT TRUE;
ALTER TABLE system_users ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE projects ADD COLUMN cloud_region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN billing_category VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN personal_web_site VARCHAR(255)