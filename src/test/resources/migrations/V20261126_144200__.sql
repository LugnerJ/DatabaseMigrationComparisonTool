DROP TABLE IF EXISTS project_comments;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS dev_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(200),
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_comments (
    comment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    author_id INTEGER REFERENCES users(user_id),
    content TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_comments TO project_manager;

GRANT SELECT ON users TO dev_user;
GRANT SELECT ON projects TO dev_user;
GRANT SELECT ON project_members TO dev_user;
GRANT SELECT, UPDATE ON tasks TO dev_user;
GRANT SELECT, INSERT ON task_comments TO dev_user;

INSERT INTO users (username, email, full_name) VALUES ('admin_user', 'admin@corp.com', 'System Admin');
INSERT INTO projects (name, description, budget, status) VALUES ('Migration Alpha', 'Database Refactoring', 50000.00, 'IN_PROGRESS');
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Initial Schema Setup', 'Create primary table structure', 1);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN joined_date DATE;
ALTER TABLE project_assignments ADD COLUMN status_tag VARCHAR(20);

ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN name TYPE VARCHAR(300);
ALTER TABLE tasks ALTER COLUMN title TYPE VARCHAR(300);
ALTER TABLE task_comments ALTER COLUMN comment_text TYPE VARCHAR(1000);
ALTER TABLE project_members ALTER COLUMN role TYPE VARCHAR(100);
ALTER TABLE project_assignments ALTER COLUMN status_tag TYPE VARCHAR(50);

ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES users(user_id);
ALTER TABLE tasks ADD COLUMN created_by INTEGER REFERENCES users(user_id);
ALTER TABLE project_members ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_comments ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN note TEXT;

INSERT INTO users (username, email, full_name) VALUES ('jdoe', 'jdoe@corp.com', 'John Doe');
INSERT INTO users (username, email, full_name) VALUES ('asmith', 'asmith@corp.com', 'Alice Smith');
INSERT INTO projects (name, description, budget, status, internal_code) VALUES ('Beta Project', 'Backend Integration', 75000.00, 'PLANNED', 'P002');
INSERT INTO project_comments (project_id, content) VALUES (1, 'Good progress so far.');
UPDATE users SET phone_number = '555-0101' WHERE username = 'jdoe';
UPDATE projects SET confidential = TRUE WHERE internal_code = 'P002';
UPDATE task_comments SET reaction_count = 1 WHERE comment_id = 1;
ALTER TABLE users ALTER COLUMN department SET DEFAULT 'General';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'PLANNED';
ALTER TABLE project_members ALTER COLUMN joined_date SET DEFAULT CURRENT_DATE;
ALTER TABLE tasks ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN note SET DEFAULT 'No notes';
ALTER TABLE users ALTER COLUMN last_login SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ALTER COLUMN internal_code SET DEFAULT 'TBD';
ALTER TABLE project_comments ALTER COLUMN updated_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ADD COLUMN age INTEGER;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN complexity_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tag VARCHAR(100);
ALTER TABLE project_comments ADD COLUMN pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_members ADD COLUMN mentor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE tasks ADD COLUMN risk_factor INTEGER;
ALTER TABLE task_comments ADD COLUMN reply_to_id INTEGER;
ALTER TABLE project_comments ADD COLUMN sentiment_score NUMERIC(3,2);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_restriction VARCHAR(20);
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE users ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE task_comments ADD COLUMN original_author_id INTEGER;
ALTER TABLE project_comments ADD COLUMN attachment_exists BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN status_message TEXT;
ALTER TABLE projects ADD COLUMN estimated_revenue NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN blocked_status BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN deadline_date TIMESTAMP;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE tasks ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE task_comments ADD COLUMN language_code VARCHAR(5);
ALTER TABLE project_comments ADD COLUMN tags TEXT;
ALTER TABLE users ADD COLUMN notification_pref BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN geo_location VARCHAR(100);
ALTER TABLE tasks ADD COLUMN template_id INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_tag VARCHAR(20);
ALTER TABLE project_members ADD COLUMN access_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN created_by_admin BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN external_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN review_date TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN edited_by_id INTEGER;
ALTER TABLE project_comments ADD COLUMN reaction_types TEXT;
ALTER TABLE users ADD COLUMN session_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN total_hours_spent INTEGER;
ALTER TABLE tasks ADD COLUMN time_spent_total INTEGER;
ALTER TABLE task_comments ADD COLUMN pinned_to_top BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN clearance_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN resolution_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN report_count INTEGER DEFAULT 0;
ALTER TABLE project_comments ADD COLUMN parent_comment_id INTEGER;