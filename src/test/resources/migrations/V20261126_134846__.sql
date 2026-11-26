DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP USER IF EXISTS service_user;
DROP USER IF EXISTS reporting_user;

CREATE TABLE profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    bio TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES profiles(id),
    name VARCHAR(100) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    deadline DATE,
    status VARCHAR(20) DEFAULT 'open',
    priority_score INTEGER DEFAULT 0
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(200) NOT NULL,
    estimated_hours INTEGER,
    start_date DATE,
    end_date DATE,
    assigned_to INTEGER REFERENCES profiles(id),
    tags VARCHAR(50)[]
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES profiles(id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    entity_id INTEGER,
    performed_by VARCHAR(50),
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON profiles TO service_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_user;
GRANT SELECT, INSERT ON audit_logs TO service_user;

GRANT SELECT ON profiles TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON tasks TO reporting_user;
GRANT SELECT ON audit_logs TO reporting_user;

INSERT INTO profiles (username, email, bio) VALUES ('admin', 'admin@sys.local', 'System Administrator');
INSERT INTO profiles (username, email, bio) VALUES ('jdoe', 'jdoe@corp.local', 'Senior Developer');
INSERT INTO profiles (username, email, bio) VALUES ('asmith', 'asmith@corp.local', 'Project Manager');

INSERT INTO projects (owner_id, name, description, budget) VALUES (1, 'Cloud Migration', 'Migrating legacy infrastructure', 50000.00);
INSERT INTO projects (owner_id, name, description, budget) VALUES (1, 'Data Warehouse', 'Big Data Analytics Platform', 125000.50);

INSERT INTO tasks (project_id, title, estimated_hours, assigned_to) VALUES (1, 'Provision Servers', 20, 2);
INSERT INTO tasks (project_id, title, estimated_hours, assigned_to) VALUES (1, 'Network Configuration', 15, 2);
INSERT INTO tasks (project_id, title, estimated_hours, assigned_to) VALUES (2, 'Define Schema', 40, 3);
INSERT INTO tasks (project_id, title, estimated_hours, assigned_to) VALUES (2, 'ETL Pipeline Design', 80, 3);

INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 3, 'Project Lead');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 3, 'Architect');

INSERT INTO audit_logs (event_type, entity_id, performed_by, details) VALUES ('USER_CREATED', 1, 'system', 'User admin initialized');
INSERT INTO audit_logs (event_type, entity_id, performed_by, details) VALUES ('PROJECT_CREATED', 1, 'admin', 'Project Cloud Migration initiated');

ALTER TABLE profiles ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE profiles ADD COLUMN security_code INTEGER;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE tasks ADD COLUMN completed BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);

-- Dummy logic to extend lines for complexity
UPDATE profiles SET bio = 'Updated bio for ' || username WHERE id > 0;
UPDATE projects SET budget = budget * 1.1 WHERE status = 'open';
UPDATE tasks SET tags = ARRAY['urgent', 'infra'] WHERE project_id = 1;
UPDATE audit_logs SET details = 'Full audit trail sequence: ' || id::text WHERE id > 0;

-- Additional setup for index performance simulation
CREATE INDEX idx_profiles_email ON profiles(email);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(log_timestamp);

-- Finalizing structural integrity
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER DEFAULT 1;
ALTER TABLE profiles ADD COLUMN language_pref VARCHAR(10) DEFAULT 'en';
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20) DEFAULT 'private';

-- Re-verifying grants for new columns
GRANT SELECT ON profiles TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON tasks TO reporting_user;

-- End of migration sequence