DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'viewer',
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    created_by INTEGER REFERENCES users(user_id),
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    member_role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    completed_percentage INTEGER DEFAULT 0,
    task_type VARCHAR(50),
    is_critical BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    notes TEXT
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    user_id INTEGER,
    affected_row_id INTEGER,
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT,
    ip_address VARCHAR(45)
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;

INSERT INTO users (username, email, role) VALUES ('admin_root', 'admin@corp.com', 'admin');
INSERT INTO projects (name, description, budget) VALUES ('Migration Project', 'Data restructuring', 50000.00);
INSERT INTO projects (name, description, budget) VALUES ('Beta Phase', 'Testing integration', 12000.00);
INSERT INTO projects (name, description, budget) VALUES ('Legacy Cleanup', 'Deprecating old tables', 5000.00);
INSERT INTO projects (name, description, budget) VALUES ('Security Audit', 'Reviewing access controls', 8000.00);
INSERT INTO projects (name, description, budget) VALUES ('UI Refresh', 'Updating dashboards', 25000.00);

ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN subscription_type VARCHAR(50);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN complexity_level INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN version_number VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN request_id UUID;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN client_browser VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN operation_context TEXT;

INSERT INTO audit_logs (table_name, action_type, severity_level) VALUES ('projects', 'CREATE', 'INFO');
INSERT INTO audit_logs (table_name, action_type, severity_level) VALUES ('users', 'UPDATE', 'MEDIUM');
INSERT INTO audit_logs (table_name, action_type, severity_level) VALUES ('project_tasks', 'DELETE', 'HIGH');
INSERT INTO audit_logs (table_name, action_type, severity_level) VALUES ('task_assignments', 'INSERT', 'LOW');
INSERT INTO audit_logs (table_name, action_type, severity_level) VALUES ('project_members', 'UPDATE', 'INFO');

ALTER TABLE projects RENAME COLUMN description TO overview;
ALTER TABLE users RENAME COLUMN bio TO profile_summary;
ALTER TABLE project_tasks RENAME COLUMN title TO task_name;
ALTER TABLE task_assignments RENAME COLUMN notes TO remarks;
ALTER TABLE audit_logs RENAME COLUMN changed_at TO event_timestamp;