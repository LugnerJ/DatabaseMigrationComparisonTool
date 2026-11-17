DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS read_only_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    profile_data VARCHAR(1000)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_description TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    milestone_name VARCHAR(255),
    tags VARCHAR(500)
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(50);
ALTER TABLE users ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN backup_email VARCHAR(255);
ALTER TABLE users ADD COLUMN internal_code VARCHAR(100);

ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN tracking_code VARCHAR(100);

ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;

INSERT INTO users (username, email, profile_data) VALUES ('admin', 'admin@sys.local', 'System Administrator');
INSERT INTO projects (title, description, budget) VALUES ('Migration Project', 'Database setup task', 50000.00);

CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_status ON project_tasks(status);
CREATE INDEX idx_membership_project ON project_members(project_id);

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    record_id INTEGER,
    performed_by VARCHAR(255),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE audit_log ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_log ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_log ADD COLUMN old_value VARCHAR(1000);
ALTER TABLE audit_log ADD COLUMN new_value VARCHAR(1000);
ALTER TABLE audit_log ADD COLUMN success_status BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_audit_table ON audit_log(table_name);
CREATE INDEX idx_audit_time ON audit_log(performed_at);

GRANT SELECT ON TABLE audit_log TO read_only_user;

ALTER TABLE users ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN is_archived SET DEFAULT FALSE;
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE project_tasks ALTER COLUMN is_flagged SET DEFAULT FALSE;
ALTER TABLE users ALTER COLUMN notification_enabled SET DEFAULT TRUE;

COMMENT ON TABLE users IS 'User authentication and profile storage';
COMMENT ON TABLE projects IS 'Project management definitions';
COMMENT ON TABLE project_tasks IS 'Individual tasks per project';
COMMENT ON TABLE audit_log IS 'System wide audit tracking';

ALTER TABLE users ADD COLUMN user_bio TEXT;
ALTER TABLE users ADD COLUMN user_location VARCHAR(200);
ALTER TABLE users ADD COLUMN user_website VARCHAR(255);
ALTER TABLE users ADD COLUMN user_timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN user_language VARCHAR(10);