DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    failed_attempts INTEGER DEFAULT 0,
    user_role VARCHAR(50) DEFAULT 'viewer',
    preferences TEXT,
    profile_bio TEXT,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    category VARCHAR(100),
    tags TEXT[],
    metadata_info TEXT
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    dependency_task_id INTEGER,
    severity_level INTEGER,
    archived BOOLEAN DEFAULT FALSE
);

CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO service_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user;

INSERT INTO users (username, email, user_role) VALUES ('admin', 'admin@internal.local', 'admin');
INSERT INTO users (username, email, user_role) VALUES ('manager', 'manager@internal.local', 'manager');

INSERT INTO projects (title, description, status, priority) VALUES ('Alpha Project', 'Initial development phase', 'active', 1);
INSERT INTO projects (title, description, status, priority) VALUES ('Beta Project', 'Research and design phase', 'planned', 2);

INSERT INTO project_tasks (project_id, task_name, details, severity_level) VALUES (1, 'Setup DB', 'Initialize database tables', 1);
INSERT INTO project_tasks (project_id, task_name, details, severity_level) VALUES (1, 'Create Users', 'Create initial system users', 2);

ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN office_code VARCHAR(10);
ALTER TABLE users ADD COLUMN supervisor_id INTEGER;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN encryption_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;

CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);

INSERT INTO users (username, email, user_role, department) VALUES ('dev_one', 'dev1@internal.local', 'developer', 'Engineering');
INSERT INTO users (username, email, user_role, department) VALUES ('dev_two', 'dev2@internal.local', 'developer', 'Engineering');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 4, 'Contributor');

UPDATE projects SET status = 'in_progress' WHERE status = 'active';
UPDATE project_tasks SET priority_label = 'HIGH' WHERE severity_level > 5;
UPDATE project_tasks SET priority_label = 'LOW' WHERE severity_level <= 5;

ALTER TABLE projects RENAME COLUMN metadata_info TO internal_notes;
ALTER TABLE project_tasks RENAME COLUMN details TO full_description;

CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_tasks_completed ON project_tasks(is_completed);

UPDATE users SET preferences = 'theme: dark' WHERE user_role = 'admin';
UPDATE users SET preferences = 'theme: light' WHERE user_role = 'developer';

INSERT INTO project_tasks (project_id, task_name, full_description) VALUES (2, 'Design Architecture', 'Define system boundaries');
INSERT INTO project_tasks (project_id, task_name, full_description) VALUES (2, 'Select Stack', 'Evaluate technology stack options');

GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO service_user;