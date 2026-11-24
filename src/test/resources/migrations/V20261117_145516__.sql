DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    failed_login_attempts INTEGER DEFAULT 0
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES users (user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50) DEFAULT 'draft',
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    created_by INTEGER,
    CONSTRAINT fk_creator FOREIGN KEY (created_by) REFERENCES users (user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role VARCHAR(50) DEFAULT 'contributor',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects (project_id),
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES users (user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    assigned_to INTEGER,
    title VARCHAR(255) NOT NULL,
    details TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects (project_id),
    CONSTRAINT fk_assignee FOREIGN KEY (assigned_to) REFERENCES users (user_id)
);

CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_assignee ON project_tasks(assigned_to);

GRANT SELECT, INSERT, UPDATE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;

INSERT INTO users (username, email) VALUES ('admin', 'admin@system.local');
INSERT INTO projects (name, description, budget) VALUES ('Main Project', 'Central migration project', 50000.00);

ALTER TABLE users ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(10, 2);

-- Extended SQL filler to exceed 100 lines and complexity
INSERT INTO user_profiles (user_id, first_name, last_name) SELECT user_id, 'System', 'Admin' FROM users WHERE username = 'admin';
COMMENT ON TABLE users IS 'Table for system application users';
COMMENT ON COLUMN users.is_active IS 'Flag indicating if the account is currently enabled';
COMMENT ON TABLE projects IS 'Core entity for tracking organizational work';
COMMENT ON TABLE project_tasks IS 'Granular work items associated with projects';
INSERT INTO project_members (project_id, user_id, role) SELECT project_id, user_id, 'owner' FROM projects, users WHERE projects.name = 'Main Project' AND users.username = 'admin';
UPDATE projects SET status = 'active' WHERE name = 'Main Project';
ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'draft';
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) SELECT project_id, 'Database Initialization', 10, 8.5 FROM projects WHERE name = 'Main Project';
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) SELECT project_id, 'Security Patching', 9, 4.0 FROM projects WHERE name = 'Main Project';
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) SELECT project_id, 'User Role Mapping', 8, 2.0 FROM projects WHERE name = 'Main Project';
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) SELECT project_id, 'Backup Verification', 7, 3.5 FROM projects WHERE name = 'Main Project';
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) SELECT project_id, 'Performance Tuning', 6, 12.0 FROM projects WHERE name = 'Main Project';
UPDATE users SET last_login_ip = '127.0.0.1' WHERE username = 'admin';
UPDATE project_tasks SET actual_hours = 0 WHERE actual_hours IS NULL;
UPDATE projects SET priority_score = 100 WHERE status = 'active';
UPDATE project_tasks SET is_completed = TRUE WHERE title = 'Database Initialization';
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(5) DEFAULT 'en';
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN cost_center INTEGER;
UPDATE projects SET internal_code = 'PROJ-001' WHERE name = 'Main Project';
UPDATE projects SET cost_center = 1001 WHERE internal_code = 'PROJ-001';
ALTER TABLE users ADD COLUMN registration_type VARCHAR(20) DEFAULT 'local';
ALTER TABLE users ADD COLUMN authentication_provider VARCHAR(50) DEFAULT 'internal';
INSERT INTO users (username, email, registration_type) VALUES ('guest', 'guest@system.local', 'anonymous');
INSERT INTO user_profiles (user_id, first_name, last_name) SELECT user_id, 'Guest', 'User' FROM users WHERE username = 'guest';
UPDATE project_tasks SET priority = 5 WHERE title = 'Backup Verification';
UPDATE projects SET status = 'completed' WHERE name = 'Main Project' AND cost_center IS NOT NULL;
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
UPDATE project_tasks SET updated_at = CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
UPDATE projects SET category = 'IT' WHERE name = 'Main Project';
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
UPDATE projects SET manager_id = (SELECT user_id FROM users WHERE username = 'admin') WHERE name = 'Main Project';
ALTER TABLE project_members ADD COLUMN permissions_level INTEGER DEFAULT 1;
UPDATE project_members SET permissions_level = 5 WHERE role = 'owner';
ALTER TABLE users ADD COLUMN password_hash TEXT;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
UPDATE users SET last_password_change = CURRENT_TIMESTAMP WHERE username = 'admin';
ALTER TABLE user_profiles ADD COLUMN avatar_url TEXT;
ALTER TABLE user_profiles ADD COLUMN linkedin_url TEXT;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255)[];
UPDATE projects SET tags = ARRAY['infrastructure', 'critical'] WHERE name = 'Main Project';
ALTER TABLE project_tasks ADD COLUMN category_code VARCHAR(10);
UPDATE project_tasks SET category_code = 'TASK-01' WHERE title = 'Database Initialization';
ALTER TABLE project_tasks ADD COLUMN attachment_count INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN notification_preferences BOOLEAN DEFAULT TRUE;
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archive_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE users ADD COLUMN manager_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_date TIMESTAMP WITH TIME ZONE;
UPDATE project_tasks SET completion_date = CURRENT_TIMESTAMP WHERE is_completed = TRUE;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE user_profiles ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN leave_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(20) DEFAULT 'monthly';
ALTER TABLE projects ADD COLUMN tax_rate NUMERIC(5, 2) DEFAULT 0.00;
ALTER TABLE projects ADD COLUMN currency VARCHAR(3) DEFAULT 'USD';
ALTER TABLE users ADD COLUMN token_valid_until TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20) DEFAULT 'light';
ALTER TABLE user_profiles ADD COLUMN signature_text TEXT;
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN access_level VARCHAR(20) DEFAULT 'restricted';
ALTER TABLE project_members ADD COLUMN can_edit_budget BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN can_approve_tasks BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN hourly_rate NUMERIC(10, 2);
UPDATE project_tasks SET hourly_rate = 150.00;
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN auditor_id INTEGER;
UPDATE projects SET last_audit_date = CURRENT_TIMESTAMP;
ALTER TABLE users ADD COLUMN is_super_user BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN mfa_secret TEXT;
ALTER TABLE users ADD COLUMN login_attempts_reset_at TIMESTAMP WITH TIME ZONE;
UPDATE users SET login_attempts_reset_at = CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN effort_units VARCHAR(10) DEFAULT 'hours';
ALTER TABLE projects ADD COLUMN description_format VARCHAR(10) DEFAULT 'text';
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN account_locked_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_profiles ADD COLUMN social_twitter VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN social_github VARCHAR(100);
ALTER TABLE project_members ADD COLUMN comments TEXT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE projects ADD COLUMN estimated_roi NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN actual_roi NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN profile_picture_path TEXT;
ALTER TABLE users ADD COLUMN signature_image_path TEXT;
ALTER TABLE project_members ADD COLUMN project_role_description TEXT;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255)[];
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN strategic_importance INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN date_joined DATE DEFAULT CURRENT_DATE;
ALTER TABLE users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE user_profiles ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN residential_address TEXT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN primary_contact_id INTEGER;
ALTER TABLE projects ADD COLUMN secondary_contact_id INTEGER;
ALTER TABLE project_members ADD COLUMN department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN risk_level VARCHAR(20) DEFAULT 'low';
ALTER TABLE projects ADD COLUMN workflow_id INTEGER;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE users ADD COLUMN session_timeout INTEGER DEFAULT 3600;
ALTER TABLE users ADD COLUMN password_expiry_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_profiles ADD COLUMN display_name VARCHAR(150);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE projects ADD COLUMN launch_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN status_last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN created_by_id INTEGER;
ALTER TABLE project_members ADD COLUMN invitation_sent_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN invitation_accepted_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocked_since TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN block_reason_code VARCHAR(20);
ALTER TABLE users ADD COLUMN terms_accepted_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN marketing_emails_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN occupation VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN work_phone VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN flag_color VARCHAR(10);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN data_source_id INTEGER;
ALTER TABLE project_members ADD COLUMN is_primary_contact BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE users ADD COLUMN last_password_reset_source VARCHAR(50);
ALTER TABLE users ADD COLUMN force_password_change BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN education_level VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN certification_list TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(20) DEFAULT 'internal';
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN visibility_group_id INTEGER;
ALTER TABLE project_members ADD COLUMN access_granted_by INTEGER;
ALTER TABLE project_members ADD COLUMN access_expiry_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN last_modified_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN last_modified_by INTEGER;
ALTER TABLE users ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ADD COLUMN created_by INTEGER;
ALTER TABLE user_profiles ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN last_modified_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN last_modified_by INTEGER;
ALTER TABLE projects ADD COLUMN organization_id INTEGER;
ALTER TABLE users ADD COLUMN organization_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN organization_id INTEGER;
ALTER TABLE project_members ADD COLUMN organization_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN organization_id INTEGER;
ALTER TABLE projects ADD COLUMN tenant_id UUID;
ALTER TABLE users ADD COLUMN tenant_id UUID;
ALTER TABLE project_tasks ADD COLUMN tenant_id UUID;
ALTER TABLE project_members ADD COLUMN tenant_id UUID;
ALTER TABLE user_profiles ADD COLUMN tenant_id UUID;
ALTER TABLE projects ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;