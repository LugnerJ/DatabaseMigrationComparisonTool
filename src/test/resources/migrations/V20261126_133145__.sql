DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users(user_id)
);

CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    change_description TEXT,
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT ON task_history TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT, INSERT ON project_assignments TO project_manager;

GRANT SELECT ON users TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_history TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO users (username, email, role) VALUES ('admin_user', 'admin@corp.com', 'admin');
INSERT INTO projects (name, status, budget) VALUES ('System Migration', 'active', 50000.00);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Initial Setup', 1);

INSERT INTO users (username, email, role) VALUES ('dev_one', 'dev1@corp.com', 'developer');
INSERT INTO users (username, email, role) VALUES ('dev_two', 'dev2@corp.com', 'developer');
INSERT INTO users (username, email, role) VALUES ('dev_three', 'dev3@corp.com', 'developer');
INSERT INTO users (username, email, role) VALUES ('pm_one', 'pm1@corp.com', 'manager');

INSERT INTO project_assignments (project_id, user_id) VALUES (1, 2);
INSERT INTO project_assignments (project_id, user_id) VALUES (1, 3);
INSERT INTO project_assignments (project_id, user_id) VALUES (1, 4);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN created_by INTEGER;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE tasks ADD COLUMN difficulty_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN role_in_project VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE task_history ADD COLUMN performed_by INTEGER;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN tag_list TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE task_history ADD COLUMN change_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_primary_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3,2);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE projects ADD COLUMN quality_gate_status VARCHAR(50);
ALTER TABLE task_history ADD COLUMN machine_ip VARCHAR(45);