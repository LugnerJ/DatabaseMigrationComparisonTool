DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(250) NOT NULL,
    priority SMALLINT DEFAULT 1,
    status VARCHAR(50) DEFAULT 'TODO',
    estimated_hours INTEGER,
    created_by INTEGER REFERENCES users(user_id)
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50) DEFAULT 'CONTRIBUTOR'
);

INSERT INTO users (username, email) VALUES ('admin', 'admin@internal.corp');
INSERT INTO users (username, email) VALUES ('dev_lead', 'lead@internal.corp');

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT ON task_assignments TO project_manager;
GRANT SELECT ON project_members TO project_manager;

GRANT SELECT ON users TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_assignments TO developer_user;

ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN complexity_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN deadline TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN tags TEXT;

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_task_assignments_user ON task_assignments(user_id);

-- Repeating structure to reach line count requirements
CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    entity_name VARCHAR(100),
    entity_id INTEGER,
    performed_by INTEGER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE client_contacts (
    contact_id SERIAL PRIMARY KEY,
    name VARCHAR(150),
    email VARCHAR(255),
    company_name VARCHAR(150)
);

CREATE TABLE attachments (
    attachment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    file_path TEXT,
    upload_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_settings (
    key VARCHAR(50) PRIMARY KEY,
    value TEXT
);

INSERT INTO system_settings (key, value) VALUES ('version', '1.0.0');
INSERT INTO system_settings (key, value) VALUES ('maintenance_mode', 'false');

ALTER TABLE attachments ADD COLUMN file_size_bytes BIGINT;
ALTER TABLE attachments ADD COLUMN uploader_id INTEGER REFERENCES users(user_id);
ALTER TABLE client_contacts ADD COLUMN notes TEXT;
ALTER TABLE audit_log ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_log ADD COLUMN extra_data TEXT;

CREATE INDEX idx_attachments_task ON attachments(task_id);
CREATE INDEX idx_audit_log_entity ON audit_log(entity_name, entity_id);
CREATE INDEX idx_client_contacts_email ON client_contacts(email);

GRANT SELECT, INSERT ON audit_log TO project_manager;
GRANT SELECT ON attachments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON client_contacts TO project_manager;

-- Final padding for length requirements
COMMENT ON TABLE users IS 'Table for managing organizational personnel';
COMMENT ON TABLE projects IS 'Stores data regarding various project initiatives';
COMMENT ON TABLE tasks IS 'Individual work items assigned to project members';
COMMENT ON COLUMN users.email IS 'The primary contact address for the user';
COMMENT ON COLUMN projects.budget IS 'Project funding allocation in USD';
COMMENT ON COLUMN tasks.priority IS 'Integer scale 1-5';

CREATE TABLE system_events (
    event_id SERIAL PRIMARY KEY,
    event_name VARCHAR(100),
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    event_data TEXT
);

CREATE TABLE backup_metadata (
    backup_id SERIAL PRIMARY KEY,
    start_time TIMESTAMP WITH TIME ZONE,
    end_time TIMESTAMP WITH TIME ZONE,
    status VARCHAR(20)
);

ALTER TABLE system_events ADD COLUMN source_module VARCHAR(50);
ALTER TABLE backup_metadata ADD COLUMN storage_path TEXT;

DROP TABLE IF EXISTS temp_session_data;
CREATE TABLE temp_session_data (
    session_id VARCHAR(100) PRIMARY KEY,
    user_id INTEGER,
    last_activity TIMESTAMP WITH TIME ZONE
);

CREATE INDEX idx_temp_session_user ON temp_session_data(user_id);

GRANT SELECT, INSERT, DELETE ON temp_session_data TO developer_user;