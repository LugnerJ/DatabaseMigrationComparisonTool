DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS logs;
DROP TABLE IF EXISTS audit_trail;
DROP TABLE IF EXISTS configuration;
DROP TABLE IF EXISTS settings;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS analyst_role;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'draft'
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    task_name VARCHAR(500) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP
);

CREATE TABLE logs (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    event_message TEXT,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_trail (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(50),
    performed_by VARCHAR(100),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE configuration (
    id SERIAL PRIMARY KEY,
    key_name VARCHAR(255) NOT NULL,
    key_value TEXT,
    is_encrypted BOOLEAN DEFAULT FALSE
);

CREATE TABLE settings (
    id SERIAL PRIMARY KEY,
    setting_group VARCHAR(100),
    setting_key VARCHAR(100),
    setting_value TEXT
);

CREATE ROLE developer_role;
CREATE ROLE analyst_role;

CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO developer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO developer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO developer_role;
GRANT SELECT ON TABLE departments TO developer_role;
GRANT SELECT ON TABLE users TO developer_role;

GRANT SELECT ON TABLE projects TO analyst_role;
GRANT SELECT ON TABLE project_tasks TO analyst_role;
GRANT SELECT ON TABLE logs TO analyst_role;
GRANT SELECT ON TABLE audit_trail TO analyst_role;
GRANT SELECT ON TABLE departments TO analyst_role;

GRANT developer_role TO dev_user;
GRANT analyst_role TO analyst_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Data Science', 'DS');

INSERT INTO users (username, email, department_id) VALUES ('alice_dev', 'alice@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob_data', 'bob@company.com', 2);

INSERT INTO projects (title, description, owner_id, budget, status) VALUES ('Migration Project', 'Database overhaul', 1, 50000.00, 'active');

INSERT INTO configuration (key_name, key_value, is_encrypted) VALUES ('DB_TIMEOUT', '30000', FALSE);
INSERT INTO configuration (key_name, key_value, is_encrypted) VALUES ('SECRET_TOKEN', 'xyz123', TRUE);

INSERT INTO settings (setting_group, setting_key, setting_value) VALUES ('UI', 'theme', 'dark');
INSERT INTO settings (setting_group, setting_key, setting_value) VALUES ('UI', 'language', 'en');

INSERT INTO logs (event_type, event_message) VALUES ('INIT', 'System initialized');

INSERT INTO audit_trail (table_name, operation_type, performed_by) VALUES ('projects', 'INSERT', 'system');

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE settings ADD COLUMN is_readonly BOOLEAN DEFAULT FALSE;
ALTER TABLE logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE audit_trail ADD COLUMN metadata_info TEXT;
ALTER TABLE configuration ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);