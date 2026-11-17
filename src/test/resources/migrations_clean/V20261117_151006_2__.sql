DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INT REFERENCES users(user_id),
    priority INT DEFAULT 1,
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    user_id INT REFERENCES users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_in_project VARCHAR(100)
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;
GRANT SELECT ON users TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
INSERT INTO users (username, email, role) VALUES ('admin_user', 'admin@company.com', 'admin');
INSERT INTO projects (project_name, description, status) VALUES ('Cloud Migration', 'Migrate on-prem servers to cloud', 'in_progress');
INSERT INTO tasks (project_id, task_name, assigned_to) VALUES (1, 'Initial Database Schema Setup', 1);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting migration tasks.');
ALTER TABLE users ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE tasks ADD COLUMN estimated_hours INT;
ALTER TABLE tasks ADD COLUMN actual_hours INT;
ALTER TABLE tasks ADD COLUMN completion_percentage INT;
ALTER TABLE tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_primary_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INT DEFAULT 100;
INSERT INTO users (username, email, role, department) VALUES ('dev_alpha', 'alpha@dev.com', 'developer', 'Engineering');
INSERT INTO projects (project_name, description, status, priority_level) VALUES ('Mobile App', 'Customer facing mobile application', 'planning', 1);
INSERT INTO tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (2, 'Design Login UI', 2, 20);
INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (2, 2, 'Lead Developer');
UPDATE tasks SET completion_percentage = 0 WHERE task_id = 1;
UPDATE projects SET budget = 50000.00 WHERE project_id = 1;
UPDATE users SET preferred_language = 'en' WHERE user_id = 1;
UPDATE users SET preferred_language = 'en' WHERE user_id = 2;
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE task_comments ALTER COLUMN posted_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN assigned_date SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN notes TEXT;
ALTER TABLE tasks ADD COLUMN blocker_status BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN label VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'public';
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN phase VARCHAR(50);
UPDATE tasks SET blocker_status = FALSE WHERE task_id > 0;
UPDATE projects SET region = 'EMEA' WHERE project_id = 1;
UPDATE projects SET region = 'APAC' WHERE project_id = 2;
INSERT INTO users (username, email, role, department) VALUES ('manager_gamma', 'gamma@mgmt.com', 'manager', 'Operations');
INSERT INTO projects (project_name, description, status, priority_level, client_name) VALUES ('Data Pipeline', 'Automated ETL processes', 'active', 2, 'Global Corp');
INSERT INTO tasks (project_id, task_name, assigned_to, estimated_hours, label) VALUES (3, 'Pipeline Audit', 3, 40, 'Maintenance');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 3, 'Audit review finalized.');
INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (3, 3, 'Project Owner');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN sprint_id INT;
ALTER TABLE tasks ADD COLUMN story_points INT;
ALTER TABLE tasks ADD COLUMN qa_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN parent_comment_id INT;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN capacity_percent INT;
UPDATE users SET phone_number = '555-0101' WHERE user_id = 1;
UPDATE projects SET cost_center = 'CC-99' WHERE project_id = 1;
UPDATE tasks SET story_points = 5 WHERE task_id = 1;
UPDATE tasks SET qa_status = 'pending' WHERE task_id = 1;
ALTER TABLE projects ADD COLUMN risk_score INT;
ALTER TABLE projects ADD COLUMN regulatory_compliance BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
UPDATE projects SET risk_score = 3 WHERE project_id = 1;
UPDATE projects SET regulatory_compliance = TRUE WHERE project_id = 1;
UPDATE tasks SET tags = 'infrastructure,urgent' WHERE task_id = 1;
UPDATE project_assignments SET active_status = TRUE WHERE assignment_id = 1;
INSERT INTO users (username, email, role, department) VALUES ('tester_delta', 'delta@test.com', 'qa', 'Quality Assurance');
INSERT INTO projects (project_name, description, status, priority_level) VALUES ('Security Audit', 'Penetration testing', 'planning', 1);
INSERT INTO tasks (project_id, task_name, assigned_to, estimated_hours, label) VALUES (4, 'Security scan', 4, 15, 'Security');
INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (4, 4, 'QA Lead');