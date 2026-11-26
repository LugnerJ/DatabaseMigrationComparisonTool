DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    first_name TEXT,
    last_name TEXT,
    bio TEXT,
    date_of_birth DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned'
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    role TEXT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title TEXT NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    content TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO system_users (username, email) VALUES ('dev_user', 'dev@example.com');
INSERT INTO projects (name, budget, status) VALUES ('Database Migration Project', 50000.00, 'active');
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Initial Schema Design', 5);
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Starting phase one');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Refining index strategy');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Looks good so far');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Wait, check the primary keys');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Fixed schema design');
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
ALTER TABLE projects ADD COLUMN version_tag TEXT DEFAULT 'v1.0';
ALTER TABLE system_users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES system_users(user_id);
ALTER TABLE system_users ADD COLUMN department TEXT;
ALTER TABLE project_tasks ADD COLUMN difficulty_level INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN status TEXT DEFAULT 'pending';
ALTER TABLE users_profiles ADD COLUMN secondary_email TEXT;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN phone_number TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE task_comments ADD COLUMN importance_score FLOAT;
ALTER TABLE project_members ADD COLUMN is_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE system_users ADD COLUMN preferred_language TEXT;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_assignments ADD COLUMN workload_hours NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE system_users ADD COLUMN timezone TEXT;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE task_comments ADD COLUMN flag_reason TEXT;
ALTER TABLE project_members ADD COLUMN internal_id TEXT;
ALTER TABLE projects ADD COLUMN region TEXT;
ALTER TABLE system_users ADD COLUMN office_location TEXT;
ALTER TABLE project_tasks ADD COLUMN audit_log TEXT;
ALTER TABLE task_comments ADD COLUMN archived_comment BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN visibility TEXT DEFAULT 'private';
ALTER TABLE system_users ADD COLUMN authentication_type TEXT;
ALTER TABLE project_tasks ADD COLUMN validation_code TEXT;
ALTER TABLE task_comments ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_members ADD COLUMN shift_pattern TEXT;
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE system_users ADD COLUMN theme_preference TEXT;
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE task_comments ADD COLUMN meta_data TEXT;
ALTER TABLE project_assignments ADD COLUMN review_status TEXT;
ALTER TABLE projects ADD COLUMN legacy_system_id INTEGER;
ALTER TABLE system_users ADD COLUMN notification_settings TEXT;
ALTER TABLE project_tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN public_view_link TEXT;
ALTER TABLE system_users ADD COLUMN password_reset_token TEXT;
ALTER TABLE project_tasks ADD COLUMN automated_testing_status TEXT;
ALTER TABLE task_comments ADD COLUMN sensitivity_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE projects ADD COLUMN launch_date TIMESTAMP;
ALTER TABLE system_users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN response_time_ms INTEGER;
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN primary_technology TEXT;
ALTER TABLE system_users ADD COLUMN account_status TEXT;
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN sender_ip_address TEXT;
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN business_unit TEXT;
ALTER TABLE system_users ADD COLUMN employee_id TEXT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_members ADD COLUMN contract_type TEXT;
ALTER TABLE projects ADD COLUMN cost_center_code TEXT;
ALTER TABLE system_users ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN sequence_order INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_setting TEXT;
ALTER TABLE project_assignments ADD COLUMN resource_type TEXT;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE system_users ADD COLUMN last_updated_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE task_comments ADD COLUMN mention_list TEXT;
ALTER TABLE project_members ADD COLUMN project_access_role TEXT;
ALTER TABLE projects ADD COLUMN sustainability_impact TEXT;
ALTER TABLE system_users ADD COLUMN organization_name TEXT;
ALTER TABLE project_tasks ADD COLUMN status_history TEXT;
ALTER TABLE task_comments ADD COLUMN emoji_reaction TEXT;
ALTER TABLE project_assignments ADD COLUMN duration_days INTEGER;
ALTER TABLE projects ADD COLUMN marketing_name TEXT;
ALTER TABLE system_users ADD COLUMN bio_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN issue_type TEXT;
ALTER TABLE task_comments ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN phase_id INTEGER;
ALTER TABLE system_users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE project_tasks ADD COLUMN bug_severity TEXT;
ALTER TABLE task_comments ADD COLUMN platform_source TEXT;
ALTER TABLE project_assignments ADD COLUMN notes TEXT