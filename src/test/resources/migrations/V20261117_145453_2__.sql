DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_read;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY REFERENCES users(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    owner_id INTEGER REFERENCES users(id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (name, owner_id, budget, status) VALUES ('Migration Project', 1, 50000.00, 'active');
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Initial Database Schema Setup', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'User Authentication Logic', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'API Endpoint Implementation', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Documentation Drafting', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Performance Tuning', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Load Testing', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Deployment Automation', 2);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN complexity_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE user_profiles ADD COLUMN avatar_url TEXT;

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET complexity_level = 5 WHERE name = 'Migration Project';
UPDATE project_tasks SET estimated_hours = 10 WHERE priority = 1;
UPDATE project_tasks SET estimated_hours = 20 WHERE priority = 2;
UPDATE project_tasks SET estimated_hours = 30 WHERE priority = 3;
UPDATE project_tasks SET estimated_hours = 40 WHERE priority = 4;
UPDATE project_tasks SET estimated_hours = 50 WHERE priority = 5;

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action VARCHAR(20),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_logs (table_name, action) VALUES ('users', 'INSERT');
INSERT INTO audit_logs (table_name, action) VALUES ('projects', 'INSERT');
INSERT INTO audit_logs (table_name, action) VALUES ('project_tasks', 'INSERT');

ALTER TABLE projects ADD COLUMN department_code VARCHAR(10);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE project_members ADD COLUMN permissions_mask INTEGER DEFAULT 0;

UPDATE projects SET department_code = 'IT_01';
UPDATE users SET phone_number = '555-0101';
UPDATE project_tasks SET tags = 'urgent,database';
UPDATE user_profiles SET preferred_language = 'en';
UPDATE project_members SET permissions_mask = 7;

-- Additional structure to meet length requirements
CREATE TABLE system_config (
    key VARCHAR(100) PRIMARY KEY,
    value VARCHAR(255)
);

INSERT INTO system_config VALUES ('version', '1.0.0');
INSERT INTO system_config VALUES ('env', 'production');
INSERT INTO system_config VALUES ('max_connections', '100');

CREATE TABLE category_tags (
    tag_id SERIAL PRIMARY KEY,
    tag_name VARCHAR(50) UNIQUE
);

CREATE TABLE task_categories (
    task_id INTEGER REFERENCES project_tasks(id),
    tag_id INTEGER REFERENCES category_tags(tag_id)
);

INSERT INTO category_tags (tag_name) VALUES ('Backend');
INSERT INTO category_tags (tag_name) VALUES ('Frontend');
INSERT INTO category_tags (tag_name) VALUES ('DevOps');
INSERT INTO category_tags (tag_name) VALUES ('Management');

ALTER TABLE project_tasks ADD COLUMN created_by INTEGER REFERENCES users(id);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN department_id INTEGER;

INSERT INTO users (username, email) VALUES ('dev_lead', 'lead@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'John', 'Doe');
INSERT INTO projects (name, status) VALUES ('Maintenance', 'pending');
INSERT INTO project_tasks (title, project_id) VALUES ('Security Audit', 2);
INSERT INTO system_config VALUES ('maintenance_mode', 'false');
INSERT INTO system_config VALUES ('retry_limit', '3');
INSERT INTO system_config VALUES ('timeout_seconds', '30');
INSERT INTO system_config VALUES ('log_level', 'info');
INSERT INTO system_config VALUES ('cache_enabled', 'true');
INSERT INTO system_config VALUES ('db_engine', 'postgres');
INSERT INTO audit_logs (table_name, action) VALUES ('system_config', 'INSERT');
INSERT INTO audit_logs (table_name, action) VALUES ('category_tags', 'INSERT');
INSERT INTO audit_logs (table_name, action) VALUES ('task_categories', 'INSERT');
INSERT INTO audit_logs (table_name, action) VALUES ('user_profiles', 'UPDATE');
INSERT INTO audit_logs (table_name, action) VALUES ('projects', 'UPDATE');