DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_auth;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    headquarters_city VARCHAR(100),
    established_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    budget_limit NUMERIC(15, 2),
    region_code INTEGER,
    office_floor INTEGER,
    managed_by_user_id INTEGER
);
CREATE TABLE users_auth (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) DEFAULT 'iAmAHighlySecure!Password!1',
    department_id INTEGER REFERENCES departments(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    is_admin BOOLEAN DEFAULT FALSE,
    account_status VARCHAR(20) DEFAULT 'active',
    failed_login_attempts INTEGER DEFAULT 0
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    total_estimated_hours INTEGER,
    owner_id INTEGER REFERENCES users_auth(id),
    department_id INTEGER REFERENCES departments(id),
    client_name VARCHAR(255),
    is_confidential BOOLEAN DEFAULT FALSE,
    archived BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_details (
    project_id INTEGER PRIMARY KEY REFERENCES projects(id),
    technical_specifications TEXT,
    meeting_link VARCHAR(2048),
    documentation_path VARCHAR(2048),
    internal_notes TEXT,
    risk_assessment_score INTEGER,
    audit_log_reference VARCHAR(100),
    qa_contact_name VARCHAR(100),
    is_billable BOOLEAN DEFAULT TRUE,
    contract_value_usd NUMERIC(15, 2)
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_auth(id),
    role_assigned VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    weekly_hours_allocation INTEGER
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assignee_id INTEGER REFERENCES users_auth(id),
    task_name VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    progress_percentage INTEGER DEFAULT 0,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_rating INTEGER,
    parent_task_id INTEGER
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
INSERT INTO departments (name, code, headquarters_city, established_date) VALUES ('Research', 'RES01', 'New York', '2020-01-01');
INSERT INTO departments (name, code, headquarters_city, established_date) VALUES ('Engineering', 'ENG01', 'San Francisco', '2019-05-15');
INSERT INTO users_auth (username, email, department_id) VALUES ('admin_user', 'admin@example.com', 1);
INSERT INTO users_auth (username, email, department_id) VALUES ('analyst_01', 'analyst@example.com', 2);
INSERT INTO projects (title, description, owner_id, department_id) VALUES ('Infrastructure Update', 'General maintenance', 1, 2);
INSERT INTO projects (title, description, owner_id, department_id) VALUES ('AI Research', 'Machine learning initiative', 1, 1);
INSERT INTO project_tasks (project_id, assignee_id, task_name, status) VALUES (1, 2, 'Server Patching', 'in_progress');
INSERT INTO project_tasks (project_id, assignee_id, task_name, status) VALUES (2, 1, 'Data Cleaning', 'pending');
ALTER TABLE users_auth ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users_auth ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(2048);
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_completion_date DATE;
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (2, 2, 'Data Scientist');
INSERT INTO project_details (project_id, risk_assessment_score) VALUES (1, 5);
INSERT INTO project_details (project_id, risk_assessment_score) VALUES (2, 8);
UPDATE users_auth SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET status = 'active' WHERE title = 'Infrastructure Update';
UPDATE projects SET status = 'in_development' WHERE title = 'AI Research';
UPDATE project_tasks SET priority_label = 'high' WHERE task_name = 'Server Patching';
UPDATE project_tasks SET priority_label = 'medium' WHERE task_name = 'Data Cleaning';
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_building_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN migration_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN owner_team_name VARCHAR(100);
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN vacation_mode BOOLEAN DEFAULT FALSE;
INSERT INTO departments (name, code, headquarters_city) VALUES ('Human Resources', 'HR01', 'Chicago');
INSERT INTO users_auth (username, email, department_id) VALUES ('hr_manager', 'hr@example.com', 3);
UPDATE departments SET contact_email = 'res@corp.com' WHERE code = 'RES01';
UPDATE departments SET contact_email = 'eng@corp.com' WHERE code = 'ENG01';
UPDATE departments SET contact_email = 'hr@corp.com' WHERE code = 'HR01';
INSERT INTO project_tasks (project_id, task_name, status, priority_label) VALUES (1, 'Backups', 'not_started', 'high');
INSERT INTO project_tasks (project_id, task_name, status, priority_label) VALUES (2, 'Model Training', 'pending', 'critical');
ALTER TABLE users_auth ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE users_auth ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN time_spent_minutes INTEGER;
UPDATE users_auth SET job_title = 'System Architect' WHERE username = 'admin_user';
UPDATE users_auth SET job_title = 'Junior Analyst' WHERE username = 'analyst_01';
UPDATE projects SET category = 'Internal' WHERE title = 'Infrastructure Update';
UPDATE projects SET category = 'Innovation' WHERE title = 'AI Research';
UPDATE project_tasks SET time_spent_minutes = 120 WHERE task_name = 'Server Patching';
UPDATE project_tasks SET time_spent_minutes = 45 WHERE task_name = 'Data Cleaning';
INSERT INTO project_members (project_id, user_id, role_assigned, weekly_hours_allocation) VALUES (1, 2, 'Observer', 10);
INSERT INTO project_members (project_id, user_id, role_assigned, weekly_hours_allocation) VALUES (2, 1, 'Lead Researcher', 40);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE project_tasks ADD COLUMN tag_list VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE project_details ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_details ADD COLUMN approval_signature VARCHAR(255);
INSERT INTO departments (name, code, headquarters_city) VALUES ('Operations', 'OPS01', 'Austin');
INSERT INTO users_auth (username, email, department_id) VALUES ('ops_admin', 'ops@example.com', 4);
UPDATE projects SET budget_currency = 'USD' WHERE id = 1;
UPDATE projects SET budget_currency = 'EUR' WHERE id = 2;
UPDATE project_tasks SET tag_list = 'security,infra' WHERE task_name = 'Server Patching';
UPDATE project_tasks SET tag_list = 'ml,research' WHERE task_name = 'Data Cleaning';
UPDATE project_details SET verification_status = 'verified' WHERE project_id = 1;
UPDATE project_details SET verification_status = 'pending' WHERE project_id = 2;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN weekly_meeting_day VARCHAR(15);
ALTER TABLE users_auth ADD COLUMN access_key VARCHAR(100);
ALTER TABLE users_auth ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN lifecycle_stage VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependencies_list VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN resolution_code VARCHAR(20);
UPDATE departments SET weekly_meeting_day = 'Monday' WHERE code = 'RES01';
UPDATE departments SET weekly_meeting_day = 'Tuesday' WHERE code = 'ENG01';
UPDATE departments SET weekly_meeting_day = 'Wednesday' WHERE code = 'HR01';
UPDATE departments SET weekly_meeting_day = 'Friday' WHERE code = 'OPS01';
UPDATE projects SET lifecycle_stage = 'initiation' WHERE id = 1;
UPDATE projects SET lifecycle_stage = 'execution' WHERE id = 2;
UPDATE project_tasks SET resolution_code = 'FIXED' WHERE task_name = 'Server Patching';
UPDATE project_tasks SET resolution_code = 'OPEN' WHERE task_name = 'Data Cleaning';
ALTER TABLE project_tasks ADD COLUMN attachment_reference_url VARCHAR(2048);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN client_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN department_head_id INTEGER;
ALTER TABLE users_auth ADD COLUMN office_room_number VARCHAR(10);
ALTER TABLE users_auth ADD COLUMN emergency_contact VARCHAR(255);
UPDATE projects SET compliance_level = 'SOC2' WHERE id = 1;
UPDATE projects SET compliance_level = 'GDPR' WHERE id = 2;
UPDATE users_auth SET office_room_number = 'A101' WHERE username = 'admin_user';
UPDATE users_auth SET office_room_number = 'B202' WHERE username = 'analyst_01';
UPDATE users_auth SET office_room_number = 'C303' WHERE username = 'hr_manager';
INSERT INTO project_members (project_id, user_id, role_assigned, is_lead) VALUES (1, 1, 'Manager', TRUE);
INSERT INTO project_members (project_id, user_id, role_assigned, is_lead) VALUES (2, 2, 'Lead Data Scientist', TRUE);
INSERT INTO project_tasks (project_id, task_name, status, is_completed) VALUES (1, 'Documentation', 'completed', TRUE);
INSERT INTO project_tasks (project_id, task_name, status, is_completed) VALUES (2, 'Review', 'completed', TRUE);
ALTER TABLE departments ADD COLUMN website_url VARCHAR(2048);
ALTER TABLE departments ADD COLUMN public_contact_phone VARCHAR(30);
ALTER TABLE project_details ADD COLUMN encryption_standard VARCHAR(50);
ALTER TABLE project_details ADD COLUMN storage_region VARCHAR(50);
UPDATE departments SET website_url = 'https://res.company.com' WHERE code = 'RES01';
UPDATE departments SET website_url = 'https://eng.company.com' WHERE code = 'ENG01';
UPDATE departments SET website_url = 'https://hr.company.com' WHERE code = 'HR01';
UPDATE departments SET website_url = 'https://ops.company.com' WHERE code = 'OPS01';
UPDATE project_details SET encryption_standard = 'AES-256' WHERE project_id = 1;
UPDATE project_details SET encryption_standard = 'RSA-4096' WHERE project_id = 2;
UPDATE project_details SET storage_region = 'US-EAST-1' WHERE project_id = 1;
UPDATE project_details SET storage_region = 'EU-CENTRAL-1' WHERE project_id = 2