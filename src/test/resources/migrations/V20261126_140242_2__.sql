DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    login_attempts INT DEFAULT 0,
    user_role VARCHAR(50)
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT UNIQUE REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    phone_number VARCHAR(20),
    address_street VARCHAR(255),
    address_city VARCHAR(100),
    address_zip VARCHAR(20),
    preferred_language VARCHAR(10) DEFAULT 'en'
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    manager_id INT REFERENCES system_users(user_id),
    budget NUMERIC(15, 2),
    location_code VARCHAR(10)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    dept_id INT REFERENCES departments(dept_id),
    start_date DATE NOT NULL,
    end_date DATE,
    project_status VARCHAR(20) DEFAULT 'planned',
    priority_level INT DEFAULT 1,
    description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES system_users(user_id),
    role_in_project VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INT REFERENCES system_users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(20) DEFAULT 'pending',
    estimated_hours INT,
    actual_hours INT,
    notes TEXT
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    user_id INT REFERENCES system_users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_by INT REFERENCES system_users(user_id),
    assignment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE system_users TO app_admin;
GRANT ALL PRIVILEGES ON TABLE user_profiles TO app_admin;
GRANT ALL PRIVILEGES ON TABLE departments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_members TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO app_admin;
GRANT ALL PRIVILEGES ON TABLE task_comments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO app_admin;

GRANT SELECT ON TABLE system_users TO app_read_only;
GRANT SELECT ON TABLE user_profiles TO app_read_only;
GRANT SELECT ON TABLE departments TO app_read_only;
GRANT SELECT ON TABLE projects TO app_read_only;
GRANT SELECT ON TABLE project_members TO app_read_only;
GRANT SELECT ON TABLE project_tasks TO app_read_only;
GRANT SELECT ON TABLE task_comments TO app_read_only;
GRANT SELECT ON TABLE project_assignments TO app_read_only;

ALTER TABLE system_users ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS account_type VARCHAR(20) DEFAULT 'standard';
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS password_hash VARCHAR(255);

ALTER TABLE projects ADD COLUMN IF NOT EXISTS objective VARCHAR(500);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS kpi_target NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS total_spend NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS audit_trail TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS complexity_score INT;

ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_id INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS severity_level VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS effort_estimate_days INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS completion_percentage INT DEFAULT 0;

ALTER TABLE departments ADD COLUMN IF NOT EXISTS head_count_target INT;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS parent_dept_id INT;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS operational_hours VARCHAR(100);

ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS linkedin_url VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS github_username VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS emergency_contact_name VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS emergency_contact_phone VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS profile_visibility VARCHAR(20) DEFAULT 'private';

ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reaction_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS edit_count INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS attachment_reference VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS language_code VARCHAR(5);

ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS priority_override BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS resource_allocation_percentage INT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS manager_approval_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS original_request_id INT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS internal_note TEXT;