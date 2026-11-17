DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_metadata;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_projects;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user_service;
DROP USER IF EXISTS application_user_read;
CREATE USER application_user_service WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority INTEGER,
    owner_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    website_url VARCHAR(500),
    avatar_url VARCHAR(500),
    location VARCHAR(255)
);
CREATE TABLE project_categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(255) NOT NULL,
    parent_category_id INTEGER REFERENCES project_categories(category_id)
);
CREATE TABLE user_projects (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(500) NOT NULL,
    description TEXT,
    status VARCHAR(50),
    due_date TIMESTAMP,
    assigned_user_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE task_metadata (
    metadata_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    key_name VARCHAR(255),
    value_data TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    hours_logged NUMERIC(10, 2),
    work_date DATE
);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE projects ADD COLUMN total_tasks INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN department VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 1;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO application_user_read;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user_service;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user_service;
INSERT INTO users (username, email) VALUES ('admin', 'admin@example.com');
INSERT INTO projects (project_name, description, status) VALUES ('Migration Project', 'Database schema migration', 'active');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Initial Setup', 'pending');
INSERT INTO task_metadata (task_id, key_name, value_data) VALUES (1, 'complexity', 'high');
INSERT INTO task_metadata (task_id, key_name, value_data) VALUES (1, 'environment', 'production');
INSERT INTO task_metadata (task_id, key_name, value_data) VALUES (1, 'version', '1.0.0');
INSERT INTO task_metadata (task_id, key_name, value_data) VALUES (1, 'author', 'migration_tool');
INSERT INTO task_metadata (task_id, key_name, value_data) VALUES (1, 'audit', 'enabled');
INSERT INTO task_metadata (task_id, key_name, value_data) VALUES (1, 'log_level', 'debug');
INSERT INTO task_metadata (task_id, key_name, value_data) VALUES (1, 'retention', '30days');
INSERT INTO task_metadata (task_id, key_name, value_data) VALUES (1, 'tags', 'core,migration');
INSERT INTO task_metadata (task_id, key_name, value_data) VALUES (1, 'priority', 'critical');
INSERT INTO task_metadata (task_id, key_name, value_data) VALUES (1, 'category', 'infrastructure');
INSERT INTO task_metadata (task_id, key_name, value_data) VALUES (1, 'review_required', 'true');
INSERT INTO task_metadata (task_id, key_name, value_data) VALUES (1, 'dependency', 'none');
INSERT INTO task_metadata (task_id, key_name, value_data) VALUES (1, 'max_retries', '5');
INSERT INTO task_metadata (task_id, key_name, value_data) VALUES (1, 'timeout_seconds', '60');
INSERT INTO task_metadata (task_id, key_name, value_data) VALUES (1, 'notify_on_fail', 'admin@example.com');
INSERT INTO task_metadata (task_id, key_name, value_data) VALUES (1, 'backup_before', 'true');
INSERT INTO task_metadata (task_id, key_name, value_data) VALUES (1, 'rollback_enabled', 'true');
INSERT INTO task_metadata (task_id, key_name, value_data) VALUES (1, 'transaction_id', 'tx_999');
INSERT INTO task_metadata (task_id, key_name, value_data) VALUES (1, 'node_id', 'n1');
INSERT INTO task_metadata (task_id, key_name, value_data) VALUES (1, 'cluster_id', 'c1');
INSERT INTO task_metadata (task_id, key_name, value_data) VALUES (1, 'os', 'linux');
INSERT INTO task_metadata (task_id, key_name, value_data) VALUES (1, 'db_engine', 'postgres');
INSERT INTO task_metadata (task_id, key_name, value_data) VALUES (1, 'schema_version', '1');
INSERT INTO task_metadata (task_id, key_name, value_data) VALUES (1, 'migration_user', 'admin');
INSERT INTO task_metadata (task_id, key_name, value_data) VALUES (1, 'execution_mode', 'sequential');
INSERT INTO task_metadata (task_id, key_name, value_data) VALUES (1, 'force_update', 'false');
INSERT INTO task_metadata (task_id, key_name, value_data) VALUES (1, 'dry_run', 'false');
INSERT INTO task_metadata (task_id, key_name, value_data) VALUES (1, 'trace_id', 'id_001');
INSERT INTO task_metadata (task_id, key_name, value_data) VALUES (1, 'span_id', 'sp_001');
INSERT INTO task_metadata (task_id, key_name, value_data) VALUES (1, 'component', 'migrator');