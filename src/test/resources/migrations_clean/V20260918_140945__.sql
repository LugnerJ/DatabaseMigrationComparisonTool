DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_phases;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1,
    preferences_data TEXT,
    last_login TIMESTAMP,
    internal_code VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    description TEXT,
    metadata_info TEXT,
    priority_index INTEGER,
    team_capacity INTEGER
);

CREATE TABLE project_phases (
    phase_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    phase_name VARCHAR(255),
    sequence_order INTEGER,
    estimated_duration INTERVAL,
    phase_type VARCHAR(100),
    notes TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assignment_date DATE,
    role_title VARCHAR(100),
    access_level INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    task_description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    severity_level INTEGER,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    dependency_task_id INTEGER REFERENCES project_tasks(task_id),
    label_tag VARCHAR(100)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_phases TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_phases TO developer_user;

INSERT INTO users (username, email, internal_code) VALUES ('admin_user', 'admin@corp.com', 'ADM-001');
INSERT INTO users (username, email, internal_code) VALUES ('dev_lead', 'dev@corp.com', 'DEV-999');

INSERT INTO projects (project_name, owner_id, budget, status, priority_index) VALUES ('Alpha Migration', 1, 50000.00, 'IN_PROGRESS', 1);
INSERT INTO projects (project_name, owner_id, budget, status, priority_index) VALUES ('Beta Refactor', 1, 25000.00, 'PLANNING', 2);

INSERT INTO project_phases (project_id, phase_name, sequence_order, phase_type) VALUES (1, 'Discovery', 1, 'ARCHITECTURAL');
INSERT INTO project_phases (project_id, phase_name, sequence_order, phase_type) VALUES (1, 'Development', 2, 'IMPLEMENTATION');

INSERT INTO project_tasks (project_id, assigned_user_id, task_description, severity_level, label_tag) VALUES (1, 2, 'Setup database schema', 5, 'DBA');
INSERT INTO project_tasks (project_id, assigned_user_id, task_description, severity_level, label_tag) VALUES (1, 2, 'Write migration scripts', 4, 'DEV');

ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN last_ip VARCHAR(45);
ALTER TABLE users ADD COLUMN password_hash TEXT;
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN audit_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

UPDATE project_tasks SET priority_score = 10 WHERE severity_level > 3;
UPDATE project_tasks SET verification_status = 'PENDING' WHERE is_completed = FALSE;
UPDATE projects SET version_tag = 'v1.0.0' WHERE project_id = 1;
UPDATE projects SET version_tag = 'v0.5.0' WHERE project_id = 2;

CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_due_date ON project_tasks(due_date);
CREATE INDEX idx_user_username ON users(username);
CREATE INDEX idx_task_assigned_user ON project_tasks(assigned_user_id);
CREATE INDEX idx_phase_project_id ON project_phases(project_id);

GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO project_manager;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO developer_user;

INSERT INTO users (username, email, internal_code) VALUES ('bot_user', 'bot@corp.com', 'BOT-000');
INSERT INTO projects (project_name, owner_id, budget, status, priority_index) VALUES ('Automated Cleanup', 3, 0.00, 'MAINTENANCE', 10);

-- Finalizing infrastructure
SELECT count(*) FROM users;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
COMMIT;