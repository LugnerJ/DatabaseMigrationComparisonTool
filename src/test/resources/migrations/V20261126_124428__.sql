DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS users_system;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_data TEXT,
    full_name VARCHAR(200)
);

CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users_system(user_id),
    role_title VARCHAR(50),
    department_code VARCHAR(10),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget_limit NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status_code VARCHAR(20),
    metadata_info TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_system(user_id),
    task_description TEXT,
    priority_level INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users_system(user_id),
    comment_text TEXT,
    timestamp_created TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    member_id INTEGER REFERENCES team_members(member_id),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    allocation_percentage INTEGER
);

INSERT INTO users_system (username, email, full_name) VALUES ('admin_user', 'admin@corp.com', 'System Administrator');
INSERT INTO users_system (username, email, full_name) VALUES ('dev_lead', 'lead@corp.com', 'Lead Developer');
INSERT INTO projects (project_name, budget_limit, status_code) VALUES ('Alpha Migration', 50000.00, 'IN_PROGRESS');
INSERT INTO projects (project_name, budget_limit, status_code) VALUES ('Beta Integration', 75000.00, 'PLANNED');

GRANT SELECT, INSERT, UPDATE ON users_system TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON users_system TO analyst_user;
GRANT SELECT ON projects TO analyst_user;

ALTER TABLE users_system ADD COLUMN IF NOT EXISTS last_login_ip VARCHAR(45);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS failed_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_score INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS tags TEXT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS category_name VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS is_lead BOOLEAN DEFAULT FALSE;

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_name VARCHAR(100),
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    affected_table VARCHAR(50),
    details TEXT
);

INSERT INTO audit_logs (event_name, affected_table, details) VALUES ('INIT', 'schema', 'Database structure initialized');
INSERT INTO audit_logs (event_name, affected_table, details) VALUES ('ROLE_CREATION', 'auth', 'Manager and Analyst roles configured');

ALTER TABLE projects ADD COLUMN IF NOT EXISTS owner_id INTEGER REFERENCES users_system(user_id);
ALTER TABLE team_members ADD COLUMN IF NOT EXISTS contact_phone VARCHAR(20);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS difficulty_rating INTEGER;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS internal_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS audit_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

UPDATE projects SET budget_limit = budget_limit * 1.1 WHERE status_code = 'IN_PROGRESS';
UPDATE users_system SET is_active = TRUE WHERE username = 'admin_user';

GRANT ALL PRIVILEGES ON TABLE users_system TO manager_role;
GRANT ALL PRIVILEGES ON TABLE tasks TO manager_role;
GRANT ALL PRIVILEGES ON TABLE projects TO manager_role;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS documentation_link TEXT;
ALTER TABLE team_members ADD COLUMN IF NOT EXISTS performance_rating DECIMAL(3, 2);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS version_number INTEGER DEFAULT 1;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS theme_preference VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS internal_notes TEXT;

CREATE TABLE system_parameters (
    param_id SERIAL PRIMARY KEY,
    param_key VARCHAR(100) UNIQUE,
    param_value TEXT
);

INSERT INTO system_parameters (param_key, param_value) VALUES ('MAX_RETRIES', '5');
INSERT INTO system_parameters (param_key, param_value) VALUES ('SESSION_TIMEOUT', '3600');
INSERT INTO system_parameters (param_key, param_value) VALUES ('MAINTENANCE_MODE', 'FALSE');

ALTER TABLE projects ADD COLUMN IF NOT EXISTS created_by INTEGER REFERENCES users_system(user_id);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS last_modified_by INTEGER REFERENCES users_system(user_id);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS edited_at TIMESTAMP;
ALTER TABLE team_members ADD COLUMN IF NOT EXISTS office_location VARCHAR(100);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS recovery_email VARCHAR(255);

GRANT SELECT ON audit_logs TO analyst_user;
GRANT SELECT ON system_parameters TO analyst_user;

ALTER TABLE users_system ADD COLUMN IF NOT EXISTS subscription_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_factor INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS block_reason TEXT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS active_flag BOOLEAN DEFAULT TRUE;

CREATE TABLE data_backups (
    backup_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    row_count INTEGER,
    backup_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE users_system ADD COLUMN IF NOT EXISTS bio_text TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archived_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS dependencies_json TEXT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS attachment_path TEXT;
ALTER TABLE team_members ADD COLUMN IF NOT EXISTS certifications TEXT;

GRANT SELECT, INSERT ON data_backups TO manager_role;

ALTER TABLE system_parameters ADD COLUMN IF NOT EXISTS description TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS target_audience VARCHAR(100);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS estimated_cost NUMERIC(12, 2);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS avatar_url TEXT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS hours_worked NUMERIC(10, 2);

ALTER TABLE projects ADD COLUMN IF NOT EXISTS visibility_level INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS sequence_index INTEGER;
ALTER TABLE team_members ADD COLUMN IF NOT EXISTS employment_type VARCHAR(50);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS timezone_offset INTEGER;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS log_level VARCHAR(20);