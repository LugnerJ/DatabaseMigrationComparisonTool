DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS session_tokens;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    rank_level INTEGER DEFAULT 1,
    hire_date DATE,
    metadata_data VARCHAR(1000),
    is_verified BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description VARCHAR(2000),
    manager_id INTEGER REFERENCES users_profiles(id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_user_id INTEGER REFERENCES users_profiles(id),
    task_name VARCHAR(500) NOT NULL,
    priority INTEGER DEFAULT 0,
    deadline TIMESTAMP WITH TIME ZONE,
    progress_percentage INTEGER DEFAULT 0
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    user_id INTEGER REFERENCES users_profiles(id),
    content VARCHAR(4000),
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_profiles(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(100),
    performed_by VARCHAR(100),
    affected_table VARCHAR(100),
    record_id INTEGER,
    details VARCHAR(2000),
    recorded_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE session_tokens (
    token_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users_profiles(id),
    session_key VARCHAR(512) UNIQUE,
    expires_at TIMESTAMP WITH TIME ZONE,
    ip_address VARCHAR(45)
);

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Research', 'RND');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Legal', 'LEG');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');
INSERT INTO departments (name, code) VALUES ('Support', 'SUP');
INSERT INTO departments (name, code) VALUES ('Product', 'PRD');

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user;

ALTER TABLE projects ADD COLUMN version_code INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_note VARCHAR(1000);
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;

ALTER TABLE users_profiles ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_profiles ADD COLUMN preferences_json VARCHAR(2000);
ALTER TABLE users_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN security_question VARCHAR(500);

ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN trace_info VARCHAR(2000);
ALTER TABLE audit_logs ADD COLUMN client_platform VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN user_agent VARCHAR(500);

ALTER TABLE session_tokens ADD COLUMN device_name VARCHAR(255);
ALTER TABLE session_tokens ADD COLUMN location_region VARCHAR(255);
ALTER TABLE session_tokens ADD COLUMN auth_method VARCHAR(50);
ALTER TABLE session_tokens ADD COLUMN is_persistent BOOLEAN DEFAULT FALSE;
ALTER TABLE session_tokens ADD COLUMN revoke_reason VARCHAR(500);

ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(1000);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;

ALTER TABLE project_tasks ADD COLUMN estimated_hours DECIMAL(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours DECIMAL(10, 2);
ALTER TABLE project_tasks ADD COLUMN dependencies_list VARCHAR(1000);
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);

INSERT INTO audit_logs (action_type, performed_by, affected_table, details) VALUES ('INIT', 'SYSTEM', 'DATABASE', 'Initialization migration sequence complete');
INSERT INTO audit_logs (action_type, performed_by, affected_table, details) VALUES ('ROLE_CREATE', 'SYSTEM', 'AUTH', 'Roles app_admin and app_user established');
INSERT INTO audit_logs (action_type, performed_by, affected_table, details) VALUES ('TABLE_CREATE', 'SYSTEM', 'PROJECTS', 'Tables initialized');
INSERT INTO audit_logs (action_type, performed_by, affected_table, details) VALUES ('GRANT', 'SYSTEM', 'PRIVILEGES', 'Granted permissions to roles');
INSERT INTO audit_logs (action_type, performed_by, affected_table, details) VALUES ('CONFIG', 'SYSTEM', 'EXTENSIONS', 'Completed full data migration structure');