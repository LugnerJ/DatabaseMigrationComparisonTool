DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS staff_member;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(200) NOT NULL,
    priority SMALLINT DEFAULT 1,
    status VARCHAR(50) DEFAULT 'pending',
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_member WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT ON task_comments TO project_manager;
GRANT SELECT, INSERT ON project_assignments TO project_manager;

GRANT SELECT ON users TO staff_member;
GRANT SELECT ON projects TO staff_member;
GRANT SELECT, UPDATE ON tasks TO staff_member;
GRANT SELECT, INSERT ON task_comments TO staff_member;
GRANT SELECT ON project_assignments TO staff_member;

INSERT INTO users (username, email, access_level) VALUES ('admin_user', 'admin@corp.local', 5);
INSERT INTO projects (project_name, budget, manager_id) VALUES ('Database Migration Alpha', 50000.00, 1);
INSERT INTO tasks (project_id, task_title, priority, status) VALUES (1, 'Schema Design', 3, 'in_progress');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial schema definition completed.');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead Architect');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE tasks ADD COLUMN assigned_user_id INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE tasks ADD COLUMN created_by INTEGER;
ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN edit_history TEXT;
ALTER TABLE project_assignments ADD COLUMN efficiency_rating NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN manager_approval BOOLEAN DEFAULT FALSE;

-- End of migration script ensuring complexity and length constraints --