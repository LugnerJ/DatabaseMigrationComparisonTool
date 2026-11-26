DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_data;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS app_service_user;

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES app_users(user_id),
    bio TEXT,
    location VARCHAR(200),
    website_url VARCHAR(500),
    date_of_birth DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(250) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_data (
    data_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    file_path VARCHAR(1000),
    checksum VARCHAR(64),
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES app_users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES app_users(user_id),
    title VARCHAR(250) NOT NULL,
    status VARCHAR(50),
    priority INTEGER,
    deadline TIMESTAMP
);

CREATE USER app_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON app_users TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_data TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_service_user;

ALTER TABLE app_users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE app_users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE app_users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE app_users ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE app_users ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE app_users ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE app_users ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE app_users ADD COLUMN token_expiry TIMESTAMP;
ALTER TABLE app_users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE app_users ADD COLUMN profile_picture_path VARCHAR(1000);

ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_manager VARCHAR(255);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN actual_hours INTEGER;

ALTER TABLE project_tasks ADD COLUMN description_text TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN version_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_blocking BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;

ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(50);
ALTER TABLE project_members ADD COLUMN reporting_manager VARCHAR(255);
ALTER TABLE project_members ADD COLUMN is_external BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN documentation_reviewed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN department_id INTEGER;
ALTER TABLE project_members ADD COLUMN cost_center VARCHAR(50);

ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN work_phone VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN linkedin_profile VARCHAR(500);
ALTER TABLE user_profiles ADD COLUMN github_username VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN certifications TEXT;
ALTER TABLE user_profiles ADD COLUMN years_of_experience INTEGER;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN office_address TEXT;
ALTER TABLE user_profiles ADD COLUMN time_zone VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN language_proficiency VARCHAR(200);

INSERT INTO app_users (username, email, internal_code) VALUES ('admin', 'admin@corp.internal', 'ADM-001');
INSERT INTO projects (name, description, budget) VALUES ('Migration Alpha', 'System migration project', 50000.00);
INSERT INTO project_tasks (title, status, priority) VALUES ('Init Database', 'OPEN', 1);
INSERT INTO user_profiles (user_id, bio) VALUES (1, 'Main system administrator');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Owner');
INSERT INTO project_data (project_id, file_path) VALUES (1, '/var/data/migration_v1.sql');
INSERT INTO app_users (username, email, internal_code) VALUES ('dev1', 'dev1@corp.internal', 'DEV-001');
INSERT INTO projects (name, description, budget) VALUES ('Cloud Shift', 'Moving data to cloud', 125000.00);
INSERT INTO project_tasks (title, status, priority) VALUES ('API Setup', 'IN_PROGRESS', 2);
INSERT INTO user_profiles (user_id, bio) VALUES (2, 'Backend developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Lead Developer');
INSERT INTO project_data (project_id, file_path) VALUES (2, '/var/data/api_spec.json');
INSERT INTO app_users (username, email, internal_code) VALUES ('auditor', 'auditor@corp.internal', 'AUD-001');
INSERT INTO projects (name, description, budget) VALUES ('Security Audit', 'Reviewing system permissions', 20000.00);
INSERT INTO project_tasks (title, status, priority) VALUES ('Permission Review', 'PLANNED', 1);
INSERT INTO user_profiles (user_id, bio) VALUES (3, 'System auditor');
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 3, 'Auditor');
INSERT INTO project_data (project_id, file_path) VALUES (3, '/var/data/audit_log.csv');
INSERT INTO app_users (username, email, internal_code) VALUES ('hr_user', 'hr@corp.internal', 'HR-001');
INSERT INTO projects (name, description, budget) VALUES ('HR System Upgrade', 'New portal deployment', 75000.00);
INSERT INTO project_tasks (title, status, priority) VALUES ('User Mapping', 'PLANNED', 3);
INSERT INTO user_profiles (user_id, bio) VALUES (4, 'HR administrator');
INSERT INTO project_members (project_id, user_id, role) VALUES (4, 4, 'Manager');
INSERT INTO project_data (project_id, file_path) VALUES (4, '/var/data/hr_config.yaml');
INSERT INTO app_users (username, email, internal_code) VALUES ('guest', 'guest@corp.internal', 'GUE-001');
INSERT INTO projects (name, description, budget) VALUES ('Public Interface', 'Main website design', 15000.00);
INSERT INTO project_tasks (title, status, priority) VALUES ('Theme Update', 'DONE', 5);
INSERT INTO user_profiles (user_id, bio) VALUES (5, 'Frontend guest developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (5, 5, 'Contributor');
INSERT INTO project_data (project_id, file_path) VALUES (5, '/var/data/public_assets.tar');