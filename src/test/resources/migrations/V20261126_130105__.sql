DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    phone_number VARCHAR(50),
    department_code VARCHAR(10),
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    is_archived BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(20) UNIQUE,
    manager_name VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    work_percentage INTEGER DEFAULT 100,
    notification_enabled BOOLEAN DEFAULT TRUE,
    access_level VARCHAR(20) DEFAULT 'read'
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(500) NOT NULL,
    details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER DEFAULT 1,
    tags TEXT[],
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_comment_id INTEGER
);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE users ADD COLUMN notification_frequency VARCHAR(20);
ALTER TABLE users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN locked_until TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(1000);
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20) DEFAULT 'private';
ALTER TABLE projects ADD COLUMN repository_link VARCHAR(1000);
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
INSERT INTO users (username, email, bio) VALUES ('admin_user', 'admin@internal.corp', 'Primary system administrator');
INSERT INTO projects (project_name, project_code, status) VALUES ('Initial Migration Project', 'IMP-001', 'active');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Setup Database Structure', 'Execute initial DDL statements');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Secure Application Access', 'Assign roles and permissions');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Verify User Integrity', 'Check user constraints and data');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Optimize Indices', 'Run index optimization tasks');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Load Initial Data', 'Insert baseline project data');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Backup Strategy', 'Configure routine backup snapshots');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Logging Configuration', 'Enable application activity logging');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Performance Monitoring', 'Setup query performance metrics');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Environment Sync', 'Align dev and prod configs');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Clean Up', 'Remove temp objects');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Final Validation', 'Perform end to end testing');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Release Prep', 'Update version numbers');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Documentation Review', 'Check project docs');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Security Audit', 'Review table permissions');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'UAT Deployment', 'Push to UAT environment');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Code Review', 'Sign off by tech lead');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Compliance Check', 'Validate data privacy');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Network Isolation', 'Verify firewall settings');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Health Checks', 'Setup heartbeat monitor');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Migration Completion', 'Mark project status as closed');