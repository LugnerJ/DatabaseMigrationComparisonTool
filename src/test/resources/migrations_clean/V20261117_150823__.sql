DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS migration_app_user;
DROP USER IF EXISTS read_only_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE profiles (
    user_id INTEGER PRIMARY KEY REFERENCES users(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    phone_number VARCHAR(20),
    theme_preference VARCHAR(50) DEFAULT 'light',
    notification_enabled BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'draft'
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority VARCHAR(20) DEFAULT 'medium',
    due_date TIMESTAMP WITH TIME ZONE,
    completed_at TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER
);
CREATE TABLE task_assignments (
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role VARCHAR(50) DEFAULT 'contributor',
    PRIMARY KEY (task_id, user_id)
);
CREATE TABLE user_sessions (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    session_token VARCHAR(512) NOT NULL,
    ip_address VARCHAR(45),
    user_agent TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    expires_at TIMESTAMP WITH TIME ZONE
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    record_id INTEGER,
    operation VARCHAR(10),
    changed_by VARCHAR(255),
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
ALTER TABLE users ADD COLUMN temp_col_1 INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN temp_col_2 INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN temp_col_3 INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN temp_col_4 INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN temp_col_5 INTEGER DEFAULT 0;
ALTER TABLE users DROP COLUMN temp_col_1;
ALTER TABLE users DROP COLUMN temp_col_2;
ALTER TABLE users DROP COLUMN temp_col_3;
ALTER TABLE users DROP COLUMN temp_col_4;
ALTER TABLE users DROP COLUMN temp_col_5;
ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN created_by_user VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(255);
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN tags TEXT;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;
GRANT INSERT, UPDATE, DELETE ON users TO migration_app_user;
GRANT INSERT, UPDATE, DELETE ON profiles TO migration_app_user;
GRANT INSERT, UPDATE, DELETE ON projects TO migration_app_user;
GRANT INSERT, UPDATE, DELETE ON tasks TO migration_app_user;
GRANT INSERT, UPDATE, DELETE ON task_assignments TO migration_app_user;
GRANT INSERT, UPDATE, DELETE ON user_sessions TO migration_app_user;
GRANT INSERT, UPDATE, DELETE ON audit_logs TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;
INSERT INTO users (username, email) VALUES ('admin', 'admin@system.local');
INSERT INTO projects (owner_id, project_name) VALUES (1, 'Initial System Migration');
INSERT INTO tasks (project_id, title) VALUES (1, 'Setup Database Structure');
INSERT INTO profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Administrator');
INSERT INTO audit_logs (table_name, record_id, operation, changed_by, details) VALUES ('users', 1, 'INSERT', 'system', 'Created initial admin user');
INSERT INTO audit_logs (table_name, record_id, operation, changed_by, details) VALUES ('projects', 1, 'INSERT', 'system', 'Created migration project');
INSERT INTO audit_logs (table_name, record_id, operation, changed_by, details) VALUES ('tasks', 1, 'INSERT', 'system', 'Created migration task');
INSERT INTO audit_logs (table_name, record_id, operation, changed_by, details) VALUES ('profiles', 1, 'INSERT', 'system', 'Created admin profile');