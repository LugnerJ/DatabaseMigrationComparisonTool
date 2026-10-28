DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS service_app_user;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    internal_code INT DEFAULT 0
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    deadline DATE,
    owner_id INT REFERENCES users_system(user_id),
    status VARCHAR(50) DEFAULT 'planned',
    priority_level INT DEFAULT 1,
    description TEXT
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INT REFERENCES users_system(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT DEFAULT 0,
    actual_hours INT DEFAULT 0,
    milestone_id INT DEFAULT 0
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    user_id INT REFERENCES users_system(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_system(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);
INSERT INTO users_system (username, email) VALUES ('admin_user', 'admin@corp.internal');
INSERT INTO projects (project_name, budget, owner_id) VALUES ('Alpha Project', 50000, 1);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (1, 'Initial Setup', 1);
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Migration script initialized');
GRANT SELECT, INSERT, UPDATE ON TABLE users_system TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO service_app_user;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS department VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS severity INT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS edited_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS hourly_rate INT;
INSERT INTO users_system (username, email, phone_number, department) VALUES ('dev_user', 'dev@corp.internal', '555-0101', 'Engineering');
INSERT INTO projects (project_name, budget, owner_id, client_name, project_type) VALUES ('Beta Platform', 75000, 2, 'Global Corp', 'Software');
INSERT INTO tasks (project_id, title, assigned_to, tags, severity) VALUES (2, 'Database Design', 2, 'infra,db', 5);
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 2, 'Schema defined');
INSERT INTO project_assignments (project_id, user_id, role_name, hourly_rate) VALUES (2, 2, 'Lead Developer', 150);
UPDATE users_system SET is_active = TRUE WHERE username = 'admin_user';
UPDATE projects SET status = 'in-progress' WHERE project_name = 'Alpha Project';
UPDATE tasks SET is_completed = TRUE WHERE title = 'Initial Setup';
UPDATE task_comments SET content = 'Migration script updated' WHERE comment_id = 1;
UPDATE project_assignments SET is_lead = TRUE WHERE project_id = 1;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS login_attempts INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_score INT DEFAULT 0;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS recurrence_pattern VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS parent_comment_id INT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS active_contract BOOLEAN DEFAULT TRUE;
INSERT INTO users_system (username, email) VALUES ('guest_user', 'guest@corp.internal');
INSERT INTO projects (project_name, budget, owner_id) VALUES ('Gamma Research', 10000, 1);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (3, 'Survey Analysis', 1);
INSERT INTO task_comments (task_id, user_id, content) VALUES (3, 1, 'Data pending');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (3, 3, 'Analyst');
UPDATE users_system SET department = 'Research' WHERE username = 'guest_user';
UPDATE projects SET project_type = 'R&D' WHERE project_name = 'Gamma Research';
UPDATE tasks SET tags = 'research,data' WHERE title = 'Survey Analysis';
UPDATE task_comments SET edited_at = CURRENT_TIMESTAMP WHERE comment_id = 3;
UPDATE project_assignments SET hourly_rate = 100 WHERE project_id = 3;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS profile_bio TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_notes TEXT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS color_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reaction_count INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS termination_date DATE;
INSERT INTO users_system (username, email) VALUES ('audit_user', 'audit@corp.internal');
INSERT INTO projects (project_name, budget, owner_id) VALUES ('Delta Audit', 5000, 1);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (4, 'Compliance check', 1);
INSERT INTO task_comments (task_id, user_id, content) VALUES (4, 4, 'Audit started');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (4, 4, 'Auditor');
UPDATE users_system SET profile_bio = 'Compliance officer' WHERE username = 'audit_user';
UPDATE projects SET internal_notes = 'Strict confidential' WHERE project_name = 'Delta Audit';
UPDATE tasks SET color_code = '#FF0000' WHERE title = 'Compliance check';
UPDATE task_comments SET reaction_count = 1 WHERE comment_id = 4;
UPDATE project_assignments SET active_contract = FALSE WHERE project_id = 4;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS password_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS version_id INT DEFAULT 1;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS dependencies VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS attachment_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS security_clearance INT DEFAULT 1;
INSERT INTO users_system (username, email) VALUES ('manager_user', 'manager@corp.internal');
INSERT INTO projects (project_name, budget, owner_id) VALUES ('Epsilon Ops', 20000, 1);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (5, 'Budget review', 1);
INSERT INTO task_comments (task_id, user_id, content) VALUES (5, 5, 'Review required');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (5, 5, 'Project Manager');
UPDATE users_system SET password_hash = 'sha256_placeholder' WHERE username = 'manager_user';
UPDATE projects SET version_id = 2 WHERE project_name = 'Epsilon Ops';
UPDATE tasks SET dependencies = 'tasks-1,tasks-2' WHERE title = 'Budget review';
UPDATE task_comments SET attachment_url = 'https://docs.local/report.pdf' WHERE comment_id = 5;
UPDATE project_assignments SET security_clearance = 3 WHERE project_id = 5;