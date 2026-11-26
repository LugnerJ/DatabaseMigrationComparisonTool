DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_viewer;

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES app_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    timezone VARCHAR(50) DEFAULT 'UTC',
    avatar_url VARCHAR(500)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    created_by INTEGER REFERENCES app_users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES app_users(user_id),
    role VARCHAR(50) DEFAULT 'contributor',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES app_users(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    priority INTEGER DEFAULT 1,
    deadline TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'pending'
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES app_users(user_id),
    content TEXT NOT NULL,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    resource_name VARCHAR(255),
    allocated_hours INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON app_users TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON profiles TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_manager;

GRANT SELECT ON app_users TO app_viewer;
GRANT SELECT ON profiles TO app_viewer;
GRANT SELECT ON projects TO app_viewer;
GRANT SELECT ON project_members TO app_viewer;
GRANT SELECT ON tasks TO app_viewer;
GRANT SELECT ON task_comments TO app_viewer;
GRANT SELECT ON project_assignments TO app_viewer;

INSERT INTO app_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Administrator');
INSERT INTO projects (name, description, budget, created_by) VALUES ('Database Migration', 'Migrating legacy system to Postgres', 50000.00, 1);
INSERT INTO tasks (project_id, title, details) VALUES (1, 'Schema Design', 'Create core tables and relations');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Initial migration setup completed.');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Owner');
INSERT INTO project_assignments (project_id, resource_name, allocated_hours) VALUES (1, 'Server Infrastructure', 40);

INSERT INTO app_users (username, email) VALUES ('dev_one', 'dev1@example.com');
INSERT INTO profiles (user_id, first_name, last_name) VALUES (2, 'Developer', 'One');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Lead Developer');

INSERT INTO app_users (username, email) VALUES ('dev_two', 'dev2@example.com');
INSERT INTO profiles (user_id, first_name, last_name) VALUES (3, 'Developer', 'Two');

INSERT INTO tasks (project_id, title, details) VALUES (1, 'Permission Review', 'Audit role based access');
INSERT INTO tasks (project_id, title, details) VALUES (1, 'Validation Logic', 'Ensure data integrity');

INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 2, 'Starting audit of current roles.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (3, 3, 'Refactoring validation constraints.');

INSERT INTO project_assignments (project_id, resource_name, allocated_hours) VALUES (1, 'Cloud Subscription', 120);

ALTER TABLE app_users ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS visibility VARCHAR(20) DEFAULT 'private';
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS actual_hours INTEGER;
ALTER TABLE profiles ADD COLUMN IF NOT EXISTS birth_date DATE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS access_level INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS cost_center VARCHAR(50);
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS region VARCHAR(50) DEFAULT 'North America';
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS archived BOOLEAN DEFAULT FALSE;
ALTER TABLE profiles ADD COLUMN IF NOT EXISTS twitter_handle VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS vendor_name VARCHAR(100);
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS last_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS tags TEXT;
ALTER TABLE profiles ADD COLUMN IF NOT EXISTS linked_in_url VARCHAR(500);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS internal_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS billing_rate NUMERIC(10,2) DEFAULT 0.00;