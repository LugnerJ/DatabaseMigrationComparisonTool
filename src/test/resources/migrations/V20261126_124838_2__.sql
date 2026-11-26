DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organization_departments;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
    org_id INT PRIMARY KEY,
    org_name TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE organization_departments (
    dept_id INT PRIMARY KEY,
    org_id INT REFERENCES organizations(org_id),
    dept_name TEXT NOT NULL,
    location_code INT,
    budget_limit NUMERIC(15, 2)
);

CREATE TABLE users (
    user_id INT PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    status_flag INT,
    last_login TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id INT PRIMARY KEY,
    user_id INT UNIQUE REFERENCES users(user_id),
    bio TEXT,
    date_of_birth DATE,
    preferences_settings TEXT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    org_id INT REFERENCES organizations(org_id),
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INT
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role_assigned TEXT,
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assignee_id INT REFERENCES users(user_id),
    task_description TEXT,
    estimated_hours INT,
    status_code INT
);

CREATE TABLE audit_logs (
    log_id INT PRIMARY KEY,
    user_id INT,
    action_performed TEXT,
    timestamp_log TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    affected_table TEXT
);

INSERT INTO organizations VALUES (1, 'Tech Corp', CURRENT_TIMESTAMP, TRUE);
INSERT INTO organizations VALUES (2, 'Design Studio', CURRENT_TIMESTAMP, TRUE);
INSERT INTO users VALUES (101, 'admin_user', 'admin@tech.com', 1, CURRENT_TIMESTAMP);
INSERT INTO users VALUES (102, 'dev_user', 'dev@tech.com', 1, CURRENT_TIMESTAMP);
INSERT INTO projects VALUES (500, 1, 'Cloud Migration', '2023-01-01', '2024-12-31', 5);
INSERT INTO project_tasks VALUES (1000, 500, 102, 'Setup infra', 40, 1);
INSERT INTO project_tasks VALUES (1001, 500, 102, 'Docker config', 20, 1);
INSERT INTO project_tasks VALUES (1002, 500, 102, 'DB Schema', 15, 1);
INSERT INTO project_tasks VALUES (1003, 500, 102, 'API Gateway', 30, 1);
INSERT INTO project_tasks VALUES (1004, 500, 102, 'Load Balancer', 10, 1);
INSERT INTO audit_logs VALUES (1, 101, 'CREATE_PROJECT', CURRENT_TIMESTAMP, 'projects');

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON organizations TO app_user;
GRANT SELECT ON projects TO app_user;
GRANT SELECT ON project_tasks TO app_user;

ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN department_id INT;
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN priority_value INT;
ALTER TABLE project_tasks ADD COLUMN deadline TIMESTAMP;
ALTER TABLE audit_logs ADD COLUMN ip_address TEXT;
ALTER TABLE audit_logs ADD COLUMN session_id TEXT;
ALTER TABLE organization_departments ADD COLUMN manager_name TEXT;
ALTER TABLE organization_departments ADD COLUMN floor_number INT;
ALTER TABLE user_profiles ADD COLUMN internal_rank INT;
ALTER TABLE user_profiles ADD COLUMN access_level TEXT;
ALTER TABLE projects ADD COLUMN region_code INT;
ALTER TABLE projects ADD COLUMN cost_center INT;
ALTER TABLE project_members ADD COLUMN hours_allocated INT;
ALTER TABLE project_members ADD COLUMN vacation_days INT;
ALTER TABLE organizations ADD COLUMN registration_date DATE;
ALTER TABLE organizations ADD COLUMN contact_email TEXT;
ALTER TABLE audit_logs ADD COLUMN request_id TEXT;
ALTER TABLE audit_logs ADD COLUMN severity_level INT;
ALTER TABLE users ADD COLUMN employment_type TEXT;
ALTER TABLE users ADD COLUMN payroll_id INT;
ALTER TABLE organization_departments ADD COLUMN internal_code TEXT;
ALTER TABLE organization_departments ADD COLUMN building_name TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE project_tasks ADD COLUMN milestone_date TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN emergency_contact TEXT;
ALTER TABLE user_profiles ADD COLUMN certification_id TEXT;
ALTER TABLE projects ADD COLUMN vendor_name TEXT;
ALTER TABLE projects ADD COLUMN contract_reference TEXT;
ALTER TABLE organizations ADD COLUMN tax_id TEXT;
ALTER TABLE organizations ADD COLUMN fiscal_year_end INT;
ALTER TABLE project_members ADD COLUMN task_count INT;
ALTER TABLE project_members ADD COLUMN status_active BOOLEAN;
ALTER TABLE users ADD COLUMN office_location TEXT;
ALTER TABLE users ADD COLUMN manager_id INT;
ALTER TABLE project_tasks ADD COLUMN review_status BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN tester_id INT;
ALTER TABLE audit_logs ADD COLUMN error_code INT;
ALTER TABLE audit_logs ADD COLUMN query_fragment TEXT;
ALTER TABLE organization_departments ADD COLUMN team_lead_id INT;
ALTER TABLE organization_departments ADD COLUMN seating_capacity INT;
ALTER TABLE projects ADD COLUMN project_lead_id INT;
ALTER TABLE projects ADD COLUMN category_code TEXT;
ALTER TABLE user_profiles ADD COLUMN languages_spoken TEXT;
ALTER TABLE user_profiles ADD COLUMN profile_picture_url TEXT;
ALTER TABLE organizations ADD COLUMN industry_type TEXT;
ALTER TABLE organizations ADD COLUMN hq_address TEXT;
ALTER TABLE project_members ADD COLUMN start_assignment TIMESTAMP;
ALTER TABLE project_members ADD COLUMN end_assignment TIMESTAMP;