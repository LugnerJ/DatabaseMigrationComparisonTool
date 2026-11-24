DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    location_code INTEGER,
    head_count INTEGER,
    office_floor SMALLINT
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    hired_date DATE,
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP,
    internal_rating SMALLINT,
    access_level INTEGER
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    lead_user_id INTEGER REFERENCES users(id),
    priority INTEGER DEFAULT 1,
    status VARCHAR(50),
    project_code VARCHAR(20),
    tags TEXT[],
    is_public BOOLEAN DEFAULT FALSE
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_category VARCHAR(100),
    sequence_number SERIAL
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_visible_externally BOOLEAN DEFAULT FALSE,
    revision_count INTEGER DEFAULT 0
);
CREATE TABLE task_attachments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    file_name VARCHAR(255),
    file_path VARCHAR(500),
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    size_bytes BIGINT,
    uploader_id INTEGER REFERENCES users(id),
    checksum VARCHAR(64)
);
CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    PRIMARY KEY (project_id, user_id)
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_attachments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO project_manager_user;
GRANT SELECT ON TABLE departments TO developer_user;
GRANT SELECT ON TABLE users TO developer_user;
GRANT SELECT, UPDATE ON TABLE projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON TABLE tasks TO developer_user;
GRANT SELECT, INSERT ON TABLE task_comments TO developer_user;
GRANT SELECT, INSERT ON TABLE task_attachments TO developer_user;
GRANT SELECT ON TABLE project_assignments TO developer_user;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE projects ADD COLUMN configuration_settings TEXT;
ALTER TABLE projects ADD COLUMN audit_trail_log TEXT;
ALTER TABLE departments ADD COLUMN regional_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE task_comments ADD COLUMN edit_history TEXT;
ALTER TABLE task_attachments ADD COLUMN mime_type VARCHAR(100);
ALTER TABLE task_attachments ADD COLUMN is_encrypted BOOLEAN DEFAULT FALSE;
INSERT INTO departments (name, code, budget, head_count, office_floor) VALUES ('Engineering', 'ENG01', 500000.00, 50, 2);
INSERT INTO departments (name, code, budget, head_count, office_floor) VALUES ('Product', 'PROD01', 250000.00, 20, 3);
INSERT INTO users (username, email, first_name, last_name, internal_rating, access_level) VALUES ('admin_manager', 'mgr@company.com', 'Alice', 'Manager', 5, 10);
INSERT INTO users (username, email, first_name, last_name, internal_rating, access_level) VALUES ('dev_user', 'dev@company.com', 'Bob', 'Developer', 4, 5);
INSERT INTO projects (title, description, status, project_code) VALUES ('Migration Project', 'System upgrade', 'IN_PROGRESS', 'MIG001');
INSERT INTO tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Database Schema Change', 'Perform alter table operations', 2, 8);
INSERT INTO task_comments (task_id, user_id, content, sentiment_score) VALUES (1, 2, 'Initial migration setup complete', 0.85);
INSERT INTO task_attachments (task_id, file_name, size_bytes, uploader_id) VALUES (1, 'docs.pdf', 10240, 2);
INSERT INTO project_assignments (project_id, user_id, role_name, is_lead) VALUES (1, 1, 'Project Manager', TRUE);