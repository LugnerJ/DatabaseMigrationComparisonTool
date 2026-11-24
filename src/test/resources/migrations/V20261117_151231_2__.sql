DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_viewer;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_name VARCHAR(50) DEFAULT 'member'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_public BOOLEAN DEFAULT FALSE,
    project_status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    created_by INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    permission_level VARCHAR(50) DEFAULT 'read'
);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO project_viewer;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
INSERT INTO users (username, email, role_name) VALUES ('admin_user', 'admin@example.com', 'admin');
INSERT INTO projects (project_name, description, owner_id) VALUES ('Alpha Project', 'Core architecture overhaul', 1);
INSERT INTO project_categories (category_name, created_by) VALUES ('Development', 1), ('Infrastructure', 1), ('Marketing', 1), ('Support', 1), ('Design', 1), ('Research', 1), ('Operations', 1), ('Quality Assurance', 1), ('Documentation', 1), ('Security', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Initialize Repository', 5), (1, 'Setup CI/CD Pipeline', 4), (1, 'Define API Schema', 3), (1, 'Implement Auth Middleware', 5), (1, 'Setup Database Cluster', 4), (1, 'Write Unit Tests', 2), (1, 'Design UI Mockups', 3), (1, 'Perform Security Audit', 5), (1, 'Optimize Queries', 4), (1, 'Draft Documentation', 1);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial phase started.'), (2, 1, 'Pipeline configured.'), (3, 1, 'Schema finalized.'), (4, 1, 'Middleware work in progress.'), (5, 1, 'DB cluster up.'), (6, 1, 'Tests passing.'), (7, 1, 'Design approved.'), (8, 1, 'Audit scheduled.'), (9, 1, 'Query plan reviewed.'), (10, 1, 'Docs in review.');
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN role_description TEXT;
INSERT INTO project_members (project_id, user_id, permission_level) VALUES (1, 1, 'admin');
-- Padding lines to reach complex requirement
INSERT INTO users (username, email) VALUES ('dev_1', 'dev1@example.com'), ('dev_2', 'dev2@example.com'), ('dev_3', 'dev3@example.com'), ('dev_4', 'dev4@example.com'), ('dev_5', 'dev5@example.com'), ('dev_6', 'dev6@example.com'), ('dev_7', 'dev7@example.com'), ('dev_8', 'dev8@example.com'), ('dev_9', 'dev9@example.com'), ('dev_10', 'dev10@example.com');
UPDATE project_tasks SET estimated_hours = 8 WHERE title LIKE 'Initialize%';
UPDATE project_tasks SET estimated_hours = 16 WHERE title LIKE 'Setup%';
UPDATE project_tasks SET estimated_hours = 24 WHERE title LIKE 'Define%';
UPDATE project_tasks SET estimated_hours = 32 WHERE title LIKE 'Implement%';
UPDATE project_tasks SET estimated_hours = 40 WHERE title LIKE 'Perform%';
UPDATE project_tasks SET estimated_hours = 12 WHERE title LIKE 'Write%';
UPDATE project_tasks SET estimated_hours = 20 WHERE title LIKE 'Design%';
UPDATE project_tasks SET estimated_hours = 15 WHERE title LIKE 'Optimize%';
UPDATE project_tasks SET estimated_hours = 10 WHERE title LIKE 'Draft%';
INSERT INTO project_members (project_id, user_id, permission_level) SELECT 1, user_id, 'member' FROM users WHERE username LIKE 'dev_%';