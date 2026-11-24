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
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department_code INT DEFAULT 0,
    phone_number VARCHAR(50),
    preferred_language VARCHAR(10) DEFAULT 'en'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES users(user_id),
    status VARCHAR(50),
    priority_level INT DEFAULT 1,
    description TEXT
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users(user_id),
    title VARCHAR(500) NOT NULL,
    deadline TIMESTAMP,
    status VARCHAR(50),
    effort_hours INT,
    complexity_score INT,
    tags VARCHAR(255),
    notes TEXT
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    author_id INT REFERENCES users(user_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role_name VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE,
    hours_allocated INT
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT ON task_comments TO project_manager;
GRANT SELECT ON project_assignments TO project_manager;
GRANT SELECT ON users TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
ALTER TABLE users ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE users ADD COLUMN internal_rank INT DEFAULT 1;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN verification_token VARCHAR(255);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE projects ADD COLUMN metadata_json TEXT;
ALTER TABLE projects ADD COLUMN migration_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment_score INT;
ALTER TABLE tasks ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN reviewer_id INT;
ALTER TABLE tasks ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE tasks ADD COLUMN resource_path VARCHAR(512);
ALTER TABLE tasks ADD COLUMN last_modified_by VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN reaction_count INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN attachment_url VARCHAR(1024);
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_history TEXT;
ALTER TABLE task_comments ADD COLUMN visibility_group VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN is_primary_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN sub_department VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN performance_rating INT;
ALTER TABLE project_assignments ADD COLUMN termination_date DATE;
INSERT INTO users (username, email, phone_number) VALUES ('admin', 'admin@corp.com', '123-456-7890');
INSERT INTO users (username, email, phone_number) VALUES ('dev1', 'dev1@corp.com', '987-654-3210');
INSERT INTO projects (project_name, status, priority_level) VALUES ('Alpha Platform', 'Active', 1);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Beta Engine', 'Planning', 2);
INSERT INTO tasks (title, status, complexity_score) VALUES ('Database Migration', 'In Progress', 5);
INSERT INTO tasks (title, status, complexity_score) VALUES ('UI Refactoring', 'Pending', 3);
INSERT INTO task_comments (comment_body, is_public) VALUES ('Initial comment', true);
INSERT INTO task_comments (comment_body, is_public) VALUES ('Internal note', false);
INSERT INTO project_assignments (role_name, hours_allocated) VALUES ('Lead Engineer', 40);
INSERT INTO project_assignments (role_name, hours_allocated) VALUES ('Data Architect', 20);
UPDATE users SET theme_preference = 'dark' WHERE username = 'admin';
UPDATE projects SET visibility_mode = 'internal' WHERE status = 'Active';
UPDATE tasks SET feedback_required = true WHERE complexity_score > 4;
UPDATE task_comments SET reaction_count = 10 WHERE is_public = true;
UPDATE project_assignments SET performance_rating = 5 WHERE hours_allocated > 30;
INSERT INTO users (username, email) VALUES ('temp_user', 'temp@corp.com');
DELETE FROM users WHERE username = 'temp_user';
INSERT INTO users (username, email) VALUES ('qa_tester', 'qa@corp.com');
UPDATE users SET is_active = false WHERE username = 'qa_tester';