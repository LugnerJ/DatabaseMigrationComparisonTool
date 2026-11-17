DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    user_role VARCHAR(50),
    preferred_language VARCHAR(10)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INTEGER DEFAULT 1,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    category_code VARCHAR(10) UNIQUE
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_in_project VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users(user_id),
    status VARCHAR(50),
    estimated_hours INTEGER
);
CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    change_description TEXT,
    changed_by INTEGER REFERENCES users(user_id),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    category_id INTEGER REFERENCES project_categories(category_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_primary BOOLEAN DEFAULT FALSE
);
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON users TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON project_categories TO app_user_read;
GRANT SELECT ON project_members TO app_user_read;
GRANT SELECT ON project_tasks TO app_user_read;
GRANT SELECT ON task_history TO app_user_read;
GRANT SELECT ON task_comments TO app_user_read;
GRANT SELECT ON project_assignments TO app_user_read;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_categories TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_history TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user_write;
ALTER TABLE users ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN IF NOT EXISTS bio TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS department VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS attachment_path VARCHAR(500);
INSERT INTO users (username, email, user_role) VALUES ('admin', 'admin@sys.com', 'SUPER');
INSERT INTO project_categories (category_name, category_code) VALUES ('Development', 'DEV');
INSERT INTO project_categories (category_name, category_code) VALUES ('Design', 'DES');
INSERT INTO project_categories (category_name, category_code) VALUES ('Marketing', 'MKT');
INSERT INTO projects (title, description, status) VALUES ('Initial Platform Migration', 'Migration project for enterprise data', 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Schema Creation', 'DONE');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'User Mapping', 'OPEN');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial migration step completed successfully.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Pending review of user roles.');
UPDATE users SET is_active = TRUE WHERE username = 'admin';
UPDATE projects SET status = 'COMPLETED' WHERE title = 'Initial Platform Migration';
UPDATE project_tasks SET estimated_hours = 10 WHERE task_name = 'Schema Creation';
INSERT INTO task_history (task_id, change_description, changed_by) VALUES (1, 'Status updated to DONE', 1);
INSERT INTO project_assignments (project_id, category_id) VALUES (1, 1);
INSERT INTO project_members (project_id, user_id, role_in_project) VALUES (1, 1, 'Lead');
-- end of migration script</code>