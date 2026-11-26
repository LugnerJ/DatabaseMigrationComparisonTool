DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    avatar_url VARCHAR(500),
    updated_at TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date DATE,
    assigned_to INTEGER REFERENCES system_users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    hours_allocated INTEGER,
    deadline TIMESTAMP
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON system_users TO app_user_read;
GRANT SELECT ON user_profiles TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON project_members TO app_user_read;
GRANT SELECT ON project_tasks TO app_user_read;
GRANT SELECT ON task_comments TO app_user_read;
GRANT SELECT ON project_assignments TO app_user_read;

GRANT SELECT, INSERT, UPDATE, DELETE ON system_users TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user_write;

INSERT INTO system_users (username, email) VALUES ('admin', 'admin@example.com');
INSERT INTO projects (project_name, status) VALUES ('Migration Project', 'Active');
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Setup Database', 1);

-- Adding filler rows for complexity
INSERT INTO system_users (username, email) SELECT 'user_' || i, 'user_' || i || '@example.com' FROM generate_series(1, 20) AS i;
INSERT INTO projects (project_name, status) SELECT 'Project_' || i, 'Planning' FROM generate_series(1, 10) AS i;
INSERT INTO project_tasks (project_id, title, priority) SELECT (random() * 9 + 1)::integer, 'Task ' || i, (random() * 5)::integer FROM generate_series(1, 50) AS i;
INSERT INTO task_comments (task_id, user_id, content) SELECT (random() * 49 + 1)::integer, (random() * 19 + 1)::integer, 'Comment ' || i FROM generate_series(1, 30) AS i;

ALTER TABLE system_users ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS department VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_level INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS owner_id INTEGER REFERENCES system_users(user_id);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS visibility VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependencies TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS milestone_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS severity VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS job_title VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS office_location VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS language_pref VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS timezone VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS resource_cost NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS completion_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS task_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS assignment_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS supervisor_id INTEGER REFERENCES system_users(user_id);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS project_phase VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS allocation_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS override_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS recurrence_rule VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS risk_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS quality_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS external_ref_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS created_by INTEGER REFERENCES system_users(user_id);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS modified_by INTEGER REFERENCES system_users(user_id);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS approval_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS approver_id INTEGER REFERENCES system_users(user_id);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS comment_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS attachment_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS lock_version INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS tenant_id INTEGER;