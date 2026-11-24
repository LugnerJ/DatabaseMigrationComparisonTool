DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_auth;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS read_only_analyst;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name TEXT NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    password_hash TEXT NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    failed_attempts INTEGER DEFAULT 0
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE NOT NULL,
    end_date DATE,
    owner_id INTEGER REFERENCES users_auth(user_id),
    status TEXT DEFAULT 'pending'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_auth(user_id),
    role TEXT NOT NULL,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(project_id, user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    assigned_to INTEGER REFERENCES users_auth(user_id),
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER DEFAULT 0
);

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_analyst;

INSERT INTO departments (dept_name, dept_code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (dept_name, dept_code) VALUES ('Sales', 'SAL');
INSERT INTO users_auth (username, email, password_hash, dept_id) VALUES ('admin_user', 'admin@corp.com', 'hash_val_1', 1);
INSERT INTO projects (project_name, budget, start_date, owner_id) VALUES ('Alpha', 50000.00, '2023-01-01', 1);

INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Infrastructure Setup', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Database Schema', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'API Design', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Frontend UI', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Load Testing', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Security Review', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'CI/CD Pipeline', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Documentation', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Beta Release', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Production Deployment', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Monitoring Setup', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Bug Fixes', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Feature Request', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'User Feedback', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Scaling Analysis', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Vendor Management', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Legal Compliance', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'HR Coordination', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Financial Audit', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Public Relations', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Marketing Sync', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Sales Training', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Client Onboarding', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Account Setup', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Data Migration', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Cloud Configuration', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Backup Strategy', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'DR Planning', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Audit Trails', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Encryption Implementation', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Access Controls', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Network Security', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Endpoint Protection', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Incident Response', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Threat Modeling', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Risk Assessment', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Policy Drafting', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Process Optimization', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Internal Training', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Knowledge Base', 1);

ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS phone_number TEXT;
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS address TEXT;
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS city TEXT;
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS country TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_level INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS category TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS tags TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS budget_cap NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS office_location TEXT;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS block_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS version_tag TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS severity TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS impact_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS verified_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS verification_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sprint_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS icebox BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS hidden BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS internal_note TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS public_note TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS external_ref_id TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS owner_group_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS created_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS updated_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS last_updated TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS deleted_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS archived_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS lock_version INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS checksum TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sync_status TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS last_sync TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS migration_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS platform TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS environment TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS request_type TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS source_origin TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS log_level TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS session_id TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS user_agent TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS ip_address TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS referrer TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS event_name TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS event_metadata TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS analytics_id TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS campaign_id TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS affiliate_id TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS promo_code TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS currency TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS discount_applied NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS tax_amount NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS shipping_cost NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS total_amount NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS payment_status TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS gateway_ref TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS refund_status TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS chargeback_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS fraud_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS risk_flag BOOLEAN DEFAULT FALSE