DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reporting_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    profile_data TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    created_by_user_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to_user_id INTEGER REFERENCES users(user_id),
    task_name VARCHAR(250) NOT NULL,
    priority INTEGER,
    due_date TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0,
    is_archived BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_id INTEGER REFERENCES tasks(task_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO service_app;

GRANT SELECT ON TABLE users TO reporting_user;
GRANT SELECT ON TABLE projects TO reporting_user;
GRANT SELECT ON TABLE project_members TO reporting_user;
GRANT SELECT ON TABLE tasks TO reporting_user;
GRANT SELECT ON TABLE task_comments TO reporting_user;
GRANT SELECT ON TABLE project_assignments TO reporting_user;

INSERT INTO users (username, email, profile_data) VALUES ('admin', 'admin@sys.local', 'System Administrator');
INSERT INTO projects (project_name, budget, status) VALUES ('Alpha Project', 10000.00, 'in-progress');

ALTER TABLE tasks ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN category_id INTEGER;
ALTER TABLE tasks ADD COLUMN version_number INTEGER;
ALTER TABLE tasks ADD COLUMN encrypted_notes TEXT;
ALTER TABLE tasks ADD COLUMN audit_trail TEXT;

ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN owner_contact VARCHAR(150);
ALTER TABLE projects ADD COLUMN metadata_info TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;

ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN security_clearance INTEGER;
ALTER TABLE project_members ADD COLUMN project_lead_indicator BOOLEAN;
ALTER TABLE project_members ADD COLUMN termination_date DATE;
ALTER TABLE project_members ADD COLUMN notes TEXT;

ALTER TABLE users ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE users ADD COLUMN department_code VARCHAR(20);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE users ADD COLUMN preferences_json TEXT;

ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE task_comments ADD COLUMN original_message_id INTEGER;

ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN approval_required BOOLEAN;

INSERT INTO projects (project_name, budget, status) VALUES ('Beta Migration', 50000.00, 'planned');
INSERT INTO tasks (project_id, task_name) SELECT project_id, 'Initial Setup' FROM projects WHERE project_name = 'Alpha Project';
INSERT INTO task_comments (comment_text) VALUES ('Starting Phase 1');
INSERT INTO project_members (role) VALUES ('Lead Architect');
INSERT INTO users (username, email) VALUES ('dev_user', 'dev@example.com');
INSERT INTO project_assignments (phase_name) VALUES ('Discovery');