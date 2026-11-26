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
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    user_metadata TEXT,
    last_login TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority INT DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(50) UNIQUE,
    manager_id INT REFERENCES users(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users(user_id),
    title VARCHAR(500),
    details TEXT,
    due_date TIMESTAMP,
    status VARCHAR(50) DEFAULT 'pending',
    estimated_hours DECIMAL(10, 2),
    actual_hours DECIMAL(10, 2)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    author_id INT REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    resource_id INT REFERENCES users(user_id),
    allocated_percentage INT DEFAULT 100,
    start_date DATE,
    end_date DATE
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
INSERT INTO users (username, email, user_metadata) VALUES ('admin_user', 'admin@corp.local', 'Global Administrator');
INSERT INTO projects (name, description, project_code) VALUES ('Alpha Phase', 'Core infrastructure migration', 'PRJ-001');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Database schema initialization', 'completed');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial structure created successfully.');
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_level INT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
INSERT INTO users (username, email, user_metadata, department) VALUES ('dev_lead', 'lead@corp.local', 'Backend Lead', 'Engineering');
INSERT INTO users (username, email, user_metadata, department) VALUES ('qa_tester', 'qa@corp.local', 'Quality Assurance', 'Testing');
INSERT INTO projects (name, description, project_code, version_number) VALUES ('Beta Phase', 'Client portal refinement', 'PRJ-002', 'v1.0.0');
INSERT INTO project_tasks (project_id, title, status, priority_level) VALUES (2, 'API Authentication flow', 'in-progress', 5);
INSERT INTO project_tasks (project_id, title, status, priority_level) VALUES (2, 'Frontend integration', 'pending', 3);
INSERT INTO project_tasks (project_id, title, status, priority_level) VALUES (2, 'Security audit', 'pending', 10);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'QA Engineer');
INSERT INTO task_comments (task_id, author_id, comment_text, is_flagged) VALUES (2, 2, 'Authentication logic implemented using JWT.', false);
INSERT INTO task_comments (task_id, author_id, comment_text, is_flagged) VALUES (3, 2, 'Waiting for backend endpoints.', false);
INSERT INTO task_comments (task_id, author_id, comment_text, is_flagged) VALUES (4, 3, 'High priority security check required.', true);
INSERT INTO project_assignments (task_id, resource_id, allocated_percentage) VALUES (2, 2, 80);
INSERT INTO project_assignments (task_id, resource_id, allocated_percentage) VALUES (3, 3, 50);
INSERT INTO project_assignments (task_id, resource_id, allocated_percentage) VALUES (4, 2, 20);
ALTER TABLE users RENAME COLUMN user_metadata TO profile_info;
ALTER TABLE projects RENAME COLUMN version_number TO release_tag;
ALTER TABLE project_tasks RENAME COLUMN details TO task_notes;
ALTER TABLE task_comments RENAME COLUMN comment_text TO body;
INSERT INTO users (username, email, profile_info, department) VALUES ('guest_user', 'guest@corp.local', 'External Consultant', 'Operations');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 4, 'Consultant');
INSERT INTO task_comments (task_id, author_id, body) VALUES (2, 4, 'Looks good from an operational perspective.');
UPDATE users SET is_active = FALSE WHERE username = 'guest_user';
UPDATE projects SET budget = 50000.00 WHERE project_code = 'PRJ-001';
UPDATE projects SET budget = 125000.50 WHERE project_code = 'PRJ-002';
UPDATE project_tasks SET estimated_hours = 40.5 WHERE title = 'Database schema initialization';
UPDATE project_tasks SET estimated_hours = 120.0 WHERE title = 'API Authentication flow';
UPDATE project_tasks SET actual_hours = 38.0 WHERE title = 'Database schema initialization';
INSERT INTO task_comments (task_id, author_id, body) VALUES (1, 1, 'Closing task as finished.');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(150);
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
INSERT INTO users (username, email, profile_info, department, phone_number) VALUES ('manager_support', 'support@corp.local', 'Internal support', 'HR', '555-0101');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 5, 'Coordinator');
INSERT INTO project_tasks (project_id, title, status, priority_level) VALUES (1, 'Year end report generation', 'pending', 1);
INSERT INTO task_comments (task_id, author_id, body) VALUES (5, 5, 'Start date set for December.');
UPDATE project_tasks SET is_recurring = TRUE WHERE title = 'Year end report generation';
UPDATE users SET phone_number = '555-0202' WHERE username = 'admin_user';
UPDATE users SET phone_number = '555-0303' WHERE username = 'dev_lead';
INSERT INTO project_assignments (task_id, resource_id, allocated_percentage) VALUES (5, 5, 100);