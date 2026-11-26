DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_assets;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    account_status VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    priority_level INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50),
    deadline TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_date DATE
);
CREATE TABLE project_assets (
    asset_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    file_name VARCHAR(255),
    file_size_bytes BIGINT,
    mime_type VARCHAR(100),
    upload_date TIMESTAMP
);
INSERT INTO users (username, email, account_status) VALUES ('admin_user', 'admin@example.com', 'active');
INSERT INTO users (username, email, account_status) VALUES ('developer_one', 'dev1@example.com', 'active');
INSERT INTO users (username, email, account_status) VALUES ('manager_one', 'manager1@example.com', 'active');
INSERT INTO projects (owner_id, title, budget, priority_level) VALUES (1, 'Alpha Initiative', 50000.00, 1);
INSERT INTO projects (owner_id, title, budget, priority_level) VALUES (1, 'Beta Refactor', 25000.00, 2);
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Database Schema Design', 'completed');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'API Integration', 'in-progress');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (2, 'Frontend Mockups', 'pending');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 3, 'Project Manager');
INSERT INTO project_assets (project_id, file_name, file_size_bytes) VALUES (1, 'design_doc.pdf', 102400);
INSERT INTO project_assets (project_id, file_name, file_size_bytes) VALUES (1, 'requirements.docx', 204800);
INSERT INTO project_assets (project_id, file_name, file_size_bytes) VALUES (2, 'mockup_v1.png', 409600);
GRANT SELECT, INSERT, UPDATE ON users TO PUBLIC;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO PUBLIC;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO PUBLIC;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO PUBLIC;
GRANT SELECT, INSERT ON project_assets TO PUBLIC;
REVOKE DELETE ON users FROM PUBLIC;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN country_code CHAR(3);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE project_members ADD COLUMN permissions_mask INTEGER;
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN;
ALTER TABLE project_assets ADD COLUMN version_number INTEGER;
ALTER TABLE project_assets ADD COLUMN checksum VARCHAR(64);
UPDATE projects SET progress_percentage = 0 WHERE progress_percentage IS NULL;
UPDATE project_tasks SET is_flagged = FALSE WHERE is_flagged IS NULL;
UPDATE project_members SET is_active = TRUE WHERE is_active IS NULL;
INSERT INTO users (username, email, account_status) SELECT 'bot_' || user_id, email || '.bot', 'system' FROM users WHERE user_id < 3;
INSERT INTO projects (owner_id, title, budget, priority_level) SELECT owner_id, title || ' (Copy)', budget * 0.5, 3 FROM projects WHERE priority_level = 1;
INSERT INTO project_tasks (project_id, task_name, status) SELECT project_id, 'Maintenance: ' || task_name, 'pending' FROM project_tasks WHERE status = 'completed';
INSERT INTO project_members (project_id, user_id, role_name) SELECT project_id, 3, 'Auditor' FROM projects WHERE project_id = 2;
INSERT INTO project_assets (project_id, file_name, file_size_bytes) SELECT project_id, 'backup_' || file_name, file_size_bytes FROM project_assets WHERE file_size_bytes < 500000;
DELETE FROM project_assets WHERE file_name LIKE 'backup_%' AND file_size_bytes = 0;
UPDATE project_tasks SET status = 'archived' WHERE task_name LIKE 'Maintenance%';
UPDATE projects SET is_active = FALSE WHERE budget < 10000;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE account_status = 'active';
UPDATE project_members SET permissions_mask = 7 WHERE role_name = 'Lead Developer';
UPDATE project_members SET permissions_mask = 1 WHERE role_name = 'Auditor';
UPDATE project_tasks SET description = 'Standard maintenance task' WHERE description IS NULL;
UPDATE project_assets SET version_number = 1 WHERE version_number IS NULL;
SELECT COUNT(*) FROM users;
SELECT COUNT(*) FROM projects;
SELECT COUNT(*) FROM project_tasks;
SELECT COUNT(*) FROM project_members;
SELECT COUNT(*) FROM project_assets;