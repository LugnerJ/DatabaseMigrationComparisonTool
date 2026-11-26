DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS migration_admin;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'pending',
    preferred_language VARCHAR(10),
    login_count INTEGER DEFAULT 0,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    archive_status BOOLEAN DEFAULT FALSE,
    department_code VARCHAR(20)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    access_level INTEGER DEFAULT 1,
    notes TEXT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    task_details TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    status VARCHAR(50) DEFAULT 'todo',
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_flagged BOOLEAN DEFAULT FALSE,
    sequence_order INTEGER
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO migration_admin;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN last_password_reset TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN email_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN security_question_hash VARCHAR(255);
ALTER TABLE users ADD COLUMN security_answer_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN location_region VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN encryption_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN client_identifier VARCHAR(100);
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(50);
ALTER TABLE projects ADD COLUMN server_cluster_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN permission_token VARCHAR(255);
ALTER TABLE project_members ADD COLUMN expiration_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN approval_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN assigned_department VARCHAR(100);
ALTER TABLE project_members ADD COLUMN mentor_id INTEGER;
ALTER TABLE project_members ADD COLUMN work_shift VARCHAR(50);
ALTER TABLE project_members ADD COLUMN remote_access_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN ip_restriction_range VARCHAR(50);
ALTER TABLE project_members ADD COLUMN audit_log_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN automated_test_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resource_group VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sync_provider VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN metadata_tags VARCHAR(500);
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@internal.local');
INSERT INTO projects (name, owner_id) VALUES ('Core Migration', 1);
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Initial Setup');
UPDATE users SET is_active = TRUE WHERE username = 'admin_user';
UPDATE projects SET is_public = TRUE WHERE name = 'Core Migration';
UPDATE project_tasks SET status = 'in_progress' WHERE title = 'Initial Setup';
INSERT INTO users (username, email) VALUES ('dev_user', 'dev@internal.local');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'developer');
UPDATE projects SET department_code = 'ENG' WHERE name = 'Core Migration';
UPDATE users SET preferred_language = 'en-US' WHERE username = 'dev_user';
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Write Documentation', 2);
UPDATE project_tasks SET estimated_hours = 10.5 WHERE title = 'Write Documentation';
INSERT INTO projects (name) VALUES ('Backup System');
UPDATE projects SET category = 'Infrastructure' WHERE name = 'Backup System';
INSERT INTO users (username, email) VALUES ('support_user', 'support@internal.local');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'viewer');
UPDATE users SET account_status = 'verified' WHERE username = 'support_user';
UPDATE projects SET priority_level = 5 WHERE name = 'Backup System';
ALTER TABLE users ADD COLUMN last_audit_id INTEGER;
ALTER TABLE users ADD COLUMN failure_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN locked_until TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN replication_factor INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN data_retention_days INTEGER DEFAULT 365;
ALTER TABLE projects ADD COLUMN last_backup_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN quality_gate_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN code_review_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN verification_hash VARCHAR(256);
INSERT INTO users (username, email) VALUES ('manager', 'mgr@internal.local');
INSERT INTO projects (name, owner_id) VALUES ('Strategy 2024', 4);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (2, 'Review Audit Logs', 3);
UPDATE project_tasks SET status = 'completed' WHERE title = 'Review Audit Logs';
UPDATE projects SET budget = 50000.00 WHERE name = 'Strategy 2024';
UPDATE project_members SET role = 'lead' WHERE role = 'developer';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'manager';
UPDATE projects SET archive_status = FALSE WHERE name = 'Strategy 2024';
UPDATE project_tasks SET is_flagged = TRUE WHERE project_id = 1;
UPDATE projects SET updated_at = CURRENT_TIMESTAMP WHERE name = 'Core Migration';