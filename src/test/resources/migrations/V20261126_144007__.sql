DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organization_departments;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    metadata_info TEXT
);

CREATE TABLE organizations (
    org_id SERIAL PRIMARY KEY,
    org_name VARCHAR(200) NOT NULL,
    industry VARCHAR(100),
    established_date DATE,
    tax_identifier VARCHAR(50)
);

CREATE TABLE organization_departments (
    dept_id SERIAL PRIMARY KEY,
    org_id INTEGER NOT NULL REFERENCES organizations(org_id),
    dept_name VARCHAR(150) NOT NULL,
    manager_id INTEGER REFERENCES users(user_id),
    budget_code VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    dept_id INTEGER NOT NULL REFERENCES organization_departments(dept_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role_assignment VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    task_description TEXT,
    priority_level INTEGER,
    estimated_hours NUMERIC(10,2),
    actual_hours NUMERIC(10,2),
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    executed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    actor_username VARCHAR(100)
);

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON organization_departments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_admin;

GRANT SELECT ON users TO app_user;
GRANT SELECT ON user_profiles TO app_user;
GRANT SELECT ON organizations TO app_user;
GRANT SELECT ON organization_departments TO app_user;
GRANT SELECT ON projects TO app_user;
GRANT SELECT ON project_members TO app_user;
GRANT SELECT ON project_tasks TO app_user;

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@enterprise.com');
INSERT INTO organizations (org_name, industry) VALUES ('Global Tech Solutions', 'Software Development');
INSERT INTO organization_departments (org_id, dept_name) VALUES (1, 'Research and Development');
INSERT INTO projects (dept_id, project_name, status) VALUES (1, 'AI Core Integration', 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, task_description, priority_level) VALUES (1, 'Develop neural network architecture', 1);
INSERT INTO audit_logs (table_name, action_type, actor_username) VALUES ('projects', 'CREATE', 'admin_user');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE organizations ADD COLUMN registration_number VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN deadline TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN configuration_string TEXT;
ALTER TABLE user_profiles ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE organizations ADD COLUMN office_address TEXT;
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE organization_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(50);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);

INSERT INTO users (username, email) VALUES ('dev_one', 'dev1@enterprise.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'John', 'Doe');
INSERT INTO project_members (project_id, user_id, role_assignment) VALUES (1, 2, 'Lead Engineer');
INSERT INTO audit_logs (table_name, action_type, actor_username) VALUES ('project_members', 'INSERT', 'admin_user');

INSERT INTO users (username, email) VALUES ('manager_one', 'mgr1@enterprise.com');
UPDATE organization_departments SET manager_id = 3 WHERE dept_id = 1;
INSERT INTO audit_logs (table_name, action_type, actor_username) VALUES ('organization_departments', 'UPDATE', 'admin_user');

INSERT INTO organizations (org_name, industry) VALUES ('Cloud Data Systems', 'Cloud Infrastructure');
INSERT INTO organization_departments (org_id, dept_name) VALUES (2, 'Operations');
INSERT INTO projects (dept_id, project_name, status) VALUES (2, 'Migration To Cloud', 'PENDING');
INSERT INTO audit_logs (table_name, action_type, actor_username) VALUES ('projects', 'CREATE', 'admin_user');