DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS viewer_user;
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER viewer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    last_login TIMESTAMP,
    profile_bio TEXT,
    full_name VARCHAR(500)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255),
    details TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    severity VARCHAR(50)
);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO viewer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_user;
INSERT INTO users (username, email, full_name, profile_bio) VALUES ('john_doe', 'john@example.com', 'John Doe', 'Senior Developer');
INSERT INTO users (username, email, full_name, profile_bio) VALUES ('jane_smith', 'jane@example.com', 'Jane Smith', 'Project Manager');
INSERT INTO projects (owner_id, title, description, budget, status, priority) VALUES (1, 'Alpha Project', 'Core Infrastructure', 50000.00, 'in-progress', 1);
INSERT INTO projects (owner_id, title, description, budget, status, priority) VALUES (2, 'Beta Project', 'Marketing Campaign', 25000.00, 'planning', 2);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Support');
INSERT INTO project_tasks (project_id, assigned_to, task_name, severity, estimated_hours) VALUES (1, 1, 'Setup DB', 'High', 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, severity, estimated_hours) VALUES (1, 2, 'Write Docs', 'Low', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, severity, estimated_hours) VALUES (2, 2, 'Market Analysis', 'Medium', 20);
INSERT INTO project_tasks (project_id, assigned_to, task_name, severity, estimated_hours) VALUES (2, 1, 'Ad Campaign', 'High', 40);
INSERT INTO users (username, email, full_name, profile_bio) VALUES ('user3', 'u3@test.com', 'User Three', 'Testing');
INSERT INTO users (username, email, full_name, profile_bio) VALUES ('user4', 'u4@test.com', 'User Four', 'Testing');
INSERT INTO users (username, email, full_name, profile_bio) VALUES ('user5', 'u5@test.com', 'User Five', 'Testing');
INSERT INTO users (username, email, full_name, profile_bio) VALUES ('user6', 'u6@test.com', 'User Six', 'Testing');
INSERT INTO users (username, email, full_name, profile_bio) VALUES ('user7', 'u7@test.com', 'User Seven', 'Testing');
INSERT INTO users (username, email, full_name, profile_bio) VALUES ('user8', 'u8@test.com', 'User Eight', 'Testing');
INSERT INTO users (username, email, full_name, profile_bio) VALUES ('user9', 'u9@test.com', 'User Nine', 'Testing');
INSERT INTO users (username, email, full_name, profile_bio) VALUES ('user10', 'u10@test.com', 'User Ten', 'Testing');
INSERT INTO projects (owner_id, title, description, budget, status, priority) VALUES (3, 'Gamma', 'Research', 1000, 'open', 3);
INSERT INTO projects (owner_id, title, description, budget, status, priority) VALUES (4, 'Delta', 'Research', 2000, 'open', 3);
INSERT INTO projects (owner_id, title, description, budget, status, priority) VALUES (5, 'Epsilon', 'Research', 3000, 'open', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, severity, estimated_hours) VALUES (3, 3, 'T1', 'Low', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, severity, estimated_hours) VALUES (3, 4, 'T2', 'Low', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, severity, estimated_hours) VALUES (4, 5, 'T3', 'Low', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, severity, estimated_hours) VALUES (4, 6, 'T4', 'Low', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, severity, estimated_hours) VALUES (5, 7, 'T5', 'Low', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, severity, estimated_hours) VALUES (5, 8, 'T6', 'Low', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, severity, estimated_hours) VALUES (3, 9, 'T7', 'Low', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, severity, estimated_hours) VALUES (4, 10, 'T8', 'Low', 1);
ALTER TABLE users ADD COLUMN age INTEGER;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN labels TEXT;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE project_members ADD COLUMN permission_level INTEGER DEFAULT 1;
ALTER TABLE project_members ADD COLUMN is_visible BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN access_token VARCHAR(255);
ALTER TABLE project_members ADD COLUMN last_accessed TIMESTAMP;
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE project_members ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN subscription_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE project_members ADD COLUMN timezone VARCHAR(100);
ALTER TABLE project_members ADD COLUMN theme_preference VARCHAR(50);
ALTER TABLE project_members ADD COLUMN layout_mode VARCHAR(50);
ALTER TABLE project_members ADD COLUMN display_density VARCHAR(50);
ALTER TABLE project_members ADD COLUMN font_size INTEGER;
ALTER TABLE project_members ADD COLUMN color_scheme VARCHAR(50);
ALTER TABLE project_members ADD COLUMN animation_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN auto_refresh BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN refresh_interval INTEGER;
ALTER TABLE project_members ADD COLUMN data_format VARCHAR(50);
ALTER TABLE project_members ADD COLUMN export_permission BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN import_permission BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN api_key VARCHAR(255);
ALTER TABLE project_members ADD COLUMN secret_key VARCHAR(255);
ALTER TABLE project_members ADD COLUMN ip_whitelist TEXT;
ALTER TABLE project_members ADD COLUMN access_logs TEXT;
ALTER TABLE project_members ADD COLUMN session_timeout INTEGER;
ALTER TABLE project_members ADD COLUMN encryption_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN mfa_method VARCHAR(50);
ALTER TABLE project_members ADD COLUMN recovery_codes TEXT;
ALTER TABLE project_members ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE project_members ADD COLUMN account_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN security_question VARCHAR(255);
ALTER TABLE project_members ADD COLUMN security_answer_hash VARCHAR(255);
ALTER TABLE project_members ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN lock_until TIMESTAMP;
ALTER TABLE project_members ADD COLUMN agree_to_tos BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN newsletter_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN third_party_sharing BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN data_processing_consent BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN marketing_consent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN cookie_consent BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN tracker_consent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN usage_analytics BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN feedback_consent BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN support_access BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN debug_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN verbose_logging BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN staging_access BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN beta_features BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN experimental_features BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN early_access BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN premium_member BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN enterprise_tier BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN internal_user BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN partner_user BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN contractor_user BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN consultant_user BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN manager_user BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN auditor_user BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN compliance_officer BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN helpdesk_staff BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN developer_user BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN designer_user BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN tester_user BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN sales_user BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN marketing_user BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hr_user BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN finance_user BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN executive_user BOOLEAN DEFAULT FALSE