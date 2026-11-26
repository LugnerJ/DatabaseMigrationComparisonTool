DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS application_user_db;
CREATE USER application_user_db WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_system (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    account_status VARCHAR(50) DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    is_admin BOOLEAN DEFAULT FALSE,
    profile_bio TEXT,
    preferred_language VARCHAR(10) DEFAULT 'en',
    timezone VARCHAR(100) DEFAULT 'UTC',
    security_level INTEGER DEFAULT 1,
    failed_attempts INTEGER DEFAULT 0,
    mfa_enabled BOOLEAN DEFAULT FALSE,
    secondary_email VARCHAR(255)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    client_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER REFERENCES users_system(user_id),
    department_code VARCHAR(10),
    priority_level INTEGER DEFAULT 1,
    tags TEXT[],
    last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    external_reference_id VARCHAR(100),
    confidentiality_level VARCHAR(20) DEFAULT 'public'
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role_name VARCHAR(100),
    joined_date DATE,
    contribution_rate NUMERIC(5, 2),
    is_lead BOOLEAN DEFAULT FALSE,
    work_hours_weekly INTEGER,
    access_token VARCHAR(255),
    notification_preference VARCHAR(50),
    is_remote BOOLEAN DEFAULT TRUE,
    contract_type VARCHAR(50),
    leave_date DATE,
    performance_rating INTEGER,
    remarks TEXT
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_system(user_id),
    task_title VARCHAR(255),
    task_description TEXT,
    due_date DATE,
    status VARCHAR(50),
    complexity_score INTEGER,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    is_recurring BOOLEAN DEFAULT FALSE,
    dependency_id INTEGER,
    created_by_user INTEGER,
    priority_weight INTEGER,
    completion_percentage INTEGER
);
INSERT INTO users_system (user_id, username, email) VALUES (1, 'admin_user', 'admin@corp.internal');
GRANT SELECT, INSERT, UPDATE, DELETE ON users_system TO application_user_db;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user_db;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user_db;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user_db;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS office_location VARCHAR(100);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS encryption_key VARCHAR(512);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS session_timeout_min INTEGER;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS hardware_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS category VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS financial_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS vendor_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_audit_required BOOLEAN;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS governance_policy_version VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS qa_verified BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sprint_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS documentation_url TEXT;
INSERT INTO projects (project_id, project_name, budget) VALUES (101, 'Migration Alpha', 50000.00);
INSERT INTO projects (project_id, project_name, budget) VALUES (102, 'Data Sync Beta', 75000.00);
INSERT INTO projects (project_id, project_name, budget) VALUES (103, 'Network Omega', 120000.00);
INSERT INTO projects (project_id, project_name, budget) VALUES (104, 'Security Gamma', 45000.00);
INSERT INTO projects (project_id, project_name, budget) VALUES (105, 'Cloud Delta', 95000.00);
INSERT INTO project_tasks (task_id, project_id, task_title, status) VALUES (1001, 101, 'Cleanup Schemas', 'pending');
INSERT INTO project_tasks (task_id, project_id, task_title, status) VALUES (1002, 101, 'Update Privileges', 'pending');
INSERT INTO project_tasks (task_id, project_id, task_title, status) VALUES (1003, 102, 'Export Records', 'in_progress');
INSERT INTO project_tasks (task_id, project_id, task_title, status) VALUES (1004, 103, 'Configure Routing', 'pending');
INSERT INTO project_tasks (task_id, project_id, task_title, status) VALUES (1005, 105, 'Provision Storage', 'completed');
UPDATE projects SET is_active = TRUE WHERE project_id IN (101, 102, 103, 104, 105);
UPDATE users_system SET is_admin = TRUE WHERE username = 'admin_user';
UPDATE project_tasks SET priority_weight = 10 WHERE status = 'pending';
UPDATE project_tasks SET priority_weight = 5 WHERE status = 'in_progress';
UPDATE project_tasks SET priority_weight = 1 WHERE status = 'completed';
INSERT INTO project_members (member_id, project_id, user_id, role_name) VALUES (501, 101, 1, 'Lead Architect');
INSERT INTO project_members (member_id, project_id, user_id, role_name) VALUES (502, 102, 1, 'Data Engineer');
INSERT INTO project_members (member_id, project_id, user_id, role_name) VALUES (503, 103, 1, 'Network Analyst');
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS recovery_question VARCHAR(255);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS recovery_answer VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_score INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS approval_required BOOLEAN;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS escalation_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS automated_test_result TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS version_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS requires_manual_review BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS audit_trail_id VARCHAR(100);
INSERT INTO users_system (user_id, username, email) VALUES (2, 'guest_one', 'guest1@corp.internal');
INSERT INTO users_system (user_id, username, email) VALUES (3, 'guest_two', 'guest2@corp.internal');
INSERT INTO users_system (user_id, username, email) VALUES (4, 'guest_three', 'guest3@corp.internal');
INSERT INTO users_system (user_id, username, email) VALUES (5, 'guest_four', 'guest4@corp.internal');
UPDATE project_tasks SET actual_hours = 12.5 WHERE task_id = 1005;
UPDATE project_tasks SET actual_hours = 0 WHERE task_id = 1001;
UPDATE project_tasks SET actual_hours = 4.0 WHERE task_id = 1002;
UPDATE project_tasks SET actual_hours = 22.0 WHERE task_id = 1003;
UPDATE project_tasks SET actual_hours = 8.5 WHERE task_id = 1004;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS deployment_target VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS maintenance_window_start TIME;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS maintenance_window_end TIME;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS owner_group VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS notification_channel VARCHAR(100);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS emergency_contact_name VARCHAR(255);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS emergency_contact_phone VARCHAR(20);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS primary_language VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS certifications TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS internal_rating INTEGER;
INSERT INTO projects (project_id, project_name, budget) VALUES (201, 'Maintenance A', 10000.00);
INSERT INTO projects (project_id, project_name, budget) VALUES (202, 'Maintenance B', 15000.00);
INSERT INTO projects (project_id, project_name, budget) VALUES (203, 'Maintenance C', 20000.00);
INSERT INTO projects (project_id, project_name, budget) VALUES (204, 'Maintenance D', 25000.00);
INSERT INTO projects (project_id, project_name, budget) VALUES (205, 'Maintenance E', 30000.00);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS temp_password VARCHAR(255);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS password_expiry_date DATE;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS lock_date TIMESTAMP;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS previous_password_hash VARCHAR(512);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS theme_preference VARCHAR(20);
UPDATE project_members SET internal_rating = 5 WHERE project_id = 101;
UPDATE project_members SET internal_rating = 4 WHERE project_id = 102;
UPDATE project_members SET internal_rating = 3 WHERE project_id = 103;
UPDATE project_tasks SET completion_percentage = 100 WHERE task_id = 1005;
UPDATE project_tasks SET completion_percentage = 0 WHERE task_id = 1001;
UPDATE project_tasks SET completion_percentage = 50 WHERE task_id = 1003;
UPDATE project_tasks SET completion_percentage = 10 WHERE task_id = 1002;
UPDATE project_tasks SET completion_percentage = 25 WHERE task_id = 1004;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM application_user_db;
GRANT SELECT ON users_system TO application_user_db;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user_db;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user_db;
GRANT SELECT ON project_members TO application_user_db;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_status_change TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS version_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS regulatory_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS service_level_agreement VARCHAR(50)