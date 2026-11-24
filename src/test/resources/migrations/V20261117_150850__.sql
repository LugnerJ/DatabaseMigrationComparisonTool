DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_editor;
CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_app (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'user'
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users_app(id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users_app(id),
    title VARCHAR(500) NOT NULL,
    details TEXT,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    completed_at TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES users_app(id),
    comment_body TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_app(id),
    assigned_role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users_app TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO app_user_admin;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO app_user_editor;
GRANT SELECT, INSERT, UPDATE ON TABLE tasks TO app_user_editor;
GRANT SELECT, INSERT ON TABLE task_comments TO app_user_editor;
INSERT INTO users_app (username, email, role) VALUES ('admin_user', 'admin@corp.com', 'admin');
INSERT INTO users_app (username, email, role) VALUES ('editor_user', 'editor@corp.com', 'editor');
INSERT INTO projects (name, description, owner_id, budget, start_date, status) VALUES ('Migration Alpha', 'Initial database setup', 1, 50000.00, '2024-01-01', 'active');
INSERT INTO tasks (project_id, title, details, priority) VALUES (1, 'Setup Schema', 'Define all table structures', 5);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Schema deployment initiated.');
INSERT INTO project_assignments (project_id, user_id, assigned_role) VALUES (1, 2, 'Developer');
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_tasks_assigned ON tasks(assigned_to);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_comments_author ON task_comments(author_id);
INSERT INTO projects (name, description, owner_id, budget, start_date, status) VALUES ('Migration Beta', 'Secondary infrastructure', 1, 25000.00, '2024-02-01', 'active');
INSERT INTO tasks (project_id, title, details, priority) VALUES (2, 'Auth Module', 'Implement user authentication', 4);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 2, 'Auth module is under construction.');
INSERT INTO project_assignments (project_id, user_id, assigned_role) VALUES (2, 1, 'Lead');
ALTER TABLE users_app ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
INSERT INTO projects (name, description, owner_id, budget, start_date, status) VALUES ('Migration Gamma', 'Optimization phase', 1, 10000.00, '2024-03-01', 'active');
INSERT INTO tasks (project_id, title, details, priority) VALUES (3, 'Indexing', 'Review query performance', 3);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (3, 1, 'Performance tuning started.');
INSERT INTO project_assignments (project_id, user_id, assigned_role) VALUES (3, 2, 'DBA');
INSERT INTO users_app (username, email, role) VALUES ('guest_user', 'guest@corp.com', 'guest');
INSERT INTO projects (name, description, owner_id, budget, start_date, status) VALUES ('Migration Delta', 'Reporting tool', 1, 75000.00, '2024-04-01', 'active');
INSERT INTO tasks (project_id, title, details, priority) VALUES (4, 'Report Engine', 'Build reporting dash', 2);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (4, 2, 'Engine requirements gathered.');
INSERT INTO project_assignments (project_id, user_id, assigned_role) VALUES (4, 1, 'Manager');
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE users_app ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN attachment_ref VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(10);
INSERT INTO projects (name, description, owner_id, budget, start_date, status) VALUES ('Migration Epsilon', 'Security audit', 1, 15000.00, '2024-05-01', 'active');
INSERT INTO tasks (project_id, title, details, priority) VALUES (5, 'Pen Test', 'Audit system vulnerabilities', 5);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (5, 1, 'Auditing started.');
INSERT INTO project_assignments (project_id, user_id, assigned_role) VALUES (5, 2, 'Security Engineer');
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE users_app ALTER COLUMN username SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_body SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN department VARCHAR(100);
ALTER TABLE tasks ADD COLUMN due_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_app ADD COLUMN department_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20) DEFAULT 'active';
INSERT INTO projects (name, description, owner_id, budget, start_date, status) VALUES ('Migration Zeta', 'Legacy cleanup', 1, 5000.00, '2024-06-01', 'active');
INSERT INTO tasks (project_id, title, details, priority) VALUES (6, 'Decommission', 'Remove legacy tables', 1);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (6, 2, 'Cleanup task assigned.');
INSERT INTO project_assignments (project_id, user_id, assigned_role) VALUES (6, 1, 'Admin');
ALTER TABLE projects ADD COLUMN location_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE users_app ADD COLUMN location_id INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'public';
ALTER TABLE project_assignments ADD COLUMN notes TEXT;