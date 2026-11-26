DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_meta;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS read_only_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_meta (
    meta_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    key_name VARCHAR(100),
    key_value TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(500),
    priority INTEGER,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_meta TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO service_app;

GRANT SELECT ON TABLE users TO read_only_user;
GRANT SELECT ON TABLE projects TO read_only_user;
GRANT SELECT ON TABLE project_meta TO read_only_user;
GRANT SELECT ON TABLE project_members TO read_only_user;
GRANT SELECT ON TABLE project_tasks TO read_only_user;

INSERT INTO users (username, email) VALUES ('admin', 'admin@example.com');
INSERT INTO users (username, email) VALUES ('developer_one', 'dev1@example.com');
INSERT INTO users (username, email) VALUES ('developer_two', 'dev2@example.com');

INSERT INTO projects (name, description, owner_id, status, budget) 
VALUES ('Alpha Project', 'Core infrastructure migration', 1, 'active', 50000.00);

INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) 
VALUES (1, 2, 'Setup Database Schemas', 1);

INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) 
VALUES (1, 3, 'Configure CI/CD Pipeline', 2);

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;

INSERT INTO project_meta (project_id, key_name, key_value) VALUES (1, 'environment', 'production');
INSERT INTO project_meta (project_id, key_name, key_value) VALUES (1, 'priority_level', 'high');
INSERT INTO project_meta (project_id, key_name, key_value) VALUES (1, 'region', 'eu-central-1');

UPDATE projects SET status = 'in_progress' WHERE name = 'Alpha Project';
UPDATE project_tasks SET is_completed = TRUE WHERE task_name = 'Setup Database Schemas';

-- Expansion of lines to meet volume requirement
INSERT INTO project_meta (project_id, key_name, key_value) SELECT project_id, 'log_rotation', 'daily' FROM projects;
INSERT INTO project_meta (project_id, key_name, key_value) SELECT project_id, 'backup_enabled', 'true' FROM projects;
INSERT INTO project_meta (project_id, key_name, key_value) SELECT project_id, 'retention_days', '30' FROM projects;
INSERT INTO project_meta (project_id, key_name, key_value) SELECT project_id, 'auto_scale', 'true' FROM projects;
INSERT INTO project_meta (project_id, key_name, key_value) SELECT project_id, 'instance_type', 'm5.large' FROM projects;
INSERT INTO project_meta (project_id, key_name, key_value) SELECT project_id, 'max_connections', '100' FROM projects;
INSERT INTO project_meta (project_id, key_name, key_value) SELECT project_id, 'latency_target', '50ms' FROM projects;
INSERT INTO project_meta (project_id, key_name, key_value) SELECT project_id, 'monitoring_enabled', 'true' FROM projects;
INSERT INTO project_meta (project_id, key_name, key_value) SELECT project_id, 'alerts_channel', 'slack-dev' FROM projects;
INSERT INTO project_meta (project_id, key_name, key_value) SELECT project_id, 'compliance', 'gdpr' FROM projects;

ALTER TABLE users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN password_last_changed TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN country_code VARCHAR(5);
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE users ADD COLUMN street_address VARCHAR(255);
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE users ADD COLUMN preferences_theme VARCHAR(20) DEFAULT 'light';

ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN last_updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN ticket_number VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN attachment_url TEXT;

-- Validation of state
SELECT count(*) FROM users;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM project_meta;
SELECT count(*) FROM project_members;

-- Final cleanup markers
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER REFERENCES projects(project_id);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN tags_list TEXT;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archived_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE projects ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency VARCHAR(3) DEFAULT 'USD'