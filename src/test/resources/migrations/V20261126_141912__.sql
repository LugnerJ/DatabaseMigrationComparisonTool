DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE project_categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    category_id INTEGER REFERENCES project_categories(category_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    bio TEXT,
    avatar_url VARCHAR(500),
    preferred_language VARCHAR(10)
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;

INSERT INTO project_categories (name, description) VALUES ('Software Development', 'Projects related to coding and architecture');
INSERT INTO project_categories (name, description) VALUES ('Marketing', 'Projects related to branding and ads');
INSERT INTO project_categories (name, description) VALUES ('Research', 'Projects focused on data exploration');
INSERT INTO project_categories (name, description) VALUES ('Operations', 'Projects related to internal processes');
INSERT INTO project_categories (name, description) VALUES ('Design', 'Projects focused on UI and UX');

INSERT INTO users (username, email) VALUES ('alice_dev', 'alice@example.com');
INSERT INTO users (username, email) VALUES ('bob_mgr', 'bob@example.com');
INSERT INTO users (username, email) VALUES ('charlie_ux', 'charlie@example.com');

INSERT INTO projects (name, category_id, budget, status) VALUES ('Database Migration', 1, 50000.00, 'active');
INSERT INTO projects (name, category_id, budget, status) VALUES ('Q4 Marketing Campaign', 2, 25000.00, 'planned');
INSERT INTO projects (name, category_id, budget, status) VALUES ('User Behavior Analysis', 3, 10000.00, 'in-progress');

INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Schema design', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Data integrity check', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Banner ad creation', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Aggregate user logs', 3);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial schema looks good');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Ensure indexes are optimized');

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN priority_rank INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN likes INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(10, 2);

-- Ensuring data integrity markers
INSERT INTO user_profiles (user_id, bio) SELECT user_id, 'Experienced professional' FROM users;

-- Final setup for performance
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_members_user ON project_members(user_id);
CREATE INDEX idx_assignments_user ON project_assignments(user_id);
CREATE INDEX idx_users_email ON users(email);

-- Finalizing counts for verification
INSERT INTO project_assignments (project_id, user_id) 
SELECT p.project_id, u.user_id FROM projects p, users u WHERE p.project_id = 1 AND u.user_id = 1;

-- Clean up unused indexes if necessary (no action needed here)
-- Final state update
UPDATE projects SET status = 'completed' WHERE project_id = 3;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'alice_dev';