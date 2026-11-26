DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS admin_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE companies (
    company_id INT PRIMARY KEY,
    company_name TEXT NOT NULL,
    tax_id TEXT UNIQUE,
    founded_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    notes TEXT
);

CREATE TABLE company_departments (
    dept_id INT PRIMARY KEY,
    company_id INT REFERENCES companies(company_id),
    dept_name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    location_code TEXT
);

CREATE TABLE users (
    user_id INT PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    password_hash TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id INT PRIMARY KEY,
    user_id INT UNIQUE REFERENCES users(user_id),
    full_name TEXT,
    bio TEXT,
    avatar_url TEXT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    company_id INT REFERENCES companies(company_id),
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    status TEXT,
    description TEXT
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role_assigned TEXT,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_user_id INT REFERENCES users(user_id),
    task_title TEXT NOT NULL,
    priority INT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INT,
    review_comments TEXT
);

CREATE ROLE admin_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON companies TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON company_departments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON users TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO analyst_user;

INSERT INTO companies (company_id, company_name, tax_id) VALUES (1, 'Alpha Corp', 'TAX-001');
INSERT INTO company_departments (dept_id, company_id, dept_name) VALUES (10, 1, 'Engineering');
INSERT INTO users (user_id, username, password_hash, email) VALUES (100, 'alice', 'hash_val', 'alice@corp.com');
INSERT INTO user_profiles (profile_id, user_id, full_name) VALUES (1, 100, 'Alice Smith');
INSERT INTO projects (project_id, company_id, project_name) VALUES (500, 1, 'Project Zero');
INSERT INTO project_members (member_id, project_id, user_id, role_assigned) VALUES (1, 500, 100, 'Lead');
INSERT INTO project_tasks (task_id, project_id, assigned_user_id, task_title) VALUES (9000, 500, 100, 'Init Setup');

ALTER TABLE companies ADD COLUMN contact_email TEXT;
ALTER TABLE companies ADD COLUMN region_code INT;
ALTER TABLE companies ADD COLUMN internal_code TEXT;
ALTER TABLE companies ADD COLUMN verification_status TEXT;
ALTER TABLE companies ADD COLUMN audit_trail_id INT;

ALTER TABLE company_departments ADD COLUMN manager_user_id INT;
ALTER TABLE company_departments ADD COLUMN remote_allowed BOOLEAN;
ALTER TABLE company_departments ADD COLUMN office_floor INT;
ALTER TABLE company_departments ADD COLUMN building_name TEXT;
ALTER TABLE company_departments ADD COLUMN is_essential BOOLEAN;

ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN preferred_language TEXT;
ALTER TABLE users ADD COLUMN time_zone TEXT;
ALTER TABLE users ADD COLUMN account_locked BOOLEAN;
ALTER TABLE users ADD COLUMN reset_token TEXT;

ALTER TABLE user_profiles ADD COLUMN date_of_birth DATE;
ALTER TABLE user_profiles ADD COLUMN gender TEXT;
ALTER TABLE user_profiles ADD COLUMN street_address TEXT;
ALTER TABLE user_profiles ADD COLUMN zip_code TEXT;
ALTER TABLE user_profiles ADD COLUMN emergency_contact TEXT;

ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN target_market TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN external_reference_id TEXT;
ALTER TABLE projects ADD COLUMN manager_id INT;

ALTER TABLE project_members ADD COLUMN hours_allocated INT;
ALTER TABLE project_members ADD COLUMN reporting_line_id INT;
ALTER TABLE project_members ADD COLUMN access_level TEXT;
ALTER TABLE project_members ADD COLUMN is_contractor BOOLEAN;
ALTER TABLE project_members ADD COLUMN department_id INT;

ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE project_tasks ADD COLUMN tag_category TEXT;

INSERT INTO companies (company_id, company_name, tax_id) VALUES (2, 'Beta Tech', 'TAX-002');
INSERT INTO company_departments (dept_id, company_id, dept_name) VALUES (20, 2, 'R&D');
INSERT INTO users (user_id, username, password_hash, email) VALUES (101, 'bob', 'hash_val_b', 'bob@beta.com');
INSERT INTO user_profiles (profile_id, user_id, full_name) VALUES (2, 101, 'Bob Jones');
INSERT INTO projects (project_id, company_id, project_name) VALUES (501, 2, 'Project Omega');
INSERT INTO project_members (member_id, project_id, user_id, role_assigned) VALUES (2, 501, 101, 'Dev');
INSERT INTO project_tasks (task_id, project_id, assigned_user_id, task_title) VALUES (9001, 501, 101, 'Dev Ops');

GRANT ALL PRIVILEGES ON TABLE companies TO admin_role;
GRANT ALL PRIVILEGES ON TABLE company_departments TO admin_role;
GRANT ALL PRIVILEGES ON TABLE users TO admin_role;
GRANT ALL PRIVILEGES ON TABLE user_profiles TO admin_role;
GRANT ALL PRIVILEGES ON TABLE projects TO admin_role;
GRANT ALL PRIVILEGES ON TABLE project_members TO admin_role;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO admin_role;

GRANT admin_role TO analyst_user;