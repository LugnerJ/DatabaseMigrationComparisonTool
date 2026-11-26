DROP TABLE IF EXISTS project_memberships;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app_user;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(20) DEFAULT 'verified',
    login_attempts INTEGER DEFAULT 0,
    last_login TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    department_code VARCHAR(50),
    is_public BOOLEAN DEFAULT FALSE,
    project_priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'draft'
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    priority_level INTEGER DEFAULT 3,
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    completion_percentage INTEGER DEFAULT 0,
    tags TEXT[],
    created_by INTEGER REFERENCES users(user_id)
);
CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    notification_enabled BOOLEAN DEFAULT TRUE,
    permission_level INTEGER DEFAULT 1
);
CREATE TABLE project_memberships (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    access_role VARCHAR(50) DEFAULT 'viewer',
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    max_contribution_limit INTEGER
);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_assignments TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_memberships TO service_app_user;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE task_assignments ADD COLUMN approved_by INTEGER REFERENCES users(user_id);
ALTER TABLE task_assignments ADD COLUMN override_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_memberships ADD COLUMN invitation_token VARCHAR(255);
ALTER TABLE project_memberships ADD COLUMN status VARCHAR(20) DEFAULT 'active';
INSERT INTO users (username, email, first_name, last_name) VALUES ('admin_user', 'admin@example.com', 'System', 'Admin');
INSERT INTO projects (project_name, description, owner_id) VALUES ('Alpha Project', 'Initial development phase', 1);
INSERT INTO tasks (task_title, project_id, assigned_to) VALUES ('Setup database schemas', 1, 1);
INSERT INTO project_memberships (project_id, user_id, access_role) VALUES (1, 1, 'owner');
UPDATE users SET login_attempts = 0 WHERE is_active = TRUE;
UPDATE projects SET budget = budget * 1.1 WHERE status = 'active';
UPDATE tasks SET completion_percentage = 100 WHERE actual_hours >= estimated_hours;
UPDATE task_assignments SET permission_level = 5 WHERE role_name = 'manager';
UPDATE project_memberships SET status = 'inactive' WHERE joined_at < CURRENT_DATE - INTERVAL '1 year';
DELETE FROM task_assignments WHERE assigned_at < CURRENT_DATE - INTERVAL '5 years';
DELETE FROM projects WHERE is_archived = TRUE AND end_date < CURRENT_DATE - INTERVAL '2 years';
DELETE FROM users WHERE username LIKE 'temp_%' AND created_at < CURRENT_DATE - INTERVAL '30 days';
INSERT INTO users (username, email, first_name, last_name) VALUES ('legacy_user', 'legacy@example.com', 'Old', 'User');
INSERT INTO projects (project_name, description, owner_id) VALUES ('Beta Migration', 'System move', 2);
INSERT INTO tasks (task_title, project_id, assigned_to) VALUES ('Cleanup logs', 2, 2);
INSERT INTO project_memberships (project_id, user_id, access_role) VALUES (2, 2, 'contributor');
ALTER TABLE users ADD COLUMN last_updated_by INTEGER REFERENCES users(user_id);
ALTER TABLE projects ADD COLUMN last_updated_by INTEGER REFERENCES users(user_id);
ALTER TABLE tasks ADD COLUMN last_updated_by INTEGER REFERENCES users(user_id);
ALTER TABLE task_assignments ADD COLUMN last_updated_by INTEGER REFERENCES users(user_id);
ALTER TABLE project_memberships ADD COLUMN last_updated_by INTEGER REFERENCES users(user_id)