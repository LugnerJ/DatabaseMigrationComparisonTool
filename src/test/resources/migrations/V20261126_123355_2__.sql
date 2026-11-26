DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS users_auth;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS dev_user;
CREATE ROLE manager_role;
CREATE ROLE dev_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    tax_identifier TEXT UNIQUE,
    founded_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    registration_city TEXT,
    headquarters_address TEXT,
    contact_email TEXT,
    annual_revenue NUMERIC(15,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    dept_name TEXT NOT NULL,
    manager_name TEXT,
    office_floor INTEGER,
    has_remote_policy BOOLEAN DEFAULT FALSE,
    budget_allocation NUMERIC(12,2),
    internal_code TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES company_departments(dept_id),
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status_label TEXT,
    budget_limit NUMERIC(15,2),
    is_public BOOLEAN DEFAULT FALSE
);
CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    hashed_pass TEXT NOT NULL,
    role_type TEXT,
    last_login TIMESTAMP,
    is_suspended BOOLEAN DEFAULT FALSE,
    failed_attempts INTEGER DEFAULT 0,
    email_address TEXT
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_auth(user_id),
    joined_date DATE,
    role_in_project TEXT,
    hours_allocated NUMERIC(5,1)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    assignee_id INTEGER REFERENCES users_auth(user_id),
    due_date DATE,
    complexity_score INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    task_notes TEXT,
    estimated_effort_days INTEGER
);
GRANT SELECT, INSERT, UPDATE ON companies TO manager_role;
GRANT SELECT, INSERT, UPDATE ON company_departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON companies TO dev_user;
GRANT SELECT ON projects TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO dev_user;
INSERT INTO companies (name, tax_identifier, founded_date, registration_city) VALUES ('Tech Corp', 'TC-9982', '2020-01-01', 'Berlin');
INSERT INTO company_departments (company_id, dept_name, office_floor) VALUES (1, 'Engineering', 2);
INSERT INTO projects (dept_id, title, status_label) VALUES (1, 'Cloud Migration', 'IN_PROGRESS');
INSERT INTO users_auth (username, hashed_pass) VALUES ('admin_user', 'placeholder');
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Setup Kubernetes Cluster', 8);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Database Schema Design', 5);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'API Documentation', 3);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Frontend Setup', 4);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'CI/CD Pipeline', 7);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Unit Testing', 6);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Security Audit', 9);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Load Testing', 5);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'User Auth Implementation', 7);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Logging Setup', 2);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Monitoring Setup', 3);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Redis Integration', 4);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Elasticsearch Setup', 6);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Object Storage Setup', 3);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'CDN Configuration', 2);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'SSL/TLS Setup', 1);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'DNS Management', 1);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Incident Response Plan', 5);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'DR Planning', 6);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Compliance Check', 8);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Access Control Review', 4);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Backup Strategy', 4);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Scalability Analysis', 7);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Cost Optimization', 5);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Vendor Assessment', 3);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Stakeholder Reporting', 2);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Code Review Cycle', 4);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Performance Benchmarking', 6);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Data Migration Script', 9);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Cutover Strategy', 8);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Post-Migration Support', 4);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Legacy Decommissioning', 5);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Training Materials', 3);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Team Handover', 2);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Feedback Collection', 1);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Final Project Sign-off', 2);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Archive Logs', 1);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Remove Temporary Accounts', 1);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Clean Up Storage', 2);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Documentation Finalization', 3);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Post-Mortem Meeting', 2);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Review Success Metrics', 4);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Close Subscriptions', 1);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Final Billing Review', 3);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Update Internal Wiki', 2);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Internal Presentation', 3);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'External Case Study', 4);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Release Press Note', 2);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Thank You Emails', 1);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Project Team Dinner', 1);
ALTER TABLE companies ADD COLUMN last_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE users_auth ADD COLUMN last_login_ip TEXT;
ALTER TABLE companies ADD COLUMN internal_rating INTEGER;
ALTER TABLE company_departments ADD COLUMN is_active_department BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN hours_logged NUMERIC(5,1) DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN priority_label TEXT;
ALTER TABLE projects ADD COLUMN budget_currency TEXT DEFAULT 'USD';
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE users_auth ADD COLUMN authentication_method TEXT;
ALTER TABLE companies ADD COLUMN region_code TEXT;
ALTER TABLE company_departments ADD COLUMN capacity_max INTEGER;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN start_timestamp TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN end_timestamp TIMESTAMP;
ALTER TABLE companies ADD COLUMN website_url TEXT;
ALTER TABLE company_departments ADD COLUMN manager_contact_id INTEGER;
ALTER TABLE projects ADD COLUMN deadline_alert_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE users_auth ADD COLUMN account_expiry_date DATE;
ALTER TABLE companies ADD COLUMN incorporation_country TEXT;
ALTER TABLE company_departments ADD COLUMN building_code TEXT;
ALTER TABLE projects ADD COLUMN target_market TEXT;
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE users_auth ADD COLUMN preferred_language TEXT DEFAULT 'en';
ALTER TABLE companies ADD COLUMN registration_number TEXT;
ALTER TABLE company_departments ADD COLUMN room_number TEXT;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN review_status TEXT;
ALTER TABLE users_auth ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE companies ADD COLUMN bank_account_token TEXT;
ALTER TABLE company_departments ADD COLUMN secondary_contact_name TEXT;
ALTER TABLE projects ADD COLUMN complexity_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE users_auth ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE companies ADD COLUMN legal_entity_type TEXT;
ALTER TABLE company_departments ADD COLUMN primary_service_type TEXT;
ALTER TABLE projects ADD COLUMN phase_name TEXT;
ALTER TABLE project_tasks ADD COLUMN iteration_id INTEGER;
ALTER TABLE users_auth ADD COLUMN session_timeout_minutes INTEGER DEFAULT 30;
ALTER TABLE companies ADD COLUMN industry_sector TEXT;
ALTER TABLE company_departments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN security_classification TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE users_auth ADD COLUMN login_attempts_limit INTEGER DEFAULT 5;
ALTER TABLE companies ADD COLUMN stock_ticker_symbol TEXT;
ALTER TABLE company_departments ADD COLUMN supervisor_email TEXT;
ALTER TABLE projects ADD COLUMN project_scope TEXT;
ALTER TABLE project_tasks ADD COLUMN owner_id INTEGER;
ALTER TABLE users_auth ADD COLUMN account_status_label TEXT;