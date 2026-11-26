DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES users(user_id),
    full_name VARCHAR(200),
    bio TEXT,
    timezone VARCHAR(50),
    last_login TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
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
    status VARCHAR(50),
    priority INTEGER,
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(50),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor VARCHAR(100)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    is_lead BOOLEAN DEFAULT FALSE,
    allocation_percentage INTEGER,
    notes TEXT
);
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO projects (name, description, budget) VALUES ('Migration Project', 'Complex infrastructure update', 50000.00);
INSERT INTO tasks (title, status, priority) VALUES ('Init database', 'IN_PROGRESS', 1);
INSERT INTO tasks (title, status, priority) VALUES ('Set permissions', 'PENDING', 2);
INSERT INTO tasks (title, status, priority) VALUES ('Review indices', 'PENDING', 3);
INSERT INTO tasks (title, status, priority) VALUES ('Update docs', 'PENDING', 4);
INSERT INTO tasks (title, status, priority) VALUES ('Cleanup logs', 'PENDING', 5);
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Initial setup complete');
INSERT INTO audit_logs (table_name, operation, actor) VALUES ('users', 'INSERT', 'admin_user');
INSERT INTO audit_logs (table_name, operation, actor) VALUES ('projects', 'INSERT', 'admin_user');
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN entry_version INTEGER DEFAULT 1;
UPDATE users SET last_updated = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET is_active = TRUE WHERE name = 'Migration Project';
UPDATE tasks SET complexity_score = 10 WHERE priority = 1;
UPDATE user_profiles SET internal_rank = 5 WHERE user_id = 1;
UPDATE project_assignments SET entry_version = 2 WHERE assignment_id = 1;
INSERT INTO users (username, email) VALUES ('dev1', 'dev1@corp.com');
INSERT INTO users (username, email) VALUES ('dev2', 'dev2@corp.com');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'DEVELOPER');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'TESTER');
INSERT INTO tasks (title, status, priority, complexity_score) VALUES ('Refactor modules', 'TODO', 3, 8);
INSERT INTO tasks (title, status, priority, complexity_score) VALUES ('Write unit tests', 'TODO', 2, 7);
INSERT INTO tasks (title, status, priority, complexity_score) VALUES ('Deploy to prod', 'TODO', 1, 12);
INSERT INTO tasks (title, status, priority, complexity_score) VALUES ('Performance tuning', 'TODO', 4, 15);
INSERT INTO tasks (title, status, priority, complexity_score) VALUES ('Security audit', 'TODO', 1, 20);
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 2, 'Pending review');
INSERT INTO task_comments (task_id, user_id, content) VALUES (3, 3, 'Need more resources');
INSERT INTO audit_logs (table_name, operation, actor) VALUES ('tasks', 'INSERT', 'dev1');
INSERT INTO audit_logs (table_name, operation, actor) VALUES ('tasks', 'INSERT', 'dev2');
INSERT INTO audit_logs (table_name, operation, actor) VALUES ('project_members', 'INSERT', 'admin_user');
INSERT INTO project_assignments (project_id, user_id, is_lead, allocation_percentage) VALUES (1, 2, TRUE, 100);
INSERT INTO project_assignments (project_id, user_id, is_lead, allocation_percentage) VALUES (1, 3, FALSE, 50);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN estimation_hours NUMERIC(10, 2);
ALTER TABLE user_profiles ADD COLUMN department VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN start_date DATE DEFAULT CURRENT_DATE;
UPDATE users SET phone_number = '555-0101' WHERE username = 'admin_user';
UPDATE projects SET priority_level = 1 WHERE name = 'Migration Project';
UPDATE tasks SET estimation_hours = 5.5 WHERE title = 'Init database';
UPDATE user_profiles SET department = 'Engineering' WHERE user_id = 1;
UPDATE project_assignments SET start_date = '2023-01-01' WHERE assignment_id = 1;
COMMIT;