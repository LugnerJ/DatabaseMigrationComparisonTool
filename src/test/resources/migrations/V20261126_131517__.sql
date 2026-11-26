DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organization_departments;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_service_user;

CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES application_users(user_id),
    full_name VARCHAR(255),
    bio TEXT,
    avatar_url VARCHAR(500),
    preferred_language VARCHAR(10) DEFAULT 'en'
);

CREATE TABLE organizations (
    org_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    tax_id VARCHAR(100),
    established_date DATE,
    industry_sector VARCHAR(100)
);

CREATE TABLE organization_departments (
    dept_id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES organization_departments(dept_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES application_users(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES application_users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(50) DEFAULT 'pending',
    estimated_hours INTEGER
);

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE application_users TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_profiles TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE organizations TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE organization_departments TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO app_service_user;

ALTER TABLE application_users ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS address_line_1 VARCHAR(255);
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS address_line_2 VARCHAR(255);
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS city VARCHAR(100);
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS postal_code VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS date_of_birth DATE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(255);
ALTER TABLE organizations ADD COLUMN IF NOT EXISTS headquarters_address TEXT;
ALTER TABLE organizations ADD COLUMN IF NOT EXISTS website_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS completed_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS manager_user_id INTEGER REFERENCES application_users(user_id);

INSERT INTO application_users (username, email) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO organizations (name, industry_sector) VALUES ('Global Tech', 'Software');
INSERT INTO organization_departments (org_id, dept_name) VALUES (1, 'Engineering');
INSERT INTO projects (dept_id, project_name) VALUES (1, 'Migration Project');
INSERT INTO user_profiles (user_id, full_name) VALUES (1, 'System Administrator');

INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Initial Setup', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'User Mapping', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Permission Granting', 'pending');

UPDATE user_profiles SET bio = 'Lead migration engineer' WHERE user_id = 1;
UPDATE projects SET priority_level = 1 WHERE project_name = 'Migration Project';

CREATE INDEX idx_user_email ON application_users(email);
CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_task_status ON project_tasks(status);

ALTER TABLE application_users ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN estimated_hours SET DEFAULT 0;

INSERT INTO application_users (username, email) VALUES ('dev_user_01', 'dev01@corp.com');
INSERT INTO user_profiles (user_id, full_name) VALUES (2, 'Developer One');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Developer');