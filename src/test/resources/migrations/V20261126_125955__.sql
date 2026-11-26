DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE organizations (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    hq_address TEXT,
    tax_id VARCHAR(50),
    contact_email VARCHAR(255),
    website_url VARCHAR(255),
    internal_code VARCHAR(20) UNIQUE
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    bio TEXT,
    date_of_birth DATE,
    last_login TIMESTAMP WITH TIME ZONE,
    is_admin BOOLEAN DEFAULT FALSE,
    avatar_url VARCHAR(512),
    preferences TEXT,
    account_status VARCHAR(50) DEFAULT 'active'
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER DEFAULT 1,
    project_lead_id INTEGER REFERENCES user_profiles(id),
    metadata_info TEXT
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER,
    access_level VARCHAR(20)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_user_id INTEGER REFERENCES user_profiles(id),
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    notes TEXT,
    dependency_task_id INTEGER
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    log_level VARCHAR(20),
    message TEXT,
    source_component VARCHAR(100),
    user_context VARCHAR(100),
    ip_address VARCHAR(45)
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_write;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_write;

ALTER TABLE organizations ADD COLUMN IF NOT EXISTS sector VARCHAR(100);
ALTER TABLE organizations ADD COLUMN IF NOT EXISTS revenue_tier VARCHAR(20);
ALTER TABLE organizations ADD COLUMN IF NOT EXISTS region VARCHAR(50);
ALTER TABLE organizations ADD COLUMN IF NOT EXISTS parent_org_id INTEGER;
ALTER TABLE organizations ADD COLUMN IF NOT EXISTS notes TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS phone_number VARCHAR(30);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS department VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS office_location VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS security_level INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS category VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS contract_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS quality_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS severity VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS review_status VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS request_id UUID;
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS session_id VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS affected_table VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS execution_time_ms INTEGER;
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS is_error BOOLEAN DEFAULT FALSE;

CREATE INDEX idx_org_name ON organizations(name);
CREATE INDEX idx_user_email ON user_profiles(email);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_due_date ON project_tasks(due_date);
CREATE INDEX idx_logs_event_time ON system_logs(event_time);

INSERT INTO organizations (name, internal_code) VALUES ('Global Tech', 'GLBTCH01');
INSERT INTO user_profiles (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (title, status) VALUES ('Initial Setup', 'planned');