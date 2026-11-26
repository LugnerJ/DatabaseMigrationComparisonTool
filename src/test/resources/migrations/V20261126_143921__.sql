DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(200),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_data TEXT,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'draft',
    is_archived BOOLEAN DEFAULT FALSE,
    created_by INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority_level INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users(user_id),
    task_status VARCHAR(50) DEFAULT 'open',
    tags TEXT
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    notes TEXT
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;
GRANT SELECT ON users TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT SELECT ON task_comments TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;
INSERT INTO users (username, email, full_name) VALUES ('admin_user', 'admin@sys.com', 'System Admin');
INSERT INTO projects (project_name, description, owner_id) VALUES ('Core Migration', 'Data structure upgrade', 1);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Schema Validation', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'User Migration', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Permissions Cleanup', 2);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Report Generation', 8);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Final Integration', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Audit Logging', 12);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Security Hardening', 15);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Backup Routine', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Performance Tuning', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Documentation', 4);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Validation started');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'First pass complete');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'User table ready');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Password hashes verified');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 1, 'Permissions applied');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 1, 'Reporting dashboard connected');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 1, 'Merging branches');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (6, 1, 'Logs enabled');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (7, 1, 'TLS enabled');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (8, 1, 'Backup verified');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (9, 1, 'Indices optimized');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (10, 1, 'Wiki updated');
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN status_history TEXT;
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_ids TEXT;
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN sprint_name VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN assigned_by INTEGER;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN tags_list TEXT;
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE users ADD COLUMN language_code CHAR(2);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN quality_gate_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(50);
ALTER TABLE users ADD COLUMN time_zone VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN profile_visibility VARCHAR(20);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_user_id INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_required BOOLEAN DEFAULT FALSE;