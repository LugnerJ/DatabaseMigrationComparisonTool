DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS project_manager_app;
DROP USER IF EXISTS read_only_viewer;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    user_role VARCHAR(50) DEFAULT 'user'
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    avatar_url VARCHAR(500),
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20),
    FOREIGN KEY (user_id) REFERENCES system_users(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    owner_id INTEGER REFERENCES system_users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES system_users(user_id),
    due_date TIMESTAMP,
    status VARCHAR(50) DEFAULT 'todo',
    estimated_hours INTEGER,
    actual_hours INTEGER,
    progress_percentage INTEGER DEFAULT 0
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON system_users TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_app;

GRANT SELECT ON system_users TO read_only_viewer;
GRANT SELECT ON user_profiles TO read_only_viewer;
GRANT SELECT ON projects TO read_only_viewer;
GRANT SELECT ON project_members TO read_only_viewer;
GRANT SELECT ON project_tasks TO read_only_viewer;
GRANT SELECT ON task_comments TO read_only_viewer;
GRANT SELECT ON project_assignments TO read_only_viewer;

INSERT INTO system_users (username, email, user_role) VALUES ('admin_user', 'admin@corp.com', 'admin');
INSERT INTO projects (project_name, description, budget) VALUES ('Legacy Migration', 'Migrating data to Postgres 16', 50000.00);

ALTER TABLE system_users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE system_users ADD COLUMN department VARCHAR(100);
ALTER TABLE system_users ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE system_users ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE system_users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE system_users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE system_users ADD COLUMN status_flags INTEGER DEFAULT 0;
ALTER TABLE system_users ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN difficulty_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_log_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN template_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE task_comments ADD COLUMN resolved_by INTEGER;
ALTER TABLE task_comments ADD COLUMN feedback_score INTEGER;
ALTER TABLE user_profiles ADD COLUMN date_of_birth DATE;
ALTER TABLE user_profiles ADD COLUMN gender VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN profile_picture_path VARCHAR(500);
ALTER TABLE user_profiles ADD COLUMN linked_in_url VARCHAR(500);
ALTER TABLE user_profiles ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN portfolio_url VARCHAR(500);
ALTER TABLE user_profiles ADD COLUMN certifications_list TEXT;
ALTER TABLE user_profiles ADD COLUMN skill_set TEXT;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN access_expiry_date TIMESTAMP;
ALTER TABLE project_members ADD COLUMN is_lead_consultant BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN billing_code VARCHAR(50);
ALTER TABLE project_members ADD COLUMN work_location VARCHAR(100);
ALTER TABLE project_members ADD COLUMN assigned_office_id INTEGER;
ALTER TABLE project_members ADD COLUMN project_mentor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER DEFAULT 100;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN equipment_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN transportation_mode VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;