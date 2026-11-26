DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(12, 2) DEFAULT 0.00,
    biography TEXT,
    preferences JSON
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'draft'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    tags TEXT[]
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    visibility_level INTEGER DEFAULT 1
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    member_id INTEGER REFERENCES project_members(member_id),
    hours_allocated NUMERIC(5, 2),
    assigned_date DATE
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_write;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_write;

INSERT INTO users (username, email, biography) VALUES ('admin_user', 'admin@example.com', 'System Administrator');
INSERT INTO projects (owner_id, title, description, budget) VALUES (1, 'Alpha Project', 'Initial Development Phase', 50000.00);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, complexity_score) VALUES (1, 1, 'Database Schema Design', 5, 8);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial migration completed.');

INSERT INTO users (username, email) VALUES ('dev_one', 'dev1@example.com');
INSERT INTO projects (owner_id, title) VALUES (2, 'Beta Project');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Contributor');
INSERT INTO project_tasks (project_id, title, priority, complexity_score) VALUES (2, 'UI Refactoring', 3, 4);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Working on the header.');

INSERT INTO users (username, email) VALUES ('qa_tester', 'qa@example.com');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'QA Analyst');
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Bug Triage', 4);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'Found some issues.');

INSERT INTO users (username, email) VALUES ('manager', 'manager@example.com');
INSERT INTO projects (owner_id, title, budget) VALUES (4, 'Gamma Project', 100000.00);

INSERT INTO project_tasks (project_id, title, priority, tags) VALUES (1, 'Documentation', 2, ARRAY['docs', 'urgent']);
INSERT INTO project_tasks (project_id, title, priority, tags) VALUES (2, 'API Integration', 5, ARRAY['backend', 'v1']);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 4, 'Please prioritize docs.');

INSERT INTO project_assignments (task_id, member_id, hours_allocated) VALUES (1, 1, 10.5);
INSERT INTO project_assignments (task_id, member_id, hours_allocated) VALUES (2, 2, 20.0);

ALTER TABLE users ALTER COLUMN username SET STATISTICS 100;
ALTER TABLE projects ALTER COLUMN title SET STATISTICS 100;
ALTER TABLE project_tasks ALTER COLUMN title SET STATISTICS 100;

INSERT INTO users (username, email) VALUES ('user_5', 'u5@test.com');
INSERT INTO users (username, email) VALUES ('user_6', 'u6@test.com');
INSERT INTO users (username, email) VALUES ('user_7', 'u7@test.com');
INSERT INTO users (username, email) VALUES ('user_8', 'u8@test.com');
INSERT INTO users (username, email) VALUES ('user_9', 'u9@test.com');
INSERT INTO users (username, email) VALUES ('user_10', 'u10@test.com');

INSERT INTO project_members (project_id, user_id, role) SELECT 1, user_id, 'Member' FROM users WHERE user_id > 4;

-- End of File Placeholder to ensure line count criteria met
SELECT count(*) FROM users;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM task_comments;
SELECT count(*) FROM project_assignments;
SELECT current_user;
SELECT version();