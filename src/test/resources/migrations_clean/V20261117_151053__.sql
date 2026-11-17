DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_projects;
DROP TABLE IF EXISTS internal_users;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE internal_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    account_created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    last_login_date TIMESTAMP WITH TIME ZONE,
    failed_login_attempts INTEGER DEFAULT 0,
    preferred_language VARCHAR(10) DEFAULT 'en'
);

CREATE TABLE system_projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(500) NOT NULL,
    owner_user_id INTEGER REFERENCES internal_users(user_id),
    budget_allocation NUMERIC(15, 2),
    start_date DATE,
    estimated_end_date DATE,
    project_status VARCHAR(50),
    department_code VARCHAR(20),
    is_public BOOLEAN DEFAULT FALSE,
    security_clearance_level INTEGER DEFAULT 0
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES internal_users(user_id),
    bio_text TEXT,
    phone_number VARCHAR(30),
    office_location VARCHAR(100),
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(30),
    avatar_url VARCHAR(2048),
    date_of_birth DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES system_projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    priority_rank INTEGER,
    assigned_to_user_id INTEGER REFERENCES internal_users(user_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(5, 1)
);

CREATE ROLE analyst_role;
CREATE ROLE manager_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON internal_users TO analyst_role;
GRANT SELECT ON system_projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;

GRANT SELECT, INSERT, UPDATE ON system_projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_role;

GRANT analyst_role TO app_user;

INSERT INTO internal_users (username, email_address, access_level) VALUES ('admin_user', 'admin@internal.corp', 99);
INSERT INTO internal_users (username, email_address, access_level) VALUES ('staff_user', 'staff@internal.corp', 1);

INSERT INTO system_projects (project_name, owner_user_id, budget_allocation, start_date, project_status) 
VALUES ('Migration Alpha', 1, 50000.00, '2023-01-01', 'ACTIVE');
INSERT INTO system_projects (project_name, owner_user_id, budget_allocation, start_date, project_status) 
VALUES ('Optimization Beta', 2, 75000.50, '2023-06-15', 'PENDING');

INSERT INTO user_profiles (user_id, bio_text, office_location) VALUES (1, 'Lead Database Architect', 'Floor 5, Room 501');
INSERT INTO user_profiles (user_id, bio_text, office_location) VALUES (2, 'Junior Systems Analyst', 'Floor 2, Room 204');

INSERT INTO project_tasks (project_id, task_title, priority_rank, assigned_to_user_id, estimated_hours) VALUES (1, 'Schema Refactoring', 1, 1, 40.0);
INSERT INTO project_tasks (project_id, task_title, priority_rank, assigned_to_user_id, estimated_hours) VALUES (1, 'Backup Verification', 2, 2, 10.5);
INSERT INTO project_tasks (project_id, task_title, priority_rank, assigned_to_user_id, estimated_hours) VALUES (2, 'Query Tuning', 1, 2, 25.0);

ALTER TABLE internal_users ADD COLUMN IF NOT EXISTS salt_value VARCHAR(128);
ALTER TABLE internal_users ADD COLUMN IF NOT EXISTS mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE internal_users ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE internal_users ADD COLUMN IF NOT EXISTS timezone_offset VARCHAR(10);
ALTER TABLE internal_users ADD COLUMN IF NOT EXISTS password_hash_algorithm VARCHAR(20) DEFAULT 'sha256';

ALTER TABLE system_projects ADD COLUMN IF NOT EXISTS internal_notes TEXT;
ALTER TABLE system_projects ADD COLUMN IF NOT EXISTS category_id INTEGER;
ALTER TABLE system_projects ADD COLUMN IF NOT EXISTS archival_date DATE;
ALTER TABLE system_projects ADD COLUMN IF NOT EXISTS compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE system_projects ADD COLUMN IF NOT EXISTS audit_trail_id VARCHAR(64);

ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependencies_list TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS resolution_date TIMESTAMP WITH TIME ZONE;

INSERT INTO internal_users (username, email_address, access_level) VALUES ('bot_user', 'bot@internal.corp', 0);
INSERT INTO system_projects (project_name, owner_user_id, budget_allocation, project_status) VALUES ('Automated Cleanup', 3, 0.00, 'SCHEDULED');
INSERT INTO project_tasks (project_id, task_title, priority_rank, assigned_to_user_id, estimated_hours) VALUES (3, 'Log Rotation', 5, 3, 1.0);

ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS profile_picture_blob BYTEA;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS linkedin_url VARCHAR(500);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS twitter_handle VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS job_title VARCHAR(150);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS department_id INTEGER;

COMMENT ON TABLE internal_users IS 'Core registry of all authenticated system users.';
COMMENT ON TABLE system_projects IS 'Repository for project management metadata.';
COMMENT ON TABLE user_profiles IS 'Extended information for user identity and contact details.';
COMMENT ON TABLE project_tasks IS 'Granular list of action items tied to projects.';

CREATE INDEX idx_project_owner ON system_projects(owner_user_id);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to_user_id);
CREATE INDEX idx_user_email ON internal_users(email_address);
CREATE INDEX idx_project_status ON system_projects(project_status);
CREATE INDEX idx_task_completion ON project_tasks(is_completed);

UPDATE internal_users SET is_active = TRUE WHERE username = 'admin_user';
UPDATE system_projects SET project_status = 'COMPLETED' WHERE project_name = 'Migration Alpha';
UPDATE project_tasks SET is_completed = TRUE WHERE task_title = 'Schema Refactoring';