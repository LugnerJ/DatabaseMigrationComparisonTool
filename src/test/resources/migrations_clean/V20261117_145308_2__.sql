DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    last_login TIMESTAMP,
    profile_bio TEXT,
    phone_number VARCHAR(50),
    department VARCHAR(100),
    office_location VARCHAR(100),
    employee_id INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES users(user_id),
    description TEXT,
    priority_score INTEGER,
    client_name VARCHAR(255),
    is_internal BOOLEAN,
    region VARCHAR(50)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50),
    is_milestone BOOLEAN DEFAULT FALSE,
    complexity_level INTEGER,
    tags VARCHAR(255)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT TRUE,
    revision_count INTEGER DEFAULT 0
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_title VARCHAR(100),
    assigned_date DATE,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT ON users TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE users ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_rating INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE project_assignments ADD COLUMN skill_set_utilized TEXT;
INSERT INTO users (username, email) VALUES ('admin', 'admin@company.com');
INSERT INTO projects (project_name, budget) VALUES ('Alpha', 100000.00);
INSERT INTO tasks (task_name, project_id) VALUES ('Init', 1);
INSERT INTO task_comments (comment_text, task_id, user_id) VALUES ('Started', 1, 1);
INSERT INTO project_assignments (project_id, user_id, role_title) VALUES (1, 1, 'Lead');
UPDATE users SET department = 'IT' WHERE username = 'admin';
UPDATE projects SET status = 'active' WHERE project_name = 'Alpha';
UPDATE tasks SET status = 'in-progress' WHERE task_name = 'Init';
UPDATE task_comments SET is_public = FALSE WHERE comment_text = 'Started';
UPDATE project_assignments SET is_lead = TRUE WHERE role_title = 'Lead';
INSERT INTO users (username, email) VALUES ('dev1', 'dev1@company.com');
INSERT INTO users (username, email) VALUES ('mgr1', 'mgr1@company.com');
INSERT INTO projects (project_name, budget) VALUES ('Beta', 250000.00);
INSERT INTO tasks (task_name, project_id) VALUES ('Review', 2);
INSERT INTO task_comments (comment_text, task_id, user_id) VALUES ('Pending Review', 2, 2);
INSERT INTO project_assignments (project_id, user_id, role_title) VALUES (2, 2, 'Developer');
UPDATE users SET office_location = 'HQ' WHERE username = 'mgr1';
UPDATE projects SET priority_score = 10 WHERE project_name = 'Beta';
UPDATE tasks SET complexity_level = 5 WHERE task_name = 'Review';
UPDATE task_comments SET reaction_code = 1 WHERE comment_text = 'Pending Review';
UPDATE project_assignments SET skill_set_utilized = 'SQL' WHERE role_title = 'Developer';
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN deployment_url VARCHAR(2000);
ALTER TABLE tasks ADD COLUMN dependency_graph TEXT;
ALTER TABLE tasks ADD COLUMN log_entry_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN hourly_rate_override NUMERIC(10,2);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN security_question VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_assessment_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN archival_status BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN testing_framework VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN thread_root_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
UPDATE users SET login_attempts = 0;
UPDATE projects SET completion_percentage = 0;
UPDATE tasks SET archival_status = FALSE;
UPDATE task_comments SET thread_root_id = comment_id;
UPDATE project_assignments SET hourly_rate_override = 0.00;
INSERT INTO users (username, email) VALUES ('tester1', 'tester1@company.com');
INSERT INTO projects (project_name, budget) VALUES ('Gamma', 50000.00);
INSERT INTO tasks (task_name, project_id) VALUES ('Test', 3);
INSERT INTO task_comments (comment_text, task_id, user_id) VALUES ('Tested', 3, 3);
INSERT INTO project_assignments (project_id, user_id, role_title) VALUES (3, 3, 'QA');
UPDATE users SET department = 'QA' WHERE username = 'tester1';
UPDATE projects SET status = 'planning' WHERE project_name = 'Gamma';
UPDATE tasks SET status = 'open' WHERE task_name = 'Test';
UPDATE task_comments SET is_public = TRUE WHERE comment_text = 'Tested';
UPDATE project_assignments SET is_lead = FALSE WHERE role_title = 'QA'