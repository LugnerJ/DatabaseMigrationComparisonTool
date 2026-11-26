DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_auth;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users_auth(user_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'draft'
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_auth(user_id),
    role VARCHAR(100) DEFAULT 'member',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users_auth(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users_auth(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users_auth(user_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;

INSERT INTO users_auth (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (owner_id, title, budget, status) VALUES (1, 'Alpha Project', 50000.00, 'active');
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Initial Setup', 1, 10);
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Starting the implementation phase');

ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users_auth ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_auth ADD COLUMN department VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN description_long TEXT;
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];
ALTER TABLE project_members ADD COLUMN permission_level INTEGER DEFAULT 1;

INSERT INTO users_auth (username, email) VALUES ('dev_user', 'dev@example.com');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'developer');

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Database Refactoring', 2, 2);
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 2, 'Migration script applied');

UPDATE users_auth SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET status = 'in_progress' WHERE title = 'Alpha Project';

INSERT INTO project_assignments (user_id, task_id) VALUES (2, 2);

INSERT INTO users_auth (username, email, department) VALUES ('qa_tester', 'qa@example.com', 'Testing');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'qa');

INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Security Audit', 3);

INSERT INTO task_comments (task_id, user_id, content) VALUES (3, 3, 'Audit pending');

INSERT INTO projects (owner_id, title, budget, status) VALUES (1, 'Beta Project', 12000.00, 'draft');

INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Design Phase', 1);

UPDATE projects SET status = 'active' WHERE title = 'Beta Project';

INSERT INTO task_comments (task_id, user_id, content) VALUES (4, 1, 'Beta project initialized');

INSERT INTO project_assignments (user_id, task_id) VALUES (1, 4);

ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE users_auth ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;

UPDATE users_auth SET last_updated = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE project_tasks SET complexity_score = 5 WHERE task_name = 'Initial Setup';
UPDATE project_tasks SET complexity_score = 8 WHERE task_name = 'Database Refactoring';

INSERT INTO users_auth (username, email) VALUES ('guest_user', 'guest@example.com');

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user;

INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 3, 'Verified task completion');

UPDATE project_tasks SET is_completed = TRUE WHERE task_name = 'Initial Setup';

COMMIT;