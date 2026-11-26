DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS task_editor;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department VARCHAR(50),
    role_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE,
    office_location VARCHAR(100),
    preferred_language VARCHAR(10) DEFAULT 'en'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER DEFAULT 0,
    client_name VARCHAR(100),
    internal_ref_code VARCHAR(20)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(20) DEFAULT 'open',
    estimated_hours NUMERIC(5, 1),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE,
    attachment_ref VARCHAR(100)
);
CREATE TABLE task_attachments (
    attachment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    file_path VARCHAR(500),
    file_size_bytes BIGINT,
    mime_type VARCHAR(50),
    uploaded_by INTEGER REFERENCES users(user_id),
    upload_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_encrypted BOOLEAN DEFAULT FALSE,
    checksum VARCHAR(64)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    hours_allocated NUMERIC(8, 2),
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER task_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_attachments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON users TO task_editor;
GRANT SELECT ON projects TO task_editor;
GRANT SELECT, INSERT, UPDATE ON tasks TO task_editor;
GRANT SELECT, INSERT, UPDATE ON task_comments TO task_editor;
GRANT SELECT ON task_attachments TO task_editor;
INSERT INTO users (username, email, department) VALUES ('admin_user', 'admin@corp.com', 'IT');
INSERT INTO projects (project_name, owner_id, budget, status) VALUES ('System Migration', 1, 50000.00, 'active');
INSERT INTO tasks (project_id, title, assigned_to, status) VALUES (1, 'Initial Setup', 1, 'in_progress');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting the migration process.');
INSERT INTO task_attachments (task_id, file_path, file_size_bytes, uploaded_by) VALUES (1, '/docs/plan.pdf', 1024, 1);
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO users (username, email, department) VALUES ('dev_one', 'dev1@corp.com', 'Dev');
INSERT INTO users (username, email, department) VALUES ('dev_two', 'dev2@corp.com', 'Dev');
INSERT INTO users (username, email, department) VALUES ('dev_three', 'dev3@corp.com', 'Dev');
INSERT INTO users (username, email, department) VALUES ('dev_four', 'dev4@corp.com', 'Dev');
INSERT INTO users (username, email, department) VALUES ('analyst_one', 'ana1@corp.com', 'QA');
INSERT INTO users (username, email, department) VALUES ('analyst_two', 'ana2@corp.com', 'QA');
INSERT INTO users (username, email, department) VALUES ('manager_one', 'man1@corp.com', 'HR');
INSERT INTO users (username, email, department) VALUES ('manager_two', 'man2@corp.com', 'HR');
INSERT INTO users (username, email, department) VALUES ('consultant_a', 'con1@corp.com', 'Sales');
INSERT INTO users (username, email, department) VALUES ('consultant_b', 'con2@corp.com', 'Sales');
INSERT INTO projects (project_name, owner_id, budget, status) VALUES ('Client A Portal', 1, 120000.00, 'active');
INSERT INTO projects (project_name, owner_id, budget, status) VALUES ('Internal Dashboard', 1, 30000.00, 'on_hold');
INSERT INTO projects (project_name, owner_id, budget, status) VALUES ('Security Audit', 1, 75000.00, 'planned');
INSERT INTO tasks (project_id, title, assigned_to, status) VALUES (2, 'Design UI', 2, 'done');
INSERT INTO tasks (project_id, title, assigned_to, status) VALUES (2, 'Database Schema', 3, 'in_progress');
INSERT INTO tasks (project_id, title, assigned_to, status) VALUES (2, 'API Integration', 4, 'open');
INSERT INTO tasks (project_id, title, assigned_to, status) VALUES (3, 'Log analysis', 5, 'open');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'UI complete.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'Tables created.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 4, 'Waiting for API docs.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 5, 'Reviewing logs.');
INSERT INTO task_attachments (task_id, file_path, file_size_bytes, uploaded_by) VALUES (2, '/ui/mockup.png', 5120, 2);
INSERT INTO task_attachments (task_id, file_path, file_size_bytes, uploaded_by) VALUES (3, '/sql/schema.sql', 2048, 3);
INSERT INTO task_attachments (task_id, file_path, file_size_bytes, uploaded_by) VALUES (5, '/logs/audit.log', 8192, 5);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN difficulty_level INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN end_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN client_email VARCHAR(100);
ALTER TABLE tasks ADD COLUMN epic_name VARCHAR(100);
ALTER TABLE task_attachments ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;