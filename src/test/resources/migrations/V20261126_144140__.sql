DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS configurations;
DROP TABLE IF EXISTS metadata_store;
DROP TABLE IF EXISTS category_tags;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    manager_id INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    last_login TIMESTAMP WITH TIME ZONE,
    status VARCHAR(20) DEFAULT 'active',
    bio TEXT,
    profile_data VARCHAR(1000)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned',
    created_by INTEGER REFERENCES users_profiles(id)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_profiles(id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users_profiles(id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_level INTEGER DEFAULT 1,
    notes TEXT
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    event_type VARCHAR(100),
    actor_id INTEGER,
    details VARCHAR(2000)
);

CREATE TABLE audit_trails (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(20),
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    record_id INTEGER
);

CREATE TABLE configurations (
    key VARCHAR(255) PRIMARY KEY,
    value VARCHAR(255),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE metadata_store (
    id SERIAL PRIMARY KEY,
    target_table VARCHAR(100),
    meta_key VARCHAR(100),
    meta_value VARCHAR(500)
);

CREATE TABLE category_tags (
    id SERIAL PRIMARY KEY,
    tag_name VARCHAR(100) UNIQUE NOT NULL,
    description VARCHAR(500)
);

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('HR', 'HRM');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO departments (name, code) VALUES ('Product', 'PRD');
INSERT INTO departments (name, code) VALUES ('Support', 'SUP');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');
INSERT INTO departments (name, code) VALUES ('Legal', 'LGL');
INSERT INTO departments (name, code) VALUES ('Research', 'RSH');

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON users_profiles TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON system_logs TO data_analyst;

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE users_profiles ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE system_logs ADD COLUMN severity_level INTEGER DEFAULT 1;
ALTER TABLE configurations ADD COLUMN category VARCHAR(50) DEFAULT 'general';
ALTER TABLE category_tags ADD COLUMN created_by_user VARCHAR(100);

INSERT INTO users_profiles (username, email, password_hash) VALUES ('admin', 'admin@sys.com', 'hashed_val_1');
INSERT INTO users_profiles (username, email, password_hash) VALUES ('jdoe', 'jdoe@sys.com', 'hashed_val_2');
INSERT INTO users_profiles (username, email, password_hash) VALUES ('asmith', 'asmith@sys.com', 'hashed_val_3');
INSERT INTO users_profiles (username, email, password_hash) VALUES ('bwayne', 'bwayne@sys.com', 'hashed_val_4');
INSERT INTO users_profiles (username, email, password_hash) VALUES ('ckent', 'ckent@sys.com', 'hashed_val_5');
INSERT INTO users_profiles (username, email, password_hash) VALUES ('dprince', 'dprince@sys.com', 'hashed_val_6');
INSERT INTO users_profiles (username, email, password_hash) VALUES ('fcastle', 'fcastle@sys.com', 'hashed_val_7');
INSERT INTO users_profiles (username, email, password_hash) VALUES ('glogan', 'glogan@sys.com', 'hashed_val_8');
INSERT INTO users_profiles (username, email, password_hash) VALUES ('hquinn', 'hquinn@sys.com', 'hashed_val_9');
INSERT INTO users_profiles (username, email, password_hash) VALUES ('imurdock', 'imurdock@sys.com', 'hashed_val_10');

INSERT INTO category_tags (tag_name, description) VALUES ('urgent', 'Requires immediate attention');
INSERT INTO category_tags (tag_name, description) VALUES ('internal', 'Internal only project');
INSERT INTO category_tags (tag_name, description) VALUES ('client', 'External client facing');
INSERT INTO category_tags (tag_name, description) VALUES ('blocked', 'Work is currently blocked');
INSERT INTO category_tags (tag_name, description) VALUES ('new', 'Newly created item');
INSERT INTO category_tags (tag_name, description) VALUES ('deprecated', 'No longer supported');
INSERT INTO category_tags (tag_name, description) VALUES ('stable', 'Production ready');
INSERT INTO category_tags (tag_name, description) VALUES ('alpha', 'Testing phase');
INSERT INTO category_tags (tag_name, description) VALUES ('beta', 'Preview phase');
INSERT INTO category_tags (tag_name, description) VALUES ('archived', 'Completed and hidden');

INSERT INTO configurations (key, value, category) VALUES ('app_name', 'EnterpriseCore', 'system');
INSERT INTO configurations (key, value, category) VALUES ('max_users', '500', 'limits');
INSERT INTO configurations (key, value, category) VALUES ('timeout', '300', 'network');
INSERT INTO configurations (key, value, category) VALUES ('debug_mode', 'false', 'debug');
INSERT INTO configurations (key, value, category) VALUES ('log_level', 'info', 'debug');
INSERT INTO configurations (key, value, category) VALUES ('theme', 'dark', 'ui');
INSERT INTO configurations (key, value, category) VALUES ('timezone', 'UTC', 'regional');
INSERT INTO configurations (key, value, category) VALUES ('api_key', 'xyz123', 'security');
INSERT INTO configurations (key, value, category) VALUES ('db_version', '1.0.0', 'version');
INSERT INTO configurations (key, value, category) VALUES ('site_url', 'http://localhost', 'network');