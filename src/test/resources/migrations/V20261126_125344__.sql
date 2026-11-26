DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_guest;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_guest WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance DECIMAL(15, 2) DEFAULT 0.00
);

CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES app_users(user_id),
    bio TEXT,
    location VARCHAR(200),
    preferred_language VARCHAR(10),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INT REFERENCES app_users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline TIMESTAMP,
    budget_limit DECIMAL(15, 2),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_user_id INT REFERENCES app_users(user_id),
    title VARCHAR(255) NOT NULL,
    priority INT DEFAULT 1,
    estimated_hours INT,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    author_id INT REFERENCES app_users(user_id),
    content TEXT NOT NULL,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES app_users(user_id),
    role_name VARCHAR(100),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO app_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO app_users (username, email) VALUES ('guest_user', 'guest@example.com');

INSERT INTO projects (owner_id, title, description, budget_limit) 
VALUES (1, 'Alpha Project', 'Core architecture development', 50000.00);

INSERT INTO project_tasks (project_id, assigned_user_id, title, priority, estimated_hours)
VALUES (1, 1, 'Database Schema Setup', 1, 20);

INSERT INTO project_tasks (project_id, assigned_user_id, title, priority, estimated_hours)
VALUES (1, 2, 'API Endpoint Documentation', 2, 40);

INSERT INTO task_comments (task_id, author_id, content)
VALUES (1, 1, 'Starting database design phase.');

INSERT INTO task_comments (task_id, author_id, content)
VALUES (1, 2, 'Wait for the peer review session.');

INSERT INTO project_assignments (project_id, user_id, role_name)
VALUES (1, 1, 'Lead Developer');

INSERT INTO project_assignments (project_id, user_id, role_name)
VALUES (1, 2, 'Technical Writer');

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_guest;
GRANT SELECT, INSERT, UPDATE ON app_users, users_profiles, projects, project_tasks, task_comments, project_assignments TO app_admin;

ALTER TABLE app_users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE app_users ADD COLUMN failed_attempts INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN progress_percentage INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN theme_setting VARCHAR(50) DEFAULT 'dark';
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN permissions_level INT DEFAULT 1;
ALTER TABLE app_users ALTER COLUMN email SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN content SET NOT NULL;
ALTER TABLE users_profiles ALTER COLUMN user_id SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'active';
ALTER TABLE app_users ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_assignments ALTER COLUMN role_name SET DEFAULT 'member';
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE project_tasks ADD COLUMN labels TEXT[];
ALTER TABLE app_users ADD COLUMN contact_number VARCHAR(30);
ALTER TABLE users_profiles ADD COLUMN avatar_url TEXT;
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20) DEFAULT 'private';
ALTER TABLE project_tasks ADD COLUMN dependencies INT[];
ALTER TABLE task_comments ADD COLUMN edit_count INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN department_id INT;
ALTER TABLE app_users ADD COLUMN signup_ip VARCHAR(45);
ALTER TABLE users_profiles ADD COLUMN newsletter_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN milestone_count INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_assignments ADD COLUMN is_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE app_users ADD COLUMN password_hash TEXT;
ALTER TABLE users_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN time_spent_hours INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN reactions TEXT;
ALTER TABLE project_assignments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE app_users ADD COLUMN account_type VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN audit_log TEXT;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN team_id INT;
ALTER TABLE app_users ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN social_links TEXT;
ALTER TABLE projects ADD COLUMN quality_score DECIMAL(5, 2);
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reply_to_id INT;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);