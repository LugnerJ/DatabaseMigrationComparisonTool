DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_type VARCHAR(20) DEFAULT 'standard'
);

CREATE TABLE profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    bio TEXT,
    birth_date DATE,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planning'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    created_by INTEGER REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role VARCHAR(50) DEFAULT 'member'
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (project_name, budget) VALUES ('Migration Project Alpha', 50000.00);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Initial Schema Setup', 5);
INSERT INTO profiles (user_id, first_name) VALUES (1, 'System');

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Started migration process');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 1, 'manager');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN alternate_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN department_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE profiles ADD COLUMN avatar_url VARCHAR(255);
ALTER TABLE profiles ADD COLUMN preferences TEXT;

INSERT INTO users (username, email) VALUES ('dev_user', 'dev@example.com');
INSERT INTO projects (project_name, budget) VALUES ('Data Sync Task', 12000.00);
INSERT INTO tasks (project_id, title, priority) VALUES (2, 'Validate constraints', 3);
INSERT INTO profiles (user_id, first_name) VALUES (2, 'Developer');

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Validation passed');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (2, 2, 'engineer');

ALTER TABLE projects ADD COLUMN location VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE profiles ADD COLUMN signature TEXT;
ALTER TABLE users ADD COLUMN department VARCHAR(50);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;

INSERT INTO users (username, email) VALUES ('qa_user', 'qa@example.com');
INSERT INTO projects (project_name, budget) VALUES ('Performance Testing', 8000.00);
INSERT INTO tasks (project_id, title, priority) VALUES (3, 'Run benchmark', 4);
INSERT INTO profiles (user_id, first_name) VALUES (3, 'Tester');

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'Benchmarks look stable');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (3, 3, 'tester');

ALTER TABLE users ADD COLUMN failed_login_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE profiles ADD COLUMN theme_setting VARCHAR(20);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE profiles ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;

INSERT INTO users (username, email) VALUES ('hr_user', 'hr@example.com');
INSERT INTO projects (project_name, budget) VALUES ('HR System Update', 25000.00);
INSERT INTO tasks (project_id, title, priority) VALUES (4, 'Update records', 2);
INSERT INTO profiles (user_id, first_name) VALUES (4, 'HR Manager');

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 4, 'Records processed successfully');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (4, 4, 'admin');

ALTER TABLE users ADD COLUMN access_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE tasks ADD COLUMN status VARCHAR(20) DEFAULT 'open';
ALTER TABLE profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN audit_required BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN secret_question TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN assignee_id INTEGER REFERENCES users(user_id);
ALTER TABLE profiles ADD COLUMN social_handle VARCHAR(100);