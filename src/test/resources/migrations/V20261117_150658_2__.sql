DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS preferences;
DROP TABLE IF EXISTS system_status;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority INTEGER DEFAULT 1,
    category_id INTEGER REFERENCES categories(category_id),
    status VARCHAR(50) DEFAULT 'draft',
    internal_code UUID DEFAULT gen_random_uuid()
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(255),
    is_verified BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    location VARCHAR(200)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role VARCHAR(50) NOT NULL,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES user_profiles(user_id),
    task_name VARCHAR(500) NOT NULL,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_level INTEGER DEFAULT 1,
    notes TEXT
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_level VARCHAR(20),
    message TEXT,
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    source_component VARCHAR(100)
);

CREATE TABLE audit_trails (
    audit_id SERIAL PRIMARY KEY,
    entity_name VARCHAR(100),
    entity_id INTEGER,
    action_type VARCHAR(50),
    changed_by VARCHAR(100),
    change_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE preferences (
    pref_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES user_profiles(user_id),
    theme VARCHAR(50) DEFAULT 'light',
    notifications_enabled BOOLEAN DEFAULT TRUE,
    language_code VARCHAR(10) DEFAULT 'en'
);

CREATE TABLE system_status (
    status_id SERIAL PRIMARY KEY,
    is_maintenance_mode BOOLEAN DEFAULT FALSE,
    last_heartbeat TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    active_connections INTEGER DEFAULT 0
);

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user;

INSERT INTO categories (name, description) VALUES ('Development', 'Software engineering tasks');
INSERT INTO categories (name, description) VALUES ('Design', 'UI/UX related tasks');
INSERT INTO categories (name, description) VALUES ('Marketing', 'Promotion and growth');
INSERT INTO categories (name, description) VALUES ('Support', 'Customer service issues');
INSERT INTO categories (name, description) VALUES ('Infrastructure', 'System maintenance');
INSERT INTO categories (name, description) VALUES ('Sales', 'Business development');
INSERT INTO categories (name, description) VALUES ('Research', 'Exploratory projects');
INSERT INTO categories (name, description) VALUES ('Finance', 'Budgeting and accounting');
INSERT INTO categories (name, description) VALUES ('Legal', 'Compliance and contracts');
INSERT INTO categories (name, description) VALUES ('HR', 'Human resources');

INSERT INTO system_status (is_maintenance_mode, active_connections) VALUES (FALSE, 5);

INSERT INTO system_logs (log_level, message, source_component) VALUES ('INFO', 'Initial database schema deployed', 'MigrationScript');

ALTER TABLE projects ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN modified_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN account_status VARCHAR(20) DEFAULT 'active';
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER DEFAULT 0;
ALTER TABLE audit_trails ADD COLUMN transaction_id BIGINT;
ALTER TABLE preferences ADD COLUMN custom_settings TEXT;
ALTER TABLE categories ADD COLUMN color_code VARCHAR(7);
ALTER TABLE system_logs ADD COLUMN request_id UUID;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN password_hash VARCHAR(255);