DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS security_audit_trails;

CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_login_attempts INTEGER DEFAULT 0,
    password_hash VARCHAR(512) NOT NULL
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES application_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    phone_number VARCHAR(20),
    bio TEXT,
    date_of_birth DATE,
    department VARCHAR(100),
    office_location VARCHAR(100),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    priority_level INTEGER DEFAULT 0
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    category_id INTEGER REFERENCES project_categories(category_id),
    owner_id INTEGER REFERENCES application_users(user_id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    is_confidential BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES application_users(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES application_users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'pending',
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES application_users(user_id),
    comment_body TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES application_users(user_id),
    assignment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_level VARCHAR(20),
    log_message TEXT,
    log_source VARCHAR(100),
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE security_audit_trails (
    audit_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES application_users(user_id),
    action_performed VARCHAR(255),
    affected_table VARCHAR(100),
    ip_address VARCHAR(45),
    event_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP USER IF EXISTS report_generator;
CREATE USER report_generator WITH PASSWORD 'iAmAHighlySecure!Password!1';
DROP USER IF EXISTS data_analyst;
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON application_users TO report_generator;
GRANT SELECT ON projects TO report_generator;
GRANT SELECT ON project_tasks TO report_generator;
GRANT SELECT ON system_logs TO data_analyst;
GRANT SELECT ON security_audit_trails TO data_analyst;

ALTER TABLE application_users ADD COLUMN IF NOT EXISTS external_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS severity_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_code VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS middle_name VARCHAR(100);
ALTER TABLE project_categories ADD COLUMN IF NOT EXISTS slug VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS hours_allocated NUMERIC(10, 2) DEFAULT 0;
ALTER TABLE security_audit_trails ADD COLUMN IF NOT EXISTS session_id VARCHAR(255);
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS component_name VARCHAR(100);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS is_lead BOOLEAN DEFAULT FALSE;

INSERT INTO project_categories (category_name, description, priority_level) VALUES ('Development', 'Software engineering tasks', 1);
INSERT INTO project_categories (category_name, description, priority_level) VALUES ('Marketing', 'Promotion and outreach', 2);
INSERT INTO project_categories (category_name, description, priority_level) VALUES ('HR', 'Human resources and hiring', 3);
INSERT INTO application_users (username, email, password_hash) VALUES ('admin', 'admin@internal.local', 'dummy_hash_01');
INSERT INTO application_users (username, email, password_hash) VALUES ('jdoe', 'jdoe@internal.local', 'dummy_hash_02');
INSERT INTO projects (project_name, status) VALUES ('Migration Project', 'Active');
INSERT INTO system_logs (log_level, log_message) VALUES ('INFO', 'System initialization started');
INSERT INTO security_audit_trails (action_performed, affected_table) VALUES ('LOGIN_ATTEMPT', 'application_users');
INSERT INTO user_profiles (first_name, last_name) VALUES ('John', 'Doe');
INSERT INTO project_tasks (title, status) VALUES ('Initial cleanup', 'completed');