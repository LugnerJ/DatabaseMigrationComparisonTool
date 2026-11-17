DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS service_user;

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE ROLE service_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL UNIQUE,
    head_id INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2) DEFAULT 0.00
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    full_name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    role_type TEXT DEFAULT 'staff',
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    status TEXT DEFAULT 'planning',
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES user_profiles(id),
    title TEXT NOT NULL,
    details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status TEXT DEFAULT 'pending',
    effort_hours INTEGER DEFAULT 0
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO employee_role;
GRANT SELECT, INSERT ON TABLE project_tasks TO service_user;

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 100000.00);
INSERT INTO departments (name, code, budget) VALUES ('Sales', 'SLS', 300000.00);
INSERT INTO departments (name, code, budget) VALUES ('Finance', 'FIN', 400000.00);

INSERT INTO user_profiles (username, full_name, email, department_id) VALUES ('alice_eng', 'Alice Engineer', 'alice@company.com', 1);
INSERT INTO user_profiles (username, full_name, email, department_id) VALUES ('bob_mkt', 'Bob Marketer', 'bob@company.com', 2);
INSERT INTO user_profiles (username, full_name, email, department_id) VALUES ('charlie_hr', 'Charlie HR', 'charlie@company.com', 3);
INSERT INTO user_profiles (username, full_name, email, department_id) VALUES ('diana_sls', 'Diana Sales', 'diana@company.com', 4);
INSERT INTO user_profiles (username, full_name, email, department_id) VALUES ('edward_fin', 'Edward Finance', 'edward@company.com', 5);

INSERT INTO projects (name, description, start_date, department_id) VALUES ('Alpha Platform', 'Main core development', '2023-01-01', 1);
INSERT INTO projects (name, description, start_date, department_id) VALUES ('Beta Campaign', 'Q1 outreach', '2023-02-01', 2);
INSERT INTO projects (name, description, start_date, department_id) VALUES ('Gamma Hiring', 'Global talent search', '2023-03-01', 3);
INSERT INTO projects (name, description, start_date, department_id) VALUES ('Delta Revenue', 'Optimizing sales funnel', '2023-04-01', 4);
INSERT INTO projects (name, description, start_date, department_id) VALUES ('Epsilon Audit', 'Annual fiscal check', '2023-05-01', 5);

INSERT INTO project_members (project_id, user_id) VALUES (1, 1);
INSERT INTO project_members (project_id, user_id) VALUES (2, 2);
INSERT INTO project_members (project_id, user_id) VALUES (3, 3);
INSERT INTO project_members (project_id, user_id) VALUES (4, 4);
INSERT INTO project_members (project_id, user_id) VALUES (5, 5);

INSERT INTO project_tasks (project_id, assigned_to, title, effort_hours) VALUES (1, 1, 'Architecture design', 40);
INSERT INTO project_tasks (project_id, assigned_to, title, effort_hours) VALUES (1, 1, 'Unit testing', 20);
INSERT INTO project_tasks (project_id, assigned_to, title, effort_hours) VALUES (2, 2, 'Content creation', 15);
INSERT INTO project_tasks (project_id, assigned_to, title, effort_hours) VALUES (2, 2, 'Ad placement', 10);
INSERT INTO project_tasks (project_id, assigned_to, title, effort_hours) VALUES (3, 3, 'Interviews', 30);
INSERT INTO project_tasks (project_id, assigned_to, title, effort_hours) VALUES (4, 4, 'CRM sync', 12);
INSERT INTO project_tasks (project_id, assigned_to, title, effort_hours) VALUES (5, 5, 'Tax reporting', 50);

ALTER TABLE user_profiles ADD COLUMN internal_id INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN seniority_level INTEGER DEFAULT 1;
ALTER TABLE user_profiles ADD COLUMN preferred_language TEXT DEFAULT 'en';
ALTER TABLE user_profiles ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE user_profiles ADD COLUMN office_location TEXT DEFAULT 'Headquarters';
ALTER TABLE user_profiles ADD COLUMN manager_id INTEGER REFERENCES user_profiles(id);

UPDATE user_profiles SET internal_id = id + 1000 WHERE id > 0;
UPDATE user_profiles SET seniority_level = 2 WHERE department_id = 1;
UPDATE user_profiles SET seniority_level = 3 WHERE department_id = 5;

CREATE TABLE project_logs (
    id SERIAL PRIMARY KEY,
    project_id INTEGER,
    message TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO project_logs (project_id, message) SELECT id, 'Project Initialized' FROM projects;
INSERT INTO project_logs (project_id, message) SELECT id, 'Team Assembled' FROM projects;
INSERT INTO project_logs (project_id, message) SELECT id, 'Workflow Configured' FROM projects;

ALTER TABLE projects ADD COLUMN progress_pct INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES user_profiles(id);
ALTER TABLE projects ADD COLUMN category TEXT DEFAULT 'General';
ALTER TABLE projects ADD COLUMN tags TEXT[] DEFAULT '{}';
ALTER TABLE projects ADD COLUMN encrypted_config TEXT;

UPDATE projects SET progress_pct = 10 WHERE id = 1;
UPDATE projects SET progress_pct = 25 WHERE id = 2;
UPDATE projects SET progress_pct = 50 WHERE id = 3;
UPDATE projects SET progress_pct = 75 WHERE id = 4;
UPDATE projects SET progress_pct = 100 WHERE id = 5;

ALTER TABLE project_tasks ADD COLUMN priority_level TEXT DEFAULT 'medium';
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE project_tasks ADD COLUMN time_spent_total INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN task_type TEXT DEFAULT 'development';

UPDATE project_tasks SET priority_level = 'high' WHERE effort_hours > 30;
UPDATE project_tasks SET is_flagged = TRUE WHERE effort_hours > 40;

CREATE TABLE audit_trail (
    id SERIAL PRIMARY KEY,
    table_name TEXT,
    operation TEXT,
    changed_by TEXT,
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_trail (table_name, operation, changed_by) VALUES ('departments', 'CREATE', 'system_admin');
INSERT INTO audit_trail (table_name, operation, changed_by) VALUES ('user_profiles', 'CREATE', 'system_admin');
INSERT INTO audit_trail (table_name, operation, changed_by) VALUES ('projects', 'CREATE', 'system_admin');
INSERT INTO audit_trail (table_name, operation, changed_by) VALUES ('project_tasks', 'CREATE', 'system_admin');
INSERT INTO audit_trail (table_name, operation, changed_by) VALUES ('project_logs', 'CREATE', 'system_admin');

ALTER TABLE departments ADD COLUMN phone_number TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN office_hours_start TIME DEFAULT '09:00:00';
ALTER TABLE departments ADD COLUMN office_hours_end TIME DEFAULT '17:00:00';

UPDATE departments SET phone_number = '555-0101' WHERE code = 'ENG';
UPDATE departments SET phone_number = '555-0102' WHERE code = 'MKT';
UPDATE departments SET phone_number = '555-0103' WHERE code = 'HR';
UPDATE departments SET phone_number = '555-0104' WHERE code = 'SLS';
UPDATE departments SET phone_number = '555-0105' WHERE code = 'FIN';

ALTER TABLE user_profiles ADD COLUMN secondary_email TEXT;
ALTER TABLE user_profiles ADD COLUMN emergency_contact TEXT;
ALTER TABLE user_profiles ADD COLUMN slack_handle TEXT;
ALTER TABLE user_profiles ADD COLUMN jira_username TEXT;
ALTER TABLE user_profiles ADD COLUMN git_username TEXT;

GRANT ALL ON TABLE audit_trail TO manager_role;
GRANT SELECT ON TABLE audit_trail TO employee_role;

DROP TABLE IF EXISTS project_history;
CREATE TABLE project_history (
    id SERIAL PRIMARY KEY,
    project_id INTEGER,
    previous_status TEXT,
    new_status TEXT,
    change_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO project_history (project_id, previous_status, new_status) VALUES (1, 'planning', 'active');
INSERT INTO project_history (project_id, previous_status, new_status) VALUES (2, 'planning', 'active');

ALTER TABLE project_history ADD COLUMN comment TEXT;
ALTER TABLE project_history ADD COLUMN changed_by TEXT;
ALTER TABLE project_history ADD COLUMN ip_address TEXT;
ALTER TABLE project_history ADD COLUMN session_id TEXT;
ALTER TABLE project_history ADD COLUMN system_version TEXT DEFAULT '1.0.0';

UPDATE project_history SET comment = 'Initial launch', changed_by = 'admin', system_version = '1.0.1';

ALTER TABLE departments ADD COLUMN region TEXT;
ALTER TABLE departments ADD COLUMN country TEXT;
ALTER TABLE departments ADD COLUMN time_zone TEXT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_email TEXT;

UPDATE departments SET region = 'North America', country = 'USA', time_zone = 'EST' WHERE code = 'ENG';
UPDATE departments SET region = 'Europe', country = 'UK', time_zone = 'GMT' WHERE code = 'MKT';

ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER REFERENCES project_tasks(id);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN client_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN cost_estimate NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN approval_required BOOLEAN DEFAULT FALSE;

ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER REFERENCES projects(id);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN base_currency TEXT DEFAULT 'USD';
ALTER TABLE projects ADD COLUMN access_level INTEGER DEFAULT 1;

UPDATE projects SET is_confidential = TRUE WHERE id = 5;
UPDATE projects SET access_level = 3 WHERE id = 1;

DROP TABLE IF EXISTS system_config;
CREATE TABLE system_config (
    key TEXT PRIMARY KEY,
    value TEXT
);

INSERT INTO system_config (key, value) VALUES ('app_version', '1.0.0');
INSERT INTO system_config (key, value) VALUES ('maintenance_mode', 'false');
INSERT INTO system_config (key, value) VALUES ('max_users', '1000');
INSERT INTO system_config (key, value) VALUES ('default_locale', 'en_US');
INSERT INTO system_config (key, value) VALUES ('encryption_level', 'aes256');

GRANT SELECT ON system_config TO manager_role;
GRANT SELECT ON system_config TO employee_role;
GRANT SELECT ON system_config TO service_user;