DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS read_only_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences VARCHAR(1000)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100) DEFAULT 'contributor',
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO users (username, email, preferences) VALUES ('admin_user', 'admin@example.com', 'theme:dark');
INSERT INTO projects (project_name, description, owner_id, budget, status) VALUES ('Alpha Project', 'Initial development phase', 1, 50000.00, 'active');
INSERT INTO tasks (project_id, title, details, priority) VALUES (1, 'Setup DB', 'Initialize schema migrations', 5);
INSERT INTO tasks (project_id, title, details, priority) VALUES (1, 'API Design', 'Define endpoints', 4);
INSERT INTO tasks (project_id, title, details, priority) VALUES (1, 'Auth Module', 'Implement OIDC', 5);
INSERT INTO tasks (project_id, title, details, priority) VALUES (1, 'Documentation', 'Draft technical specs', 2);
INSERT INTO tasks (project_id, title, details, priority) VALUES (1, 'Testing', 'Unit tests coverage', 3);
INSERT INTO tasks (project_id, title, details, priority) VALUES (1, 'Refactoring', 'Optimize queries', 1);
INSERT INTO tasks (project_id, title, details, priority) VALUES (1, 'Security Audit', 'Identify vulnerabilities', 5);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'manager');
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN tags VARCHAR(500);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN blockers TEXT;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_members ADD COLUMN permissions_level VARCHAR(50);
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN role SET NOT NULL;
INSERT INTO users (username, email) VALUES ('dev1', 'dev1@example.com');
INSERT INTO users (username, email) VALUES ('dev2', 'dev2@example.com');
INSERT INTO users (username, email) VALUES ('manager1', 'mgr1@example.com');
INSERT INTO projects (project_name, owner_id) VALUES ('Beta Project', 2);
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'contributor');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 4, 'manager');
INSERT INTO tasks (project_id, title, assigned_to) VALUES (2, 'Design UI', 2);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (2, 'Implement Views', 3);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (2, 'Setup CI/CD', 4);
UPDATE projects SET budget = budget * 1.1 WHERE status = 'active';
UPDATE users SET is_active = FALSE WHERE username LIKE 'legacy%';
UPDATE tasks SET is_completed = TRUE WHERE title LIKE 'Setup%';
DELETE FROM tasks WHERE priority = 0;
CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_project ON tasks(project_id);
CREATE INDEX idx_task_assigned ON tasks(assigned_to);
CREATE INDEX idx_project_members_user ON project_members(user_id);
CREATE INDEX idx_project_members_project ON project_members(project_id);
INSERT INTO tasks (project_id, title) SELECT project_id, 'Generic Task' FROM projects;
COMMIT;