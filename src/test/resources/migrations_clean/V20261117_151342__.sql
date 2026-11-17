DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    preferences TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'draft',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(project_id, user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_level VARCHAR(20),
    event_message TEXT,
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    source_component VARCHAR(100),
    affected_record_id INTEGER
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON users_profiles TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON project_members TO app_user_read;
GRANT SELECT ON project_tasks TO app_user_read;
GRANT SELECT ON system_logs TO app_user_read;

GRANT SELECT, INSERT, UPDATE, DELETE ON users_profiles TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_logs TO app_user_write;

INSERT INTO users_profiles (username, email, bio) VALUES ('admin_user', 'admin@example.com', 'System Administrator');
INSERT INTO projects (owner_id, project_name, budget, status) VALUES (1, 'Alpha Project', 50000.00, 'active');
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Initial Setup', 2, 10.5);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Database Design', 3, 20.0);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'API Integration', 1, 40.0);
INSERT INTO system_logs (event_level, event_message, source_component) VALUES ('INFO', 'Migration complete', 'SYSTEM');

ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN labels TEXT[];
ALTER TABLE users_profiles ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_members ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;

INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Refactor Base Code', 2, 15.0);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Unit Test Coverage', 1, 25.0);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Deploy to Staging', 3, 5.0);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Security Review', 3, 12.0);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Documentation Update', 1, 8.0);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Performance Audit', 2, 22.0);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Load Testing', 2, 18.0);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Client Feedback Loop', 1, 10.0);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Data Migration', 3, 30.0);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Final Cleanup', 1, 4.0);

INSERT INTO system_logs (event_level, event_message, source_component) VALUES ('DEBUG', 'Added columns to tables', 'MIGRATION');
INSERT INTO system_logs (event_level, event_message, source_component) VALUES ('DEBUG', 'Inserted dummy tasks', 'MIGRATION');

UPDATE projects SET status = 'completed' WHERE project_id = 1;
UPDATE users_profiles SET is_active = TRUE WHERE username = 'admin_user';

ALTER TABLE system_logs ADD COLUMN transaction_id BIGINT;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_members ADD COLUMN access_level INTEGER DEFAULT 1;

INSERT INTO system_logs (event_level, event_message, source_component) VALUES ('INFO', 'Final update to migration schema', 'MIGRATION');

ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_members ADD COLUMN department_id INTEGER;
ALTER TABLE system_logs ADD COLUMN request_id UUID DEFAULT gen_random_uuid();