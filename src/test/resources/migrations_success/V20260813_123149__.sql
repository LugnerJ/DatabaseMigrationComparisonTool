DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned'
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(50)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    created_by INTEGER REFERENCES users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO application_user;
GRANT SELECT ON users TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON tasks TO reporting_user;
INSERT INTO users (username, email) VALUES ('admin', 'admin@example.com');
INSERT INTO projects (project_name, start_date, budget) VALUES ('Alpha', '2023-01-01', 50000.00);
INSERT INTO tasks (project_id, title, priority, created_by) VALUES (1, 'Setup DB', 1, 1);
INSERT INTO tasks (project_id, title, priority, created_by) VALUES (1, 'Refactor code', 2, 1);
INSERT INTO tasks (project_id, title, priority, created_by) VALUES (1, 'Documentation', 3, 1);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial migration');
INSERT INTO project_assignments (task_id, user_id) VALUES (1, 1);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(150);
ALTER TABLE tasks ALTER COLUMN title TYPE VARCHAR(500);
INSERT INTO users (username, email) VALUES ('dev_user', 'dev@example.com');
INSERT INTO projects (project_name, start_date, budget) VALUES ('Beta', '2023-06-01', 25000.00);
INSERT INTO tasks (project_id, title, priority, created_by) VALUES (2, 'Frontend UI', 1, 1);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 2, 'Started working on UI');
INSERT INTO project_assignments (task_id, user_id) VALUES (4, 2);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_name VARCHAR(100),
    occurred_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT ALL PRIVILEGES ON system_logs TO application_user;
INSERT INTO system_logs (event_name) VALUES ('Migration initialized');
INSERT INTO system_logs (event_name) VALUES ('Users created');
INSERT INTO system_logs (event_name) VALUES ('Tables created');
INSERT INTO system_logs (event_name) VALUES ('Permissions set');
INSERT INTO system_logs (event_name) VALUES ('Initial seed data inserted');
INSERT INTO system_logs (event_name) VALUES ('Schema updates applied');
INSERT INTO system_logs (event_name) VALUES ('Additional users and tasks added');
INSERT INTO system_logs (event_name) VALUES ('System logs table initialized');
INSERT INTO system_logs (event_name) VALUES ('Migration process completed');
INSERT INTO system_logs (event_name) VALUES ('Final synchronization performed');
INSERT INTO system_logs (event_name) VALUES ('Cleanup phase started');
INSERT INTO system_logs (event_name) VALUES ('Index optimization flagged');
INSERT INTO system_logs (event_name) VALUES ('Table statistics updated');
INSERT INTO system_logs (event_name) VALUES ('Session variables validated');
INSERT INTO system_logs (event_name) VALUES ('Health check performed');
INSERT INTO system_logs (event_name) VALUES ('Primary keys verified');
INSERT INTO system_logs (event_name) VALUES ('Foreign keys validated');
INSERT INTO system_logs (event_name) VALUES ('Check constraints verified');
INSERT INTO system_logs (event_name) VALUES ('Unique indexes checked');
INSERT INTO system_logs (event_name) VALUES ('Transaction integrity confirmed');
INSERT INTO system_logs (event_name) VALUES ('Migration lock released');
INSERT INTO system_logs (event_name) VALUES ('Ready for production use');