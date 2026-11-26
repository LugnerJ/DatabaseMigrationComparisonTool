DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS auditor_read;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority SMALLINT DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(8, 2)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO service_app;
GRANT SELECT ON TABLE users TO auditor_read;
GRANT SELECT ON TABLE projects TO auditor_read;
GRANT SELECT ON TABLE project_members TO auditor_read;
GRANT SELECT ON TABLE project_tasks TO auditor_read;
GRANT SELECT ON TABLE task_comments TO auditor_read;
GRANT SELECT ON TABLE project_assignments TO auditor_read;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN timezone_offset INTEGER;
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_units VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN workload_allocation NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
INSERT INTO users (username, email) VALUES ('admin', 'admin@system.local');
INSERT INTO projects (name, budget) VALUES ('Migration Alpha', 50000.00);
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Initialize Database Schemas');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial setup complete');
INSERT INTO project_assignments (task_id, user_id) VALUES (1, 1);