DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organization_departments;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users_auth;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;

CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP,
    security_question TEXT,
    security_answer TEXT
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users_auth(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    avatar_url VARCHAR(500),
    date_of_birth DATE,
    preferred_language VARCHAR(10),
    timezone VARCHAR(50),
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20)
);

CREATE TABLE organizations (
    org_id SERIAL PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    registration_number VARCHAR(100) UNIQUE,
    industry_sector VARCHAR(100),
    headquarters_location VARCHAR(255),
    founded_date DATE,
    website_url VARCHAR(255),
    tax_identifier VARCHAR(100),
    contact_email VARCHAR(255),
    is_verified BOOLEAN DEFAULT FALSE
);

CREATE TABLE organization_departments (
    dept_id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    dept_name VARCHAR(100) NOT NULL,
    manager_id INTEGER REFERENCES users_auth(user_id),
    budget_allocation DECIMAL(15, 2),
    floor_number INTEGER,
    office_extension VARCHAR(20),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_total DECIMAL(15, 2),
    priority_level VARCHAR(20),
    status VARCHAR(50),
    progress_percentage INTEGER DEFAULT 0,
    created_by INTEGER REFERENCES users_auth(user_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_auth(user_id),
    role_in_project VARCHAR(100),
    joined_date DATE,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users_auth(user_id),
    due_date TIMESTAMP,
    estimated_hours DECIMAL(5, 2),
    actual_hours DECIMAL(5, 2),
    completion_status VARCHAR(50),
    is_milestone BOOLEAN DEFAULT FALSE
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE users_auth TO app_admin;
GRANT ALL PRIVILEGES ON TABLE user_profiles TO app_admin;
GRANT ALL PRIVILEGES ON TABLE organizations TO app_admin;
GRANT ALL PRIVILEGES ON TABLE organization_departments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_members TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO app_admin;

GRANT SELECT ON TABLE users_auth TO app_read_only;
GRANT SELECT ON TABLE user_profiles TO app_read_only;
GRANT SELECT ON TABLE organizations TO app_read_only;
GRANT SELECT ON TABLE organization_departments TO app_read_only;
GRANT SELECT ON TABLE projects TO app_read_only;
GRANT SELECT ON TABLE project_members TO app_read_only;
GRANT SELECT ON TABLE project_tasks TO app_read_only;

INSERT INTO organizations (org_name, industry_sector, headquarters_location) VALUES ('Global Tech Solutions', 'IT Services', 'New York');
INSERT INTO users_auth (username, password_hash, email) VALUES ('admin_user', 'placeholder', 'admin@techsolutions.com');
INSERT INTO user_profiles (user_id, first_name, last_name, preferred_language) VALUES (1, 'System', 'Administrator', 'en');
INSERT INTO organization_departments (org_id, dept_name, manager_id, budget_allocation) VALUES (1, 'Engineering', 1, 500000.00);
INSERT INTO projects (org_id, project_name, status, created_by) VALUES (1, 'Infrastructure Migration', 'In Progress', 1);
INSERT INTO project_tasks (project_id, task_title, assigned_to, estimated_hours) VALUES (1, 'Database Schema Setup', 1, 10.50);
INSERT INTO project_members (project_id, user_id, role_in_project, joined_date) VALUES (1, 1, 'Lead', CURRENT_DATE);

INSERT INTO organization_departments (org_id, dept_name, manager_id, budget_allocation) VALUES (1, 'Marketing', 1, 150000.00);
INSERT INTO projects (org_id, project_name, status, created_by) VALUES (1, 'Annual Campaign', 'Planning', 1);
INSERT INTO project_tasks (project_id, task_title, assigned_to, estimated_hours) VALUES (2, 'Design Assets', 1, 40.00);

INSERT INTO project_tasks (project_id, task_title, assigned_to, estimated_hours) VALUES (1, 'Review Constraints', 1, 5.00);
INSERT INTO project_tasks (project_id, task_title, assigned_to, estimated_hours) VALUES (2, 'Budget Approval', 1, 2.00);
INSERT INTO project_tasks (project_id, task_title, assigned_to, estimated_hours) VALUES (1, 'Security Audit', 1, 20.00);

ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS last_ip_address VARCHAR(45);
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS department_id INTEGER REFERENCES organization_departments(dept_id);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS documentation_link VARCHAR(1000);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS tags VARCHAR(255)[];
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS tags VARCHAR(255)[];
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS severity VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blocking_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE organizations ADD COLUMN IF NOT EXISTS parent_org_id INTEGER REFERENCES organizations(org_id);