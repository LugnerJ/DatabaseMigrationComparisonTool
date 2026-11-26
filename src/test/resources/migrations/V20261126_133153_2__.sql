DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS migration_manager;
DROP USER IF EXISTS app_read_only;

CREATE USER migration_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES application_users(user_id),
    bio TEXT,
    avatar_url TEXT,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    company_name TEXT NOT NULL,
    industry TEXT,
    founded_year INTEGER
);

CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    company_id INTEGER NOT NULL REFERENCES companies(company_id),
    dept_name TEXT NOT NULL,
    location TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    dept_id INTEGER NOT NULL REFERENCES company_departments(dept_id),
    title TEXT NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES application_users(user_id),
    role TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES application_users(user_id),
    task_name TEXT NOT NULL,
    priority INTEGER,
    deadline TIMESTAMP WITH TIME ZONE
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO migration_manager;

INSERT INTO application_users (username, email) VALUES ('admin_user', 'admin@internal.corp');
INSERT INTO companies (company_name, industry) VALUES ('TechCorp', 'Software');
INSERT INTO company_departments (company_id, dept_name) VALUES (1, 'Engineering');
INSERT INTO projects (dept_id, title, budget) VALUES (1, 'Cloud Migration', 500000.00);

INSERT INTO project_tasks (project_id, task_name, priority) 
SELECT project_id, 'Refactor Database', 1 FROM projects WHERE title = 'Cloud Migration';

INSERT INTO project_tasks (project_id, task_name, priority) 
SELECT project_id, 'Optimize Indexes', 2 FROM projects WHERE title = 'Cloud Migration';

INSERT INTO project_tasks (project_id, task_name, priority) 
SELECT project_id, 'Security Patching', 1 FROM projects WHERE title = 'Cloud Migration';

INSERT INTO project_tasks (project_id, task_name, priority) 
SELECT project_id, 'Legacy Code Cleanup', 3 FROM projects WHERE title = 'Cloud Migration';

INSERT INTO project_tasks (project_id, task_name, priority) 
SELECT project_id, 'API Documentation', 4 FROM projects WHERE title = 'Cloud Migration';

INSERT INTO project_tasks (project_id, task_name, priority) 
SELECT project_id, 'Load Testing', 2 FROM projects WHERE title = 'Cloud Migration';

INSERT INTO project_tasks (project_id, task_name, priority) 
SELECT project_id, 'Deployment Automation', 1 FROM projects WHERE title = 'Cloud Migration';

INSERT INTO project_tasks (project_id, task_name, priority) 
SELECT project_id, 'Network Optimization', 3 FROM projects WHERE title = 'Cloud Migration';

INSERT INTO project_tasks (project_id, task_name, priority) 
SELECT project_id, 'Data Sanitization', 5 FROM projects WHERE title = 'Cloud Migration';

INSERT INTO project_tasks (project_id, task_name, priority) 
SELECT project_id, 'User Role Mapping', 2 FROM projects WHERE title = 'Cloud Migration';

INSERT INTO project_tasks (project_id, task_name, priority) 
SELECT project_id, 'Audit Logging', 1 FROM projects WHERE title = 'Cloud Migration';

INSERT INTO project_tasks (project_id, task_name, priority) 
SELECT project_id, 'Frontend Upgrade', 4 FROM projects WHERE title = 'Cloud Migration';

INSERT INTO project_tasks (project_id, task_name, priority) 
SELECT project_id, 'Mobile Support', 3 FROM projects WHERE title = 'Cloud Migration';

INSERT INTO project_tasks (project_id, task_name, priority) 
SELECT project_id, 'Cache Invalidation', 2 FROM projects WHERE title = 'Cloud Migration';

INSERT INTO project_tasks (project_id, task_name, priority) 
SELECT project_id, 'Schema Validation', 1 FROM projects WHERE title = 'Cloud Migration';

INSERT INTO project_tasks (project_id, task_name, priority) 
SELECT project_id, 'External Integration', 5 FROM projects WHERE title = 'Cloud Migration';

INSERT INTO project_tasks (project_id, task_name, priority) 
SELECT project_id, 'Reporting Engine', 4 FROM projects WHERE title = 'Cloud Migration';

INSERT INTO project_tasks (project_id, task_name, priority) 
SELECT project_id, 'User Notification', 3 FROM projects WHERE title = 'Cloud Migration';

INSERT INTO project_tasks (project_id, task_name, priority) 
SELECT project_id, 'Backup Restoration', 1 FROM projects WHERE title = 'Cloud Migration';

INSERT INTO project_tasks (project_id, task_name, priority) 
SELECT project_id, 'Q&A session', 2 FROM projects WHERE title = 'Cloud Migration';

ALTER TABLE application_users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN status TEXT DEFAULT 'pending';
ALTER TABLE company_departments ADD COLUMN manager_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE companies ADD COLUMN website TEXT;
ALTER TABLE project_members ADD COLUMN joined_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE application_users ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE user_profiles ADD COLUMN office_address TEXT;
ALTER TABLE companies ADD COLUMN country TEXT;
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE application_users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level TEXT;
ALTER TABLE company_departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE user_profiles ADD COLUMN skills TEXT;
ALTER TABLE companies ADD COLUMN revenue_scale TEXT;
ALTER TABLE project_members ADD COLUMN access_level TEXT;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE application_users ADD COLUMN middle_name TEXT;
ALTER TABLE projects ADD COLUMN deadline DATE;
ALTER TABLE company_departments ADD COLUMN email_alias TEXT;
ALTER TABLE user_profiles ADD COLUMN birth_date DATE;
ALTER TABLE companies ADD COLUMN head_office TEXT;
ALTER TABLE project_members ADD COLUMN weekly_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE application_users ADD COLUMN display_name TEXT;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE company_departments ADD COLUMN internal_code TEXT;
ALTER TABLE user_profiles ADD COLUMN emergency_contact TEXT;
ALTER TABLE companies ADD COLUMN registration_number TEXT;
ALTER TABLE project_members ADD COLUMN project_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN completed_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE application_users ADD COLUMN nationality TEXT;
ALTER TABLE projects ADD COLUMN visibility TEXT;
ALTER TABLE company_departments ADD COLUMN cost_center TEXT;
ALTER TABLE user_profiles ADD COLUMN social_handle TEXT;
ALTER TABLE companies ADD COLUMN parent_org TEXT;
ALTER TABLE project_members ADD COLUMN contract_type TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE application_users ADD COLUMN password_expiry DATE;
ALTER TABLE projects ADD COLUMN security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE company_departments ADD COLUMN shift_type TEXT;
ALTER TABLE user_profiles ADD COLUMN remote_working BOOLEAN DEFAULT TRUE;
ALTER TABLE companies ADD COLUMN foundation_date DATE;
ALTER TABLE project_members ADD COLUMN payroll_id TEXT;
ALTER TABLE project_tasks ADD COLUMN ticket_reference TEXT;
ALTER TABLE application_users ADD COLUMN preferred_language TEXT;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE company_departments ADD COLUMN building_name TEXT;
ALTER TABLE user_profiles ADD COLUMN license_key TEXT;
ALTER TABLE companies ADD COLUMN stock_symbol TEXT;
ALTER TABLE project_members ADD COLUMN clearance_level TEXT;
ALTER TABLE project_tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE application_users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN cloud_provider TEXT;
ALTER TABLE company_departments ADD COLUMN access_key TEXT;
ALTER TABLE user_profiles ADD COLUMN job_title TEXT;
ALTER TABLE companies ADD COLUMN contact_person TEXT;
ALTER TABLE project_members ADD COLUMN manager_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN feedback TEXT;
ALTER TABLE application_users ADD COLUMN lockout_time TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN environment_type TEXT;
ALTER TABLE company_departments ADD COLUMN department_head_email TEXT;
ALTER TABLE user_profiles ADD COLUMN employment_type TEXT;
ALTER TABLE companies ADD COLUMN fiscal_year_end TEXT;
ALTER TABLE project_members ADD COLUMN availability_status TEXT;
ALTER TABLE project_tasks ADD COLUMN qa_verified BOOLEAN DEFAULT FALSE