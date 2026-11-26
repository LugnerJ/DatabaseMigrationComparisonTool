DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_auth;
DROP ROLE IF EXISTS app_user;

CREATE TABLE users_auth (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users_auth(id),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'draft',
    priority INTEGER DEFAULT 1,
    is_template BOOLEAN DEFAULT FALSE,
    tags TEXT[],
    meta_data TEXT
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_auth(id),
    role VARCHAR(50) NOT NULL,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    permissions_level INTEGER DEFAULT 1
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES users_auth(id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    complexity_score INTEGER,
    category VARCHAR(100),
    dependency_task_id INTEGER REFERENCES project_tasks(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users_auth TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user;

INSERT INTO users_auth (username, password_hash, email) VALUES ('admin_user', 'hash1', 'admin@internal.corp');

INSERT INTO projects (name, description, owner_id, budget, status) VALUES ('System Migration', 'Database transition', 1, 50000.00, 'active');

INSERT INTO project_tasks (project_id, title, details, assigned_to, estimated_hours) VALUES (1, 'Schema Creation', 'Initial migration', 1, 10.5);

INSERT INTO project_tasks (project_id, title, details, assigned_to, estimated_hours, dependency_task_id) VALUES (1, 'Data Import', 'Transfer data', 1, 20.0, 1);

INSERT INTO project_members (project_id, user_id, role, permissions_level) VALUES (1, 1, 'Lead', 10);

ALTER TABLE projects ADD COLUMN version_code INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20) DEFAULT 'private';
ALTER TABLE projects ADD COLUMN auto_archive BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocking_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN last_modified_by INTEGER;
ALTER TABLE users_auth ADD COLUMN profile_picture_url TEXT;
ALTER TABLE users_auth ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE users_auth ADD COLUMN notification_preferences TEXT;
ALTER TABLE users_auth ADD COLUMN two_factor_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users_auth ADD COLUMN internal_notes TEXT;

CREATE INDEX idx_project_name ON projects(name);
CREATE INDEX idx_task_due_date ON project_tasks(due_date);
CREATE INDEX idx_user_email ON users_auth(email);
CREATE INDEX idx_members_project ON project_members(project_id);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_to);

UPDATE projects SET status = 'completed' WHERE id = 1;
UPDATE project_tasks SET is_completed = TRUE WHERE project_id = 1;
UPDATE users_auth SET is_active = TRUE WHERE username = 'admin_user';

INSERT INTO project_tasks (project_id, title, details, assigned_to, estimated_hours) VALUES (1, 'Final Cleanup', 'Close tickets', 1, 5.0);

COMMENT ON TABLE projects IS 'Stores project definitions';
COMMENT ON TABLE project_tasks IS 'Tracks individual work items';
COMMENT ON TABLE users_auth IS 'System users for authentication';

COMMIT;