DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_analyst;

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    tax_id VARCHAR(50) UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    website_url VARCHAR(500),
    industry_sector VARCHAR(100)
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    name VARCHAR(255) NOT NULL,
    budget_limit NUMERIC(15, 2),
    location_code VARCHAR(10)
);

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    account_status VARCHAR(20) DEFAULT 'pending',
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    date_of_birth DATE,
    bio TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES company_departments(department_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES system_users(user_id),
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON companies TO app_manager;
GRANT SELECT, INSERT, UPDATE ON company_departments TO app_manager;
GRANT SELECT, INSERT, UPDATE ON system_users TO app_manager;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO app_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_manager;

GRANT SELECT ON companies TO app_analyst;
GRANT SELECT ON company_departments TO app_analyst;
GRANT SELECT ON system_users TO app_analyst;
GRANT SELECT ON user_profiles TO app_analyst;
GRANT SELECT ON projects TO app_analyst;
GRANT SELECT ON project_members TO app_analyst;
GRANT SELECT ON project_tasks TO app_analyst;

ALTER TABLE system_users ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE system_users ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE companies ADD COLUMN region_code VARCHAR(5);
ALTER TABLE companies ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE companies ADD COLUMN headquarters_address TEXT;
ALTER TABLE company_departments ADD COLUMN supervisor_name VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE company_departments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN social_security_token VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_units VARCHAR(20);

INSERT INTO companies (name, tax_id, website_url, industry_sector) VALUES ('TechFlow Solutions', 'TX1001', 'https://techflow.example', 'Software Development');
INSERT INTO company_departments (company_id, name, budget_limit, location_code) VALUES (1, 'R&D', 500000.00, 'US-NY');
INSERT INTO system_users (username, email, account_status) VALUES ('admin_user', 'admin@techflow.example', 'active');
INSERT INTO projects (department_id, title, description, start_date, priority_level) VALUES (1, 'Cloud Migration', 'Moving legacy stacks to AWS', '2023-10-01', 5);
INSERT INTO project_tasks (project_id, task_name, is_completed, estimated_hours) VALUES (1, 'Setup VPC', FALSE, 40);

-- Extended metadata tracking
ALTER TABLE project_tasks ADD COLUMN created_by VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN updated_by VARCHAR(50);
ALTER TABLE projects ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(100);
ALTER TABLE system_users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE system_users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE companies ADD COLUMN duns_number VARCHAR(20);
ALTER TABLE companies ADD COLUMN incorporation_date DATE;
ALTER TABLE company_departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN employment_date DATE;
ALTER TABLE user_profiles ADD COLUMN job_title VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN reports_to_id INTEGER;