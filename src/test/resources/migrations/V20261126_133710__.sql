DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP ROLE IF EXISTS app_user_role;
DROP USER IF EXISTS app_service_user;

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    profile_data TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    created_by INT REFERENCES users_system(user_id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_system(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users_system(user_id),
    task_title VARCHAR(255) NOT NULL,
    priority INT DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INT,
    notes TEXT
);

INSERT INTO users_system (username, email) VALUES ('admin_user', 'admin@internal.com');
INSERT INTO projects (project_name, created_by) VALUES ('Database Migration Project', 1);

CREATE ROLE app_user_role;
CREATE USER app_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT app_user_role TO app_service_user;
GRANT SELECT, INSERT, UPDATE ON users_system TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user_role;

ALTER TABLE projects ADD COLUMN version_code INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN environment VARCHAR(50) DEFAULT 'development';
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(100);
ALTER TABLE users_system ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_system ADD COLUMN department VARCHAR(100);
ALTER TABLE users_system ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 5;
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_id INT;
ALTER TABLE project_members ADD COLUMN permissions_level VARCHAR(50);
ALTER TABLE project_members ADD COLUMN department_id INT;
ALTER TABLE project_members ADD COLUMN access_start TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE project_tasks ADD COLUMN qa_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN validation_code UUID;
ALTER TABLE users_system ADD COLUMN authentication_method VARCHAR(50);
ALTER TABLE users_system ADD COLUMN password_expiry DATE;
ALTER TABLE users_system ADD COLUMN security_clearance_level INT;
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_trail_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE project_members ADD COLUMN supervisor_id INT;
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE project_members ADD COLUMN currency_code CHAR(3);
ALTER TABLE project_tasks ADD COLUMN dependency_graph TEXT;
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE users_system ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE users_system ADD COLUMN timezone_offset VARCHAR(10);
ALTER TABLE users_system ADD COLUMN preferred_theme VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE projects ADD COLUMN reporting_frequency VARCHAR(50);
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE project_members ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN retry_count INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN auto_close_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE users_system ADD COLUMN avatar_url TEXT;
ALTER TABLE users_system ADD COLUMN bio TEXT;
ALTER TABLE users_system ADD COLUMN link_social_id VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_color_hex VARCHAR(7);
ALTER TABLE projects ADD COLUMN project_tags TEXT;
ALTER TABLE projects ADD COLUMN project_visibility VARCHAR(20);
ALTER TABLE project_members ADD COLUMN access_notes TEXT;
ALTER TABLE project_members ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN verification_token VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN github_issue_link TEXT;
ALTER TABLE project_tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE users_system ADD COLUMN session_timeout_mins INT;
ALTER TABLE users_system ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users_system ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;