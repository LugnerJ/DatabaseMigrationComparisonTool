DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_settings;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    location_office VARCHAR(100),
    department_head_email VARCHAR(255),
    metadata_info TEXT
);
CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(512) NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    is_verified BOOLEAN DEFAULT FALSE,
    failed_login_attempts INTEGER DEFAULT 0,
    preferred_language VARCHAR(10),
    timezone VARCHAR(50),
    is_admin BOOLEAN DEFAULT FALSE,
    employee_id VARCHAR(50)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users_profiles(id),
    status VARCHAR(50) DEFAULT 'draft',
    priority INTEGER DEFAULT 1,
    budget_allocated NUMERIC(15, 2),
    is_public BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(20) UNIQUE,
    category VARCHAR(100),
    version_number INTEGER DEFAULT 1,
    tags TEXT[]
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users_profiles(id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    complexity_score INTEGER,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    notes TEXT,
    is_urgent BOOLEAN DEFAULT FALSE,
    task_type VARCHAR(50),
    sequence_order INTEGER
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_profiles(id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    permissions_level VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    actor_id INTEGER,
    action_type VARCHAR(100),
    table_name VARCHAR(100),
    record_id INTEGER,
    change_summary TEXT,
    client_ip VARCHAR(45),
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    severity_level VARCHAR(20),
    request_id VARCHAR(100)
);
CREATE TABLE system_settings (
    id SERIAL PRIMARY KEY,
    key_name VARCHAR(255) UNIQUE NOT NULL,
    value_string TEXT,
    value_number NUMERIC(18, 4),
    last_modified_by INTEGER,
    description TEXT,
    env_group VARCHAR(50)
);
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archival_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS phone_number VARCHAR(30);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
INSERT INTO departments (name, code, manager_name) VALUES ('Engineering', 'ENG01', 'Alice Manager');
INSERT INTO system_settings (key_name, value_string) VALUES ('app.name', 'GlobalTaskSystem');
INSERT INTO system_settings (key_name, value_number) VALUES ('app.version', 1.0);
INSERT INTO users_profiles (username, email, password_hash) VALUES ('admin_user', 'admin@example.com', 'hashed_pass_123');
INSERT INTO projects (title, status, project_code) VALUES ('Initial Platform Setup', 'active', 'SYS001');
INSERT INTO project_tasks (title, status, complexity_score) VALUES ('Database Migration', 'pending', 5);
INSERT INTO audit_logs (action_type, severity_level) VALUES ('SYSTEM_INIT', 'INFO');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Owner');
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_user_email ON users_profiles(email);
CREATE INDEX idx_audit_log_time ON audit_logs(performed_at);
CREATE INDEX idx_dept_code ON departments(code)