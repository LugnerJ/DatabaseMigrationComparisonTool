DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS users_roles;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INT DEFAULT 0,
    failed_attempts INT DEFAULT 0,
    account_locked BOOLEAN DEFAULT FALSE,
    password_hash VARCHAR(512) NOT NULL
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT UNIQUE REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    avatar_url VARCHAR(500),
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    preferences_theme VARCHAR(50),
    preferences_notifications BOOLEAN DEFAULT TRUE
);

CREATE TABLE users_roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL UNIQUE,
    description TEXT,
    permission_level INT,
    is_system_role BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_by INT REFERENCES users(user_id),
    updated_by INT REFERENCES users(user_id),
    version_num INT DEFAULT 1,
    is_archived BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_metadata (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_code VARCHAR(50) UNIQUE,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    client_name VARCHAR(255),
    project_status VARCHAR(50),
    is_confidential BOOLEAN DEFAULT FALSE,
    priority_level INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INT REFERENCES users(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES project_metadata(project_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP,
    assigned_user_id INT REFERENCES users(user_id),
    status_code VARCHAR(20),
    estimated_hours INT,
    actual_hours INT,
    completion_percentage INT DEFAULT 0,
    tags VARCHAR(255),
    is_flagged BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES project_metadata(project_id),
    user_id INT REFERENCES users(user_id),
    role_assigned VARCHAR(100),
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    allocation_percentage INT,
    comments TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES project_metadata(project_id),
    user_id INT REFERENCES users(user_id),
    action_type VARCHAR(50),
    action_details TEXT,
    ip_address VARCHAR(45),
    user_agent VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    severity_level INT,
    is_error BOOLEAN DEFAULT FALSE,
    error_message TEXT,
    request_id UUID DEFAULT gen_random_uuid()
);

GRANT SELECT, INSERT, UPDATE ON users, user_profiles, users_roles, project_metadata, project_tasks, project_assignments, project_logs TO app_admin;
GRANT SELECT ON users, user_profiles, project_metadata, project_tasks, project_assignments TO app_user;

ALTER TABLE users ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN internal_notes TEXT;
ALTER TABLE project_metadata ADD COLUMN internal_code_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_order INT;
ALTER TABLE project_assignments ADD COLUMN reporting_line_manager_id INT;
ALTER TABLE project_logs ADD COLUMN transaction_ref VARCHAR(100);
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE project_metadata ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_title SET NOT NULL;
ALTER TABLE users_roles ALTER COLUMN role_name SET NOT NULL;
ALTER TABLE project_logs ALTER COLUMN action_type SET NOT NULL;
ALTER TABLE user_profiles ALTER COLUMN user_id SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN user_id SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE project_metadata ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE users ALTER COLUMN password_hash SET NOT NULL;
ALTER TABLE project_metadata ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE users_roles ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_logs ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_metadata ADD COLUMN category_id INT;
ALTER TABLE project_tasks ADD COLUMN category_id INT;
ALTER TABLE project_logs ADD COLUMN module_name VARCHAR(100);
ALTER TABLE users ADD COLUMN preferred_timezone VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN social_linkedin VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN social_github VARCHAR(255);
ALTER TABLE project_metadata ADD COLUMN contract_number VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN skill_set VARCHAR(255);
ALTER TABLE users_roles ADD COLUMN permissions_json TEXT;
ALTER TABLE project_logs ADD COLUMN session_id VARCHAR(255);