DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS reporting_user;

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    industry TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    department_name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    head_of_department TEXT
);

CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    account_status TEXT DEFAULT 'active',
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES application_users(user_id),
    bio TEXT,
    phone_number TEXT,
    date_of_birth DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES application_users(user_id),
    role_assigned TEXT
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name TEXT NOT NULL,
    target_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_description TEXT,
    assigned_to_user_id INTEGER REFERENCES application_users(user_id),
    status TEXT DEFAULT 'pending'
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES application_users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type TEXT,
    severity TEXT,
    log_message TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_by_user_id INTEGER REFERENCES application_users(user_id),
    assignment_date DATE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;

ALTER TABLE application_users ADD COLUMN IF NOT EXISTS middle_name TEXT;
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS user_type TEXT DEFAULT 'internal';
ALTER TABLE companies ADD COLUMN IF NOT EXISTS headquarters_location TEXT;
ALTER TABLE company_departments ADD COLUMN IF NOT EXISTS office_floor INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS estimated_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS actual_hours NUMERIC(10, 2);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS linkedin_profile TEXT;
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS source_ip_address TEXT;
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS user_agent TEXT;

INSERT INTO companies (name, industry) VALUES ('Global Tech', 'Software Development');
INSERT INTO application_users (username, email) VALUES ('admin_user', 'admin@globaltech.com');
INSERT INTO company_departments (company_id, department_name, budget) VALUES (1, 'Engineering', 500000.00);
INSERT INTO projects (company_id, project_name, priority_level) VALUES (1, 'Cloud Migration', 1);
INSERT INTO user_profiles (user_id, bio) VALUES (1, 'Senior System Architect');

INSERT INTO system_logs (event_type, severity, log_message) VALUES ('LOGIN', 'INFO', 'User admin_user logged in');
INSERT INTO system_logs (event_type, severity, log_message) VALUES ('DB_UPDATE', 'DEBUG', 'Schema updated successfully');
INSERT INTO system_logs (event_type, severity, log_message) VALUES ('PROJECT_CREATE', 'INFO', 'New project Cloud Migration created');
INSERT INTO system_logs (event_type, severity, log_message) VALUES ('USER_ADD', 'INFO', 'User profile for admin_user initialized');
INSERT INTO system_logs (event_type, severity, log_message) VALUES ('GRANT_ACCESS', 'WARN', 'Reporting permissions assigned');
INSERT INTO system_logs (event_type, severity, log_message) VALUES ('BUDGET_SET', 'INFO', 'Department budget initialized');
INSERT INTO system_logs (event_type, severity, log_message) VALUES ('TASK_ASSIGN', 'DEBUG', 'Task linked to milestone');
INSERT INTO system_logs (event_type, severity, log_message) VALUES ('CONFIG_INIT', 'INFO', 'Database table structure finalized');
INSERT INTO system_logs (event_type, severity, log_message) VALUES ('SECURITY_AUDIT', 'INFO', 'User service_admin account password policy met');
INSERT INTO system_logs (event_type, severity, log_message) VALUES ('MAINTENANCE', 'INFO', 'Migration sequence completed');