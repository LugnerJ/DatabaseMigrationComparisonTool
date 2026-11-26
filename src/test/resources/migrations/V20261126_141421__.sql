DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_viewer;
CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    bio TEXT,
    avatar_url VARCHAR(512),
    last_login TIMESTAMP WITH TIME ZONE,
    CONSTRAINT fk_user FOREIGN KEY(user_id) REFERENCES application_users(user_id)
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    severity VARCHAR(50),
    message TEXT,
    event_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER,
    CONSTRAINT fk_manager FOREIGN KEY(manager_id) REFERENCES application_users(user_id)
);
CREATE TABLE project_metadata (
    metadata_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL UNIQUE,
    tags TEXT[],
    is_public BOOLEAN DEFAULT FALSE,
    external_reference VARCHAR(100),
    CONSTRAINT fk_project FOREIGN KEY(project_id) REFERENCES projects(project_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role VARCHAR(100),
    CONSTRAINT fk_member_project FOREIGN KEY(project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_member_user FOREIGN KEY(user_id) REFERENCES application_users(user_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    status VARCHAR(50),
    due_date TIMESTAMP WITH TIME ZONE,
    CONSTRAINT fk_task_project FOREIGN KEY(project_id) REFERENCES projects(project_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    content TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_comment_task FOREIGN KEY(task_id) REFERENCES project_tasks(task_id),
    CONSTRAINT fk_comment_user FOREIGN KEY(user_id) REFERENCES application_users(user_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    member_id INTEGER NOT NULL,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_assign_task FOREIGN KEY(task_id) REFERENCES project_tasks(task_id),
    CONSTRAINT fk_assign_member FOREIGN KEY(member_id) REFERENCES project_members(member_id)
);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_viewer;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_manager;
INSERT INTO application_users (username, email) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO projects (project_name, budget) VALUES ('Migration Alpha', 50000.00);
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Initial Schema Setup', 'COMPLETED');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Table Migration', 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'User Role Mapping', 'TODO');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Constraint Validation', 'TODO');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Performance Tuning', 'TODO');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Index Review', 'TODO');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Backup Routine', 'TODO');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Deployment', 'TODO');
INSERT INTO system_logs (severity, message) VALUES ('INFO', 'Migration sequence initialized');
INSERT INTO system_logs (severity, message) VALUES ('INFO', 'Tables created successfully');
INSERT INTO system_logs (severity, message) VALUES ('INFO', 'Roles assigned successfully');
INSERT INTO system_logs (severity, message) VALUES ('INFO', 'Initial test data populated');
INSERT INTO system_logs (severity, message) VALUES ('INFO', 'Schema migration process complete');
INSERT INTO system_logs (severity, message) VALUES ('WARNING', 'Temporary user roles applied');
INSERT INTO system_logs (severity, message) VALUES ('INFO', 'System audit trail started');
INSERT INTO system_logs (severity, message) VALUES ('INFO', 'Environment validated');
INSERT INTO system_logs (severity, message) VALUES ('INFO', 'PostgreSQL 16 compatibility checked');
INSERT INTO system_logs (severity, message) VALUES ('INFO', 'Database sequence objects refreshed');
INSERT INTO system_logs (severity, message) VALUES ('INFO', 'Primary key constraints verified');
INSERT INTO system_logs (severity, message) VALUES ('INFO', 'Foreign key relationships confirmed');
INSERT INTO system_logs (severity, message) VALUES ('INFO', 'User permission grants committed');
INSERT INTO system_logs (severity, message) VALUES ('INFO', 'Final migration state saved');