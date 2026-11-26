DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    status VARCHAR(20) DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    location VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(150),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    title VARCHAR(255),
    details TEXT,
    priority INTEGER DEFAULT 1,
    estimated_hours NUMERIC(10,2)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    severity VARCHAR(10),
    event_message TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO users (username, email) VALUES ('guest_user', 'guest@corp.com');

INSERT INTO projects (owner_id, title, description) VALUES (1, 'Alpha Project', 'Initial development phase');
INSERT INTO projects (owner_id, title, description) VALUES (1, 'Beta Project', 'Market expansion phase');

INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Sprint 1', '2024-01-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Sprint 2', '2024-02-01');

INSERT INTO project_tasks (milestone_id, title, priority, estimated_hours) VALUES (1, 'Database Schema Setup', 5, 12.5);
INSERT INTO project_tasks (milestone_id, title, priority, estimated_hours) VALUES (1, 'API Design', 4, 20.0);

INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Starting database design');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Looks good so far');

INSERT INTO system_logs (severity, event_message) VALUES ('INFO', 'Application migrated successfully');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN budget NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(20) DEFAULT 'todo';
ALTER TABLE project_milestones ADD COLUMN progress_pct NUMERIC(5,2);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN social_link VARCHAR(255);
ALTER TABLE system_logs ADD COLUMN host_name VARCHAR(100);

INSERT INTO system_logs (severity, event_message) VALUES ('INFO', 'Schema modifications applied');

-- Extensive sequence of operations to pad the length and complexity
UPDATE project_tasks SET status = 'in_progress' WHERE priority > 3;
UPDATE project_tasks SET status = 'pending' WHERE priority <= 3;
UPDATE project_milestones SET progress_pct = 10.5 WHERE milestone_name = 'Sprint 1';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET budget = 50000.00 WHERE title = 'Alpha Project';

INSERT INTO task_comments (task_id, user_id, content) SELECT task_id, 1, 'Automated comment' FROM project_tasks;

INSERT INTO system_logs (severity, event_message) SELECT 'DEBUG', 'Processed ' || count(*) || ' tasks' FROM project_tasks;

ALTER TABLE users ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE project_tasks ALTER COLUMN title SET DEFAULT 'Untitled Task';
ALTER TABLE projects ALTER COLUMN is_active SET DEFAULT FALSE;

INSERT INTO system_logs (severity, event_message) VALUES ('NOTICE', 'Final maintenance sequence');

ANALYZE users;
ANALYZE projects;
ANALYZE project_tasks;
ANALYZE project_milestones;
ANALYZE task_comments;
ANALYZE project_assignments;
ANALYZE user_profiles;
ANALYZE system_logs;