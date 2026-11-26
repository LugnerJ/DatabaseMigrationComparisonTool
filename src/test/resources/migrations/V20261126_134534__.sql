DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    bio TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    project_name VARCHAR(255) NOT NULL,
    project_description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    task_name VARCHAR(255) NOT NULL,
    task_details TEXT,
    priority INTEGER,
    due_date TIMESTAMP
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_level VARCHAR(20),
    message TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;

INSERT INTO users_profiles (username, email, first_name, last_name, bio) VALUES ('admin_user', 'admin@example.com', 'System', 'Admin', 'Primary administrator account');
INSERT INTO projects (owner_id, project_name, budget, status) VALUES (1, 'Alpha Project', 50000.00, 'In Progress');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Initialize DB', 1);

INSERT INTO system_logs (log_level, message) VALUES ('INFO', 'Initial setup complete');
INSERT INTO system_logs (log_level, message) VALUES ('INFO', 'Users created');
INSERT INTO system_logs (log_level, message) VALUES ('INFO', 'Permissions granted');
INSERT INTO system_logs (log_level, message) VALUES ('INFO', 'Tables populated');

ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS completed BOOLEAN DEFAULT FALSE;

CREATE INDEX idx_user_username ON users_profiles(username);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_logs_created ON system_logs(created_at);

INSERT INTO system_logs (log_level, message) VALUES ('DEBUG', 'Index creation verified');
INSERT INTO system_logs (log_level, message) VALUES ('DEBUG', 'Additional columns added');

COMMENT ON TABLE users_profiles IS 'Storage for system users';
COMMENT ON TABLE projects IS 'Project tracking table';
COMMENT ON TABLE project_tasks IS 'Task breakdown for projects';

INSERT INTO system_logs (log_level, message) VALUES ('INFO', 'Migration sequence finalized successfully');