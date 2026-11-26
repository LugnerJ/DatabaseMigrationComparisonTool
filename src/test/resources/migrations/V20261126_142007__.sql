DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_user_alpha;
DROP USER IF EXISTS service_user_beta;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITHOUT TIME ZONE,
    bio TEXT,
    profile_color VARCHAR(7),
    notification_preference BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    department_code VARCHAR(50),
    preferred_language VARCHAR(10) DEFAULT 'en'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    is_archived BOOLEAN DEFAULT FALSE,
    priority_rank INTEGER,
    tags VARCHAR(255),
    client_name VARCHAR(255)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description VARCHAR(100),
    joined_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    hourly_rate NUMERIC(10, 2),
    contract_status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP WITHOUT TIME ZONE,
    completion_percentage INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_flagged BOOLEAN DEFAULT FALSE,
    category_label VARCHAR(100),
    dependency_task_id INTEGER
);

CREATE USER service_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user_alpha;

GRANT SELECT ON users TO service_user_beta;
GRANT SELECT ON projects TO service_user_beta;
GRANT SELECT ON project_members TO service_user_beta;
GRANT SELECT ON project_tasks TO service_user_beta;

ALTER TABLE users ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN IF NOT EXISTS office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN IF NOT EXISTS timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN IF NOT EXISTS login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS external_reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_quota_gb INTEGER DEFAULT 10;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS encryption_key_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS audit_log_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archive_date TIMESTAMP WITHOUT TIME ZONE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS clearance_level INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS access_start_date DATE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS access_end_date DATE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS daily_report_email BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS effort_estimate_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sprint_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS phase_name VARCHAR(50);

INSERT INTO users (username, email, bio) VALUES ('admin_user', 'admin@system.local', 'System Administrator Account');
INSERT INTO projects (project_name, status) VALUES ('Initial System Setup', 'Active');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (1, 1, 'Manager');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Database Initialization', 'Perform initial schema migration');

INSERT INTO users (username, email, bio) VALUES ('user_dev_01', 'dev01@company.com', 'Primary Developer');
INSERT INTO users (username, email, bio) VALUES ('user_dev_02', 'dev02@company.com', 'Secondary Developer');
INSERT INTO users (username, email, bio) VALUES ('user_qa_01', 'qa01@company.com', 'QA Lead');
INSERT INTO users (username, email, bio) VALUES ('user_manager_01', 'mgr01@company.com', 'Project Lead');

INSERT INTO projects (project_name, status, budget) VALUES ('Cloud Migration', 'Planning', 50000.00);
INSERT INTO projects (project_name, status, budget) VALUES ('Security Audit', 'In Progress', 25000.00);

INSERT INTO project_members (project_id, user_id, role_description) VALUES (2, 2, 'Lead Architect');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (2, 3, 'DevOps Engineer');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (3, 4, 'Compliance Officer');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (3, 5, 'Project Manager');

INSERT INTO project_tasks (project_id, task_name, assigned_user_id) VALUES (2, 'AWS Configuration', 2);
INSERT INTO project_tasks (project_id, task_name, assigned_user_id) VALUES (2, 'Kubernetes Setup', 3);
INSERT INTO project_tasks (project_id, task_name, assigned_user_id) VALUES (3, 'Log Review', 4);
INSERT INTO project_tasks (project_id, task_name, assigned_user_id) VALUES (3, 'Compliance Mapping', 5);

UPDATE users SET department_code = 'ENG' WHERE username LIKE 'user_dev%';
UPDATE users SET department_code = 'QA' WHERE username = 'user_qa_01';
UPDATE users SET department_code = 'MGT' WHERE username = 'user_manager_01';

UPDATE projects SET is_archived = TRUE WHERE status = 'Completed';
UPDATE projects SET tags = 'cloud,aws,docker' WHERE project_name = 'Cloud Migration';
UPDATE projects SET tags = 'security,iso27001' WHERE project_name = 'Security Audit';

UPDATE project_tasks SET completion_percentage = 50 WHERE assigned_user_id = 2;
UPDATE project_tasks SET completion_percentage = 10 WHERE assigned_user_id = 3;
UPDATE project_tasks SET completion_percentage = 80 WHERE assigned_user_id = 4;
UPDATE project_tasks SET completion_percentage = 0 WHERE assigned_user_id = 5;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM service_user_beta;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO service_user_beta;