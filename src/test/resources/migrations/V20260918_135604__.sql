DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS user_projects;
DROP TABLE IF EXISTS system_users;
DROP TABLE IF EXISTS project_categories;
DROP USER IF EXISTS migration_user_read;
DROP USER IF EXISTS migration_user_write;
CREATE TABLE project_categories (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    priority_level INTEGER DEFAULT 0,
    metadata_info TEXT
);
CREATE TABLE system_users (
    id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    full_name TEXT,
    last_login TIMESTAMP WITH TIME ZONE,
    account_status TEXT DEFAULT 'pending',
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE,
    preferred_language TEXT DEFAULT 'en'
);
CREATE TABLE user_projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES system_users(id),
    category_id INTEGER REFERENCES project_categories(id),
    title TEXT NOT NULL,
    summary TEXT,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    deadline DATE,
    tags TEXT[],
    is_public BOOLEAN DEFAULT FALSE,
    version_label TEXT DEFAULT '1.0.0'
);
CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES user_projects(id),
    milestone_name TEXT NOT NULL,
    target_date DATE,
    completion_percentage INTEGER DEFAULT 0,
    notes TEXT,
    reminder_sent BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(id),
    task_description TEXT NOT NULL,
    assigned_to INTEGER REFERENCES system_users(id),
    estimated_hours INTEGER DEFAULT 0,
    actual_hours INTEGER DEFAULT 0,
    status TEXT DEFAULT 'open',
    priority TEXT DEFAULT 'medium'
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES system_users(id),
    comment_body TEXT NOT NULL,
    is_internal BOOLEAN DEFAULT FALSE,
    attachment_ref TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES user_projects(id),
    user_id INTEGER REFERENCES system_users(id),
    role_type TEXT DEFAULT 'viewer',
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_manager BOOLEAN DEFAULT FALSE
);
CREATE USER migration_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_user_read;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_user_write;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_user_write;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS phone_number TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS secondary_email TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS department_id INTEGER;
ALTER TABLE project_categories ADD COLUMN IF NOT EXISTS slug TEXT;
ALTER TABLE project_categories ADD COLUMN IF NOT EXISTS parent_id INTEGER;
ALTER TABLE project_categories ADD COLUMN IF NOT EXISTS icon_path TEXT;
ALTER TABLE user_projects ADD COLUMN IF NOT EXISTS encrypted_key TEXT;
ALTER TABLE user_projects ADD COLUMN IF NOT EXISTS compliance_level TEXT;
ALTER TABLE user_projects ADD COLUMN IF NOT EXISTS last_audit_date DATE;
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS owner_name TEXT;
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS verification_code TEXT;
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS risk_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_index NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS sentiment_score NUMERIC(3, 2);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS edit_history TEXT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS mention_list TEXT[];
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS expiry_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS access_token TEXT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS notify_preference BOOLEAN DEFAULT TRUE;
INSERT INTO project_categories (name, description, slug) VALUES ('DevOps', 'Infrastructure and CI/CD', 'devops');
INSERT INTO project_categories (name, description, slug) VALUES ('Frontend', 'Client side development', 'frontend');
INSERT INTO system_users (username, email, full_name) VALUES ('admin_root', 'admin@example.com', 'System Administrator');
INSERT INTO system_users (username, email, full_name) VALUES ('dev_user', 'dev@example.com', 'Development Lead');
INSERT INTO user_projects (title, budget, is_public) VALUES ('Database Migration Project', 50000.00, TRUE);
INSERT INTO user_projects (title, budget, is_public) VALUES ('Secure Auth Module', 25000.00, FALSE);
INSERT INTO project_milestones (project_id, milestone_name, target_date) VALUES (1, 'Schema Design', '2024-01-01');
INSERT INTO project_milestones (project_id, milestone_name, target_date) VALUES (1, 'Data Integration', '2024-06-01');
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Define tables', 'high');
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Setup triggers', 'medium');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Initial analysis completed.');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 2, 'Pending external audit review.');
INSERT INTO project_assignments (project_id, user_id, role_type) VALUES (1, 1, 'admin');
INSERT INTO project_assignments (project_id, user_id, role_type) VALUES (2, 2, 'developer');