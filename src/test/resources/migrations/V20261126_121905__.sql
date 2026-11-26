DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_viewer;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1,
    department_id INTEGER,
    last_login_ip VARCHAR(45),
    full_name TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    priority INTEGER,
    description TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    is_primary BOOLEAN DEFAULT FALSE
);
CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_manager;
GRANT SELECT ON users TO app_viewer;
GRANT SELECT ON projects TO app_viewer;
GRANT SELECT ON project_members TO app_viewer;
GRANT SELECT ON project_tasks TO app_viewer;
GRANT SELECT ON task_comments TO app_viewer;
GRANT SELECT ON project_assignments TO app_viewer;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(1024);
ALTER TABLE project_tasks ADD COLUMN last_modified TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
INSERT INTO users (username, email, full_name, role_level) VALUES ('admin_user', 'admin@example.com', 'System Administrator', 10);
INSERT INTO projects (project_name, owner_id, status) VALUES ('Initial Migration Project', 1, 'Active');
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Setup Database Schema', 1);
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Migration complete, initial tables established.');
INSERT INTO users (username, email, full_name) VALUES ('john_doe', 'john@example.com', 'John Doe');
INSERT INTO users (username, email, full_name) VALUES ('jane_smith', 'jane@example.com', 'Jane Smith');
INSERT INTO projects (project_name, owner_id, status) VALUES ('Analytics Dashboard', 1, 'Planning');
INSERT INTO projects (project_name, owner_id, status) VALUES ('Mobile API Refactor', 1, 'Active');
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (2, 'Data ingestion pipeline', 2);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (2, 'Visualization layer', 3);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (3, 'Authentication service', 2);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (3, 'Payload encryption', 3);
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 2, 'Starting ingestion work.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (3, 3, 'Frontend mocks ready.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (4, 2, 'JWT implementation started.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (5, 3, 'AES-256 standard applied.');
INSERT INTO project_assignments (project_id, user_id, is_primary) VALUES (1, 1, TRUE);
INSERT INTO project_assignments (project_id, user_id, is_primary) VALUES (2, 2, TRUE);
INSERT INTO project_assignments (project_id, user_id, is_primary) VALUES (3, 3, TRUE);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Project Manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Lead Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 3, 'Security Lead');
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN job_title VARCHAR(150);
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE projects ADD COLUMN currency_code CHAR(3);
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_start_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_end_date DATE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN user_agent TEXT;
ALTER TABLE task_comments ADD COLUMN session_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN secondary_lead_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_level INTEGER;