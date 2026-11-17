DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_theme VARCHAR(50) DEFAULT 'light',
    login_count INTEGER DEFAULT 0,
    last_login TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'draft',
    priority INTEGER DEFAULT 1,
    tags VARCHAR(100)[],
    metadata_info TEXT
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50) DEFAULT 'viewer',
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    can_edit BOOLEAN DEFAULT FALSE,
    is_admin BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP,
    estimated_hours DECIMAL(5, 2),
    actual_hours DECIMAL(5, 2),
    completion_percentage INTEGER DEFAULT 0,
    is_blocked BOOLEAN DEFAULT FALSE,
    blocked_reason TEXT,
    severity_level VARCHAR(20) DEFAULT 'low',
    notes TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_write;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_write;
INSERT INTO users (username, email) VALUES ('admin', 'admin@example.com');
INSERT INTO projects (owner_id, title, description, budget) VALUES (1, 'Alpha Project', 'Database Migration', 50000.00);
INSERT INTO project_tasks (project_id, task_name, due_date) VALUES (1, 'Initialize Schema', CURRENT_TIMESTAMP + INTERVAL '1 day');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_priority BOOLEAN DEFAULT FALSE;
INSERT INTO users (username, email, department) VALUES ('dev1', 'dev1@example.com', 'Engineering');
INSERT INTO projects (owner_id, title, budget, version_tag) VALUES (2, 'Beta Project', 12000.00, 'v1.0.0');
UPDATE projects SET status = 'active' WHERE title = 'Alpha Project';
UPDATE project_tasks SET completion_percentage = 50 WHERE task_name = 'Initialize Schema';
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'manager');
INSERT INTO project_tasks (project_id, task_name, severity_level) VALUES (2, 'UI Design', 'high');
INSERT INTO project_tasks (project_id, task_name, severity_level) VALUES (2, 'API Integration', 'medium');
UPDATE users SET login_count = login_count + 1 WHERE username = 'admin';
UPDATE project_tasks SET actual_hours = 5.5 WHERE task_name = 'Initialize Schema';
INSERT INTO users (username, email) VALUES ('support', 'support@example.com');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'viewer');
UPDATE projects SET metadata_info = 'Confidential' WHERE title = 'Beta Project';
UPDATE project_tasks SET is_blocked = TRUE, blocked_reason = 'Pending approval' WHERE task_name = 'API Integration';
INSERT INTO project_tasks (project_id, task_name, severity_level) VALUES (1, 'Documentation', 'low');
UPDATE project_tasks SET completion_percentage = 100 WHERE task_name = 'Documentation';
INSERT INTO users (username, email) VALUES ('guest', 'guest@example.com');
UPDATE users SET is_active = FALSE WHERE username = 'guest';
UPDATE projects SET priority = 2 WHERE title = 'Alpha Project';
UPDATE project_tasks SET updated_at = CURRENT_TIMESTAMP WHERE completion_percentage > 0;
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Testing', 10.0);
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin';
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'admin');
UPDATE projects SET internal_code = 'P-001' WHERE title = 'Alpha Project';
UPDATE projects SET internal_code = 'P-002' WHERE title = 'Beta Project';
UPDATE project_tasks SET notes = 'Follow standard procedures' WHERE severity_level = 'high';
UPDATE project_tasks SET is_priority = TRUE WHERE severity_level = 'high';
UPDATE users SET preferences_theme = 'dark' WHERE username = 'dev1';
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (2, 'Refactoring', 'Cleaning up legacy code');
UPDATE project_tasks SET actual_hours = 2.0 WHERE task_name = 'UI Design';
UPDATE projects SET status = 'completed' WHERE title = 'Alpha Project' AND status = 'active';
INSERT INTO users (username, email) VALUES ('auditor', 'audit@example.com');
UPDATE project_members SET can_edit = TRUE WHERE role = 'manager';
UPDATE users SET department = 'Operations' WHERE username = 'admin';
UPDATE project_tasks SET updated_at = CURRENT_TIMESTAMP WHERE task_name = 'Testing';
UPDATE projects SET budget = 60000.00 WHERE title = 'Alpha Project';
UPDATE project_tasks SET notes = 'Urgent' WHERE is_priority = TRUE;
UPDATE users SET login_count = 10 WHERE username = 'admin';
UPDATE projects SET tags = ARRAY['urgent', 'internal'] WHERE title = 'Alpha Project';
UPDATE projects SET tags = ARRAY['web', 'public'] WHERE title = 'Beta Project';
UPDATE project_tasks SET severity_level = 'critical' WHERE task_name = 'API Integration';
UPDATE users SET is_active = TRUE WHERE username = 'admin';
UPDATE projects SET start_date = '2023-01-01' WHERE title = 'Alpha Project';
UPDATE projects SET end_date = '2023-12-31' WHERE title = 'Alpha Project';
UPDATE project_tasks SET completion_percentage = 20 WHERE task_name = 'API Integration';
UPDATE project_tasks SET notes = 'Completed' WHERE completion_percentage = 100;
UPDATE project_members SET is_admin = TRUE WHERE role = 'manager';
UPDATE users SET email = 'admin.new@example.com' WHERE username = 'admin';
UPDATE projects SET title = 'Alpha Project V2' WHERE title = 'Alpha Project';
UPDATE project_tasks SET actual_hours = 12.0 WHERE task_name = 'Testing';
UPDATE users SET phone_number = '555-0101' WHERE username = 'admin';
UPDATE users SET phone_number = '555-0202' WHERE username = 'dev1';
UPDATE project_tasks SET task_description = 'Final review' WHERE task_name = 'Documentation';
UPDATE projects SET description = 'Main project overhaul' WHERE title = 'Alpha Project V2';
UPDATE project_tasks SET due_date = CURRENT_TIMESTAMP + INTERVAL '30 days' WHERE task_name = 'Refactoring';
UPDATE users SET department = 'IT' WHERE username = 'dev1';
UPDATE project_tasks SET is_blocked = FALSE WHERE task_name = 'API Integration';
UPDATE projects SET priority = 5 WHERE title = 'Alpha Project V2';
UPDATE project_tasks SET notes = 'Done' WHERE completion_percentage = 100;
UPDATE users SET preferences_theme = 'blue' WHERE username = 'admin';
UPDATE project_tasks SET severity_level = 'medium' WHERE task_name = 'Testing';
UPDATE projects SET internal_code = 'P-999' WHERE title = 'Beta Project';
UPDATE project_tasks SET task_description = 'Meeting' WHERE task_name = 'UI Design';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'dev1';
UPDATE projects SET status = 'archived' WHERE title = 'Alpha Project V2';
UPDATE project_tasks SET completion_percentage = 10 WHERE task_name = 'Refactoring';
UPDATE project_tasks SET actual_hours = 0.0 WHERE task_name = 'Refactoring';
UPDATE project_tasks SET is_priority = FALSE WHERE task_name = 'Documentation';
UPDATE users SET login_count = 5 WHERE username = 'dev1';
UPDATE projects SET budget = 15000.00 WHERE title = 'Beta Project';
UPDATE project_tasks SET severity_level = 'low' WHERE task_name = 'UI Design';
UPDATE users SET phone_number = '555-0303' WHERE username = 'support';
UPDATE project_members SET joined_at = CURRENT_TIMESTAMP WHERE role = 'viewer';
UPDATE project_tasks SET notes = 'Reviewed' WHERE completion_percentage = 20;
UPDATE projects SET metadata_info = 'Public' WHERE title = 'Beta Project';
UPDATE project_tasks SET due_date = CURRENT_TIMESTAMP + INTERVAL '1 hour' WHERE task_name = 'UI Design';
UPDATE projects SET tags = ARRAY['web'] WHERE title = 'Beta Project';
UPDATE users SET is_active = FALSE WHERE username = 'support';
UPDATE project_tasks SET updated_at = CURRENT_TIMESTAMP WHERE severity_level = 'low';
UPDATE users SET department = 'Support' WHERE username = 'support';
UPDATE projects SET status = 'active' WHERE title = 'Beta Project';
UPDATE project_tasks SET completion_percentage = 0 WHERE completion_percentage < 0;
UPDATE project_tasks SET actual_hours = 0 WHERE actual_hours IS NULL;
UPDATE projects SET version_tag = 'v1.1.0' WHERE title = 'Beta Project';
UPDATE users SET username = 'admin_user' WHERE username = 'admin';
UPDATE project_tasks SET is_blocked = FALSE WHERE is_blocked IS NULL;
UPDATE projects SET priority = 1 WHERE priority IS NULL;
UPDATE projects SET owner_id = 1 WHERE owner_id IS NULL;
UPDATE users SET created_at = CURRENT_TIMESTAMP WHERE created_at IS NULL;
UPDATE project_members SET can_edit = FALSE WHERE can_edit IS NULL;
UPDATE projects SET title = 'Alpha Final' WHERE title = 'Alpha Project V2';
UPDATE project_tasks SET task_name = 'Testing Done' WHERE task_name = 'Testing';
UPDATE project_tasks SET completion_percentage = 99 WHERE task_name = 'Testing Done';
UPDATE users SET email = 'auditor@example.com' WHERE username = 'auditor';
UPDATE projects SET description = 'Final status update' WHERE title = 'Alpha Final';
UPDATE project_tasks SET notes = 'Finalized' WHERE completion_percentage = 99;
UPDATE projects SET status = 'archived' WHERE title = 'Alpha Final';
UPDATE users SET is_active = TRUE WHERE username = 'auditor';
UPDATE project_tasks SET severity_level = 'medium' WHERE severity_level = 'high';
UPDATE project_tasks SET is_priority = FALSE WHERE severity_level = 'medium';
UPDATE projects SET tags = ARRAY['completed'] WHERE title = 'Alpha Final';
UPDATE users SET department = 'Admin' WHERE username = 'admin_user';
UPDATE projects SET budget = 65000.00 WHERE title = 'Alpha Final';
UPDATE project_tasks SET task_description = 'Clean up' WHERE task_name = 'Refactoring';
UPDATE users SET phone_number = '000-0000' WHERE username = 'auditor'