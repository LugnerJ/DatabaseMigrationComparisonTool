DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS organization_members;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    security_level INTEGER DEFAULT 1
);
CREATE TABLE organizations (
    org_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    established_date DATE,
    contact_email VARCHAR(255),
    is_verified BOOLEAN DEFAULT FALSE,
    max_users INTEGER DEFAULT 10
);
CREATE TABLE organization_members (
    member_id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    user_id INTEGER REFERENCES users(user_id),
    role_title VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    bio TEXT,
    location VARCHAR(255),
    website_url VARCHAR(255),
    profile_picture_url VARCHAR(500),
    phone_number VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users(user_id),
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_body TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    access_level VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
ALTER TABLE users ADD COLUMN password_hash VARCHAR(512);
ALTER TABLE users ADD COLUMN reset_token VARCHAR(255);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20) DEFAULT 'light';
ALTER TABLE users ADD COLUMN timezone VARCHAR(100) DEFAULT 'UTC';
ALTER TABLE users ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE organizations ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE organizations ADD COLUMN vat_number VARCHAR(50);
ALTER TABLE organizations ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE organizations ADD COLUMN address_line2 VARCHAR(255);
ALTER TABLE organizations ADD COLUMN city VARCHAR(100);
ALTER TABLE organizations ADD COLUMN state VARCHAR(100);
ALTER TABLE organizations ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE organizations ADD COLUMN country VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES users(user_id);
ALTER TABLE projects ADD COLUMN meeting_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(5, 1);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(5, 1);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN label_color VARCHAR(20);
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@system.com');
INSERT INTO organizations (name) VALUES ('Default Corp');
INSERT INTO projects (name, org_id) VALUES ('Alpha', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Initial Task', 1);
UPDATE users SET login_count = 1 WHERE username = 'admin_user';
UPDATE organizations SET is_verified = TRUE WHERE name = 'Default Corp';
UPDATE projects SET status = 'active' WHERE name = 'Alpha';
UPDATE project_tasks SET priority = 5 WHERE title = 'Initial Task';
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 1, 'Started working on this.');
INSERT INTO project_assignments (project_id, user_id, access_level) VALUES (1, 1, 'owner');