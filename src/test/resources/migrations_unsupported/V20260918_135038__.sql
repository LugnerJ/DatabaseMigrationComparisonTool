DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    department VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    priority INTEGER,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;

INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO user_profiles (user_id, first_name, last_name, department) VALUES (1, 'System', 'Admin', 'IT');
INSERT INTO projects (project_name, start_date, budget) VALUES ('Migration Alpha', '2023-01-01', 50000.00);

ALTER TABLE system_users ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS theme_preference VARCHAR(20) DEFAULT 'light';
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS security_level INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS parent_task_id INTEGER;

INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Initial Setup', 1);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting the migration process.');

ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS address_line_1 VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS city VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS postal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS manager_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(100);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS access_level INTEGER DEFAULT 1;

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Manager');

ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS status VARCHAR(20) DEFAULT 'assigned';

COMMENT ON TABLE system_users IS 'Core user records for authentication';
COMMENT ON TABLE projects IS 'Active business projects';
COMMENT ON COLUMN projects.budget IS 'Total allocated budget in local currency';
COMMENT ON COLUMN system_users.is_active IS 'Flag to disable user access';

CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_user_username ON system_users(username);
CREATE INDEX idx_assignment_task ON project_assignments(task_id);

INSERT INTO system_users (username, email) VALUES ('dev_user', 'dev@corp.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'Dev', 'User');
INSERT INTO projects (project_name, start_date) VALUES ('Maintenance Beta', '2023-06-01');

UPDATE projects SET budget = 25000.00 WHERE project_name = 'Maintenance Beta';
UPDATE system_users SET is_active = TRUE WHERE username = 'admin_user';

ALTER TABLE system_users ADD COLUMN IF NOT EXISTS auth_token VARCHAR(255);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS owner_department VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS repository_url VARCHAR(500);

GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_read_only;

ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS severity_score FLOAT DEFAULT 0.0;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS tags VARCHAR(100)[];
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependencies INTEGER[];

INSERT INTO project_tasks (project_id, task_name, priority, severity_score) VALUES (2, 'Bug Fix', 2, 8.5);

ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS social_handle VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(100);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS is_external BOOLEAN DEFAULT FALSE;

CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_user_email ON system_users(email);
CREATE INDEX idx_tasks_priority ON project_tasks(priority);

INSERT INTO system_users (username, email) VALUES ('readonly_bot', 'bot@corp.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (3, 'Readonly', 'Bot');

UPDATE projects SET status = 'active' WHERE status = 'planned';
UPDATE system_users SET theme_preference = 'dark' WHERE username = 'dev_user';

ALTER TABLE system_users ADD COLUMN IF NOT EXISTS session_timeout INTEGER DEFAULT 3600;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS language_pref VARCHAR(10) DEFAULT 'en';
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_ref_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_public BOOLEAN DEFAULT FALSE;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;