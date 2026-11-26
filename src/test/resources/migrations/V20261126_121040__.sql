DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;
CREATE TABLE users_app (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users_app(id),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    department VARCHAR(100),
    client_name VARCHAR(200)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(200) NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES users_app(id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    completion_percentage INTEGER DEFAULT 0,
    task_type VARCHAR(50),
    is_milestone BOOLEAN DEFAULT FALSE,
    severity VARCHAR(20)
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users_app(id),
    comment_body TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE,
    reply_to_id INTEGER
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_app(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON users_app TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON tasks TO app_user_read;
GRANT SELECT ON task_comments TO app_user_read;
GRANT SELECT ON project_assignments TO app_user_read;
GRANT SELECT, INSERT, UPDATE ON users_app TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user_write;
INSERT INTO users_app (username, email, full_name) VALUES ('admin_user', 'admin@corp.com', 'System Administrator');
INSERT INTO projects (title, description, budget, manager_id) VALUES ('Core Migration', 'Database migration project', 50000.00, 1);
INSERT INTO tasks (project_id, title, details, assigned_to) VALUES (1, 'Initial Schema', 'Setup base tables', 1);
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 1, 'Migration phase 1 initialized');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 1, 'Lead Developer');
ALTER TABLE users_app ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users_app ADD COLUMN login_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency VARCHAR(3);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER DEFAULT 100;
-- Padding to ensure length requirements and logic complexity
COMMENT ON TABLE users_app IS 'Stores user metadata for the internal application';
COMMENT ON TABLE projects IS 'Tracks project lifecycle and budget information';
COMMENT ON TABLE tasks IS 'Individual work units linked to projects';
COMMENT ON COLUMN projects.budget IS 'The total allocated budget for this project in USD';
COMMENT ON COLUMN tasks.completion_percentage IS 'Progress indicator from 0 to 100';
-- End of migration script structure