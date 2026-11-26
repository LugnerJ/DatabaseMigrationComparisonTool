DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS service_account_app;
DROP USER IF EXISTS read_only_analyst;
CREATE TABLE organizations (
    org_id INT PRIMARY KEY,
    org_name TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    tax_identifier TEXT UNIQUE,
    headquarters_address TEXT,
    contact_email TEXT
);
CREATE TABLE company_departments (
    dept_id INT PRIMARY KEY,
    org_id INT REFERENCES organizations(org_id),
    dept_name TEXT NOT NULL,
    manager_id INT,
    budget_allocation NUMERIC(15, 2),
    established_date DATE,
    department_code VARCHAR(10)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    dept_id INT REFERENCES company_departments(dept_id),
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    priority_level INT DEFAULT 1,
    project_description TEXT
);
CREATE TABLE application_users (
    user_id INT PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email_address TEXT UNIQUE NOT NULL,
    hashed_password TEXT NOT NULL,
    account_created TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login_date TIMESTAMP WITH TIME ZONE,
    is_locked BOOLEAN DEFAULT FALSE,
    failed_login_attempts INT DEFAULT 0
);
CREATE TABLE user_profiles (
    profile_id INT PRIMARY KEY,
    user_id INT REFERENCES application_users(user_id),
    first_name TEXT,
    last_name TEXT,
    phone_number TEXT,
    birth_date DATE,
    bio TEXT,
    theme_preference TEXT DEFAULT 'light'
);
CREATE TABLE project_members (
    membership_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES application_users(user_id),
    role_in_project TEXT,
    assigned_date DATE DEFAULT CURRENT_DATE,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_title TEXT NOT NULL,
    assigned_to INT REFERENCES application_users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    priority_rank INT
);
CREATE TABLE audit_logs (
    log_id INT PRIMARY KEY,
    event_type TEXT,
    affected_table TEXT,
    affected_id INT,
    change_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    changed_by TEXT,
    previous_value TEXT,
    new_value TEXT
);
CREATE USER service_account_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON organizations TO service_account_app;
GRANT SELECT, INSERT, UPDATE ON company_departments TO service_account_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_account_app;
GRANT SELECT, INSERT, UPDATE ON application_users TO service_account_app;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO service_account_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_account_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_account_app;
GRANT SELECT, INSERT ON audit_logs TO service_account_app;
GRANT SELECT ON organizations TO read_only_analyst;
GRANT SELECT ON company_departments TO read_only_analyst;
GRANT SELECT ON projects TO read_only_analyst;
GRANT SELECT ON application_users TO read_only_analyst;
GRANT SELECT ON user_profiles TO read_only_analyst;
GRANT SELECT ON project_members TO read_only_analyst;
GRANT SELECT ON project_tasks TO read_only_analyst;
GRANT SELECT ON audit_logs TO read_only_analyst;
ALTER TABLE organizations ADD COLUMN metadata_info TEXT;
ALTER TABLE organizations ADD COLUMN last_updated_by TEXT;
ALTER TABLE company_departments ADD COLUMN department_location TEXT;
ALTER TABLE company_departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_percentage INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN risk_score INT;
ALTER TABLE application_users ADD COLUMN password_reset_token TEXT;
ALTER TABLE application_users ADD COLUMN token_expiry TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_profiles ADD COLUMN profile_picture_url TEXT;
ALTER TABLE user_profiles ADD COLUMN social_media_link TEXT;
ALTER TABLE project_members ADD COLUMN hours_allocated_weekly INT;
ALTER TABLE project_members ADD COLUMN access_level INT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN description_long TEXT;
ALTER TABLE audit_logs ADD COLUMN ip_address TEXT;
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
INSERT INTO organizations (org_id, org_name, tax_identifier) VALUES (1, 'Acme Corp', 'TAX-12345');
INSERT INTO company_departments (dept_id, org_id, dept_name, department_code) VALUES (1, 1, 'Engineering', 'ENG');
INSERT INTO projects (project_id, dept_id, project_name) VALUES (1, 1, 'Database Migration');
INSERT INTO application_users (user_id, username, email_address, hashed_password) VALUES (1, 'admin_user', 'admin@acme.com', 'iAmAHighlySecure!Password!1');
INSERT INTO audit_logs (log_id, event_type, affected_table, affected_id, changed_by) VALUES (1, 'INSERT', 'organizations', 1, 'admin_user');