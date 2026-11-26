DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    account_status VARCHAR(50) DEFAULT 'active',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_login_attempts INT DEFAULT 0,
    is_admin BOOLEAN DEFAULT FALSE,
    preferences_theme VARCHAR(20) DEFAULT 'light',
    profile_bio TEXT,
    phone_number VARCHAR(20),
    is_verified BOOLEAN DEFAULT FALSE,
    date_of_birth DATE,
    timezone VARCHAR(100) DEFAULT 'UTC'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INT REFERENCES users_profiles(user_id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_public BOOLEAN DEFAULT TRUE,
    priority INT DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned',
    tags TEXT[],
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    version_number INT DEFAULT 1,
    client_name VARCHAR(255)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_profiles(user_id),
    role VARCHAR(50) DEFAULT 'contributor',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    permissions_level INT DEFAULT 1,
    notes TEXT,
    department VARCHAR(100),
    reports_to_user_id INT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users_profiles(user_id),
    title VARCHAR(500) NOT NULL,
    body TEXT,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    due_date TIMESTAMP WITH TIME ZONE,
    completion_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'todo',
    priority VARCHAR(20) DEFAULT 'medium',
    dependency_task_id INT,
    is_blocked BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    event_message TEXT,
    user_id INT,
    ip_address VARCHAR(45),
    severity_level INT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    affected_table VARCHAR(100),
    affected_row_id INT,
    is_resolved BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;

INSERT INTO users_profiles (username, email, is_admin) VALUES ('admin_user', 'admin@company.com', TRUE);
INSERT INTO projects (name, owner_id, budget) VALUES ('Main Project', 1, 10000.00);
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Initialize Database Schema', 'completed');
INSERT INTO system_logs (event_type, event_message, severity_level) VALUES ('INFO', 'Initial system migration executed', 1);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Owner');
INSERT INTO users_profiles (username, email) VALUES ('dev_user', 'dev@company.com');
INSERT INTO projects (name, owner_id, budget) VALUES ('Secondary Project', 2, 500.50);
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Setup Frontend', 'in-progress');
INSERT INTO system_logs (event_type, event_message, severity_level) VALUES ('WARN', 'User registration pending verification', 2);
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Lead');
INSERT INTO users_profiles (username, email) VALUES ('guest_user', 'guest@example.com');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Bug Fix 001', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Style Updates', 'todo');
INSERT INTO system_logs (event_type, event_message, severity_level) VALUES ('ERROR', 'Database connection latency detected', 3);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Contributor');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Code Review', 'todo');
INSERT INTO system_logs (event_type, event_message, severity_level) VALUES ('INFO', 'User guest_user added to system', 1);
INSERT INTO projects (name, owner_id, budget) VALUES ('Legacy Migration', 1, 0.00);
INSERT INTO project_tasks (project_id, title, status) VALUES (3, 'Data Extraction', 'todo');
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 1, 'Architect');
INSERT INTO system_logs (event_type, event_message, severity_level) VALUES ('INFO', 'Migration sequence finalized', 1)