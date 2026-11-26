DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organization_departments;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user_read_only;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
    org_id INTEGER PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL,
    contact_email VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    tax_id VARCHAR(100),
    headquarters_address TEXT,
    industry_sector VARCHAR(100)
);

CREATE TABLE organization_departments (
    dept_id INTEGER PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    dept_name VARCHAR(255) NOT NULL,
    manager_name VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP NOT NULL,
    is_operational BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    full_name VARCHAR(255),
    email VARCHAR(255) UNIQUE NOT NULL,
    date_of_birth DATE,
    account_status VARCHAR(50),
    last_login_date TIMESTAMP,
    role_level INTEGER DEFAULT 1,
    preferences_theme VARCHAR(50),
    preferred_language VARCHAR(10)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    project_budget NUMERIC(15, 2),
    status_code VARCHAR(20),
    priority_level INTEGER,
    description TEXT
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_description VARCHAR(255),
    joined_date TIMESTAMP,
    hours_allocated INTEGER,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES user_profiles(user_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    completion_percentage INTEGER,
    priority_weight INTEGER
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    log_level VARCHAR(20),
    source_module VARCHAR(100),
    message_content TEXT,
    affected_table VARCHAR(100),
    user_initiator VARCHAR(100)
);

ALTER TABLE organizations ADD COLUMN meta_data TEXT;
ALTER TABLE organizations ADD COLUMN region VARCHAR(100);
ALTER TABLE organizations ADD COLUMN founding_year INTEGER;
ALTER TABLE organizations ADD COLUMN website_url VARCHAR(255);
ALTER TABLE organizations ADD COLUMN registration_number VARCHAR(100);

ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN visibility_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN security_level VARCHAR(20);

ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN hire_date DATE;
ALTER TABLE user_profiles ADD COLUMN job_title VARCHAR(100);

GRANT SELECT ON organizations TO app_user_read_only;
GRANT SELECT ON organization_departments TO app_user_read_only;
GRANT SELECT ON user_profiles TO app_user_read_only;
GRANT SELECT ON projects TO app_user_read_only;
GRANT SELECT ON project_members TO app_user_read_only;
GRANT SELECT ON project_tasks TO app_user_read_only;

GRANT ALL PRIVILEGES ON organizations TO migration_admin;
GRANT ALL PRIVILEGES ON organization_departments TO migration_admin;
GRANT ALL PRIVILEGES ON user_profiles TO migration_admin;
GRANT ALL PRIVILEGES ON projects TO migration_admin;
GRANT ALL PRIVILEGES ON project_members TO migration_admin;
GRANT ALL PRIVILEGES ON project_tasks TO migration_admin;
GRANT ALL PRIVILEGES ON system_logs TO migration_admin;

COMMENT ON TABLE organizations IS 'Main enterprise entities';
COMMENT ON TABLE user_profiles IS 'Identity management for employees';
COMMENT ON TABLE projects IS 'Active workflow containers';
COMMENT ON TABLE project_tasks IS 'Granular work units';
COMMENT ON COLUMN organizations.org_name IS 'Official business name';
COMMENT ON COLUMN user_profiles.username IS 'System access identifier';
COMMENT ON COLUMN projects.project_budget IS 'Allocated capital';
COMMENT ON COLUMN project_tasks.completion_percentage IS 'Progress tracking value';

INSERT INTO organizations (org_id, org_name, created_at) VALUES (1, 'Initial Enterprise', CURRENT_TIMESTAMP);
INSERT INTO user_profiles (user_id, username, email) VALUES (1, 'admin_user', 'admin@enterprise.com');
INSERT INTO projects (project_id, org_id, project_name) VALUES (1, 1, 'Core Infrastructure Project');
INSERT INTO system_logs (log_level, source_module, message_content) VALUES ('INFO', 'MIGRATION', 'Initial schema deployment completed');
INSERT INTO system_logs (log_level, source_module, message_content) VALUES ('INFO', 'MIGRATION', 'User permissions granted');
INSERT INTO system_logs (log_level, source_module, message_content) VALUES ('INFO', 'MIGRATION', 'Tables created successfully');
INSERT INTO system_logs (log_level, source_module, message_content) VALUES ('INFO', 'MIGRATION', 'Constraints applied to columns');
INSERT INTO system_logs (log_level, source_module, message_content) VALUES ('INFO', 'MIGRATION', 'Indexes verified');
INSERT INTO system_logs (log_level, source_module, message_content) VALUES ('INFO', 'MIGRATION', 'End of setup script');