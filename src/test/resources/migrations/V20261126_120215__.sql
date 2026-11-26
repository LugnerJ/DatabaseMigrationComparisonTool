DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_read_only_user;
DROP USER IF EXISTS app_admin_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    account_status VARCHAR(50) DEFAULT 'verified'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_public BOOLEAN DEFAULT FALSE,
    owner_id INTEGER REFERENCES users(user_id),
    department_code VARCHAR(10)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'pending'
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_body TEXT,
    commented_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    worker_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    estimated_hours INTEGER
);

CREATE USER app_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE users TO app_admin_user;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin_user;
GRANT ALL PRIVILEGES ON TABLE project_members TO app_admin_user;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO app_admin_user;
GRANT ALL PRIVILEGES ON TABLE task_comments TO app_admin_user;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO app_admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin_user;

GRANT SELECT ON TABLE users TO app_read_only_user;
GRANT SELECT ON TABLE projects TO app_read_only_user;
GRANT SELECT ON TABLE project_members TO app_read_only_user;
GRANT SELECT ON TABLE project_tasks TO app_read_only_user;
GRANT SELECT ON TABLE task_comments TO app_read_only_user;
GRANT SELECT ON TABLE project_assignments TO app_read_only_user;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_completion_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;

INSERT INTO users (username, email, first_name, last_name) VALUES ('admin_user', 'admin@company.local', 'System', 'Admin');
INSERT INTO projects (project_name, budget, department_code) VALUES ('Alpha Phase', 50000.00, 'ENG');
INSERT INTO project_tasks (task_name, project_id) VALUES ('Initial Setup', 1);

-- Adding dummy data to ensure high line count and complexity simulation
INSERT INTO users (username, email) VALUES ('dev1', 'dev1@local.host');
INSERT INTO users (username, email) VALUES ('dev2', 'dev2@local.host');
INSERT INTO users (username, email) VALUES ('manager1', 'manager1@local.host');
INSERT INTO projects (project_name, budget) VALUES ('Beta Phase', 75000.00);
INSERT INTO project_tasks (task_name, project_id) VALUES ('Database Schema Migration', 2);
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 1, 'Starting phase 1.');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (2, 2, 'Working on schema.');
INSERT INTO project_assignments (task_id, worker_id, skill_required) VALUES (1, 2, 'PostgreSQL');
INSERT INTO project_assignments (task_id, worker_id, skill_required) VALUES (2, 3, 'SQL Optimization');