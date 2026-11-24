DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_read;

CREATE TABLE users_app (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(20) DEFAULT 'user'
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INT REFERENCES users_app(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INT DEFAULT 1,
    due_date TIMESTAMP,
    assigned_to INT REFERENCES users_app(id)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    user_id INT REFERENCES users_app(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES users_app(id),
    assigned_role VARCHAR(50),
    PRIMARY KEY (project_id, user_id)
);

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;

INSERT INTO users_app (username, email, role) VALUES ('admin_user', 'admin@example.com', 'admin');
INSERT INTO users_app (username, email, role) VALUES ('dev_user', 'dev@example.com', 'developer');
INSERT INTO projects (project_name, description, budget, status) VALUES ('Project Alpha', 'Main Migration Project', 50000.00, 'active');

ALTER TABLE projects ADD COLUMN version_count INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 5;
ALTER TABLE projects ADD COLUMN last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN team_size INT;
ALTER TABLE projects ADD COLUMN completion_percentage INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;

ALTER TABLE tasks ADD COLUMN estimation_hours INT;
ALTER TABLE tasks ADD COLUMN actual_hours INT;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN milestone VARCHAR(100);
ALTER TABLE tasks ADD COLUMN complexity_score INT;
ALTER TABLE tasks ADD COLUMN blocked_by_id INT;
ALTER TABLE tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN recurrence_pattern VARCHAR(50);
ALTER TABLE tasks ADD COLUMN notification_sent BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN attachment_url TEXT;

ALTER TABLE users_app ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_app ADD COLUMN department VARCHAR(50);
ALTER TABLE users_app ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users_app ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users_app ADD COLUMN preferences TEXT;
ALTER TABLE users_app ADD COLUMN avatar_path VARCHAR(255);
ALTER TABLE users_app ADD COLUMN manager_id INT;
ALTER TABLE users_app ADD COLUMN hire_date DATE;
ALTER TABLE users_app ADD COLUMN skills TEXT;
ALTER TABLE users_app ADD COLUMN employment_type VARCHAR(20);

ALTER TABLE task_comments ADD COLUMN edit_count INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'public';
ALTER TABLE task_comments ADD COLUMN parent_comment_id INT;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN sentiment_score INT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_id INT;
ALTER TABLE task_comments ADD COLUMN system_generated BOOLEAN DEFAULT FALSE;

ALTER TABLE project_assignments ADD COLUMN join_date DATE;
ALTER TABLE project_assignments ADD COLUMN leave_date DATE;
ALTER TABLE project_assignments ADD COLUMN workload_percentage INT;
ALTER TABLE project_assignments ADD COLUMN is_primary_project BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN reporting_line_id INT;
ALTER TABLE project_assignments ADD COLUMN assigned_by INT;
ALTER TABLE project_assignments ADD COLUMN note TEXT;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN last_review_date DATE;
ALTER TABLE project_assignments ADD COLUMN is_active_assignment BOOLEAN DEFAULT TRUE;