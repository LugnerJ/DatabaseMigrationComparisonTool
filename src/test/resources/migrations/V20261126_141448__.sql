DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS configuration_settings;
DROP TABLE IF EXISTS workflow_states;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE TABLE users_metadata (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    profile_data VARCHAR(1000)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    created_by INTEGER REFERENCES users_metadata(id),
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_metadata(id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(500) NOT NULL,
    assigned_to INTEGER REFERENCES users_metadata(id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT
);

CREATE TABLE system_logs (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    severity_level VARCHAR(20),
    user_id INTEGER,
    ip_address VARCHAR(45)
);

CREATE TABLE audit_trails (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    record_id INTEGER,
    action_type VARCHAR(50),
    old_value TEXT,
    new_value TEXT,
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE configuration_settings (
    key VARCHAR(100) PRIMARY KEY,
    value VARCHAR(500),
    is_encrypted BOOLEAN DEFAULT FALSE,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE workflow_states (
    id SERIAL PRIMARY KEY,
    state_name VARCHAR(100),
    sequence_order INTEGER,
    requires_approval BOOLEAN DEFAULT FALSE,
    allow_revert BOOLEAN DEFAULT TRUE
);

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user;

INSERT INTO workflow_states (state_name, sequence_order, requires_approval) VALUES ('Draft', 1, FALSE);
INSERT INTO workflow_states (state_name, sequence_order, requires_approval) VALUES ('Review', 2, TRUE);
INSERT INTO workflow_states (state_name, sequence_order, requires_approval) VALUES ('Approved', 3, FALSE);
INSERT INTO workflow_states (state_name, sequence_order, requires_approval) VALUES ('Active', 4, FALSE);
INSERT INTO workflow_states (state_name, sequence_order, requires_approval) VALUES ('Closed', 5, FALSE);

INSERT INTO configuration_settings (key, value) VALUES ('app_version', '1.0.0');
INSERT INTO configuration_settings (key, value) VALUES ('max_users', '1000');
INSERT INTO configuration_settings (key, value) VALUES ('maintenance_mode', 'FALSE');

INSERT INTO users_metadata (username, email, profile_data) VALUES ('admin_user', 'admin@sys.com', 'System Administrator');
INSERT INTO users_metadata (username, email, profile_data) VALUES ('guest_user', 'guest@sys.com', 'Standard Access');

INSERT INTO projects (name, description, status, priority) VALUES ('Alpha Project', 'Initial development phase', 'Active', 1);
INSERT INTO projects (name, description, status, priority) VALUES ('Beta Project', 'Integration testing phase', 'Pending', 2);

INSERT INTO project_tasks (project_id, title, estimated_hours, notes) VALUES (1, 'Database Schema Setup', 10, 'Initial normalization complete');
INSERT INTO project_tasks (project_id, title, estimated_hours, notes) VALUES (1, 'Security Implementation', 20, 'SSL and Role configuration');
INSERT INTO project_tasks (project_id, title, estimated_hours, notes) VALUES (2, 'Unit Testing', 15, 'Using standard library');

INSERT INTO system_logs (event_type, severity_level) VALUES ('LOGIN', 'INFO');
INSERT INTO system_logs (event_type, severity_level) VALUES ('TABLE_CREATION', 'NOTICE');

INSERT INTO audit_trails (table_name, record_id, action_type) VALUES ('projects', 1, 'INSERT');
INSERT INTO audit_trails (table_name, record_id, action_type) VALUES ('projects', 2, 'INSERT');

ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE users_metadata ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE system_logs ADD COLUMN transaction_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN permission_level VARCHAR(20);
ALTER TABLE workflow_states ADD COLUMN description TEXT;
ALTER TABLE audit_trails ADD COLUMN actor_id INTEGER;
ALTER TABLE configuration_settings ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE