DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department_code INT,
    last_login TIMESTAMP,
    login_count INT DEFAULT 0
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    created_by INT,
    FOREIGN KEY (created_by) REFERENCES users(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    user_id INT NOT NULL,
    role_level INT,
    joined_date DATE,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    title VARCHAR(255),
    priority INT,
    assigned_to INT,
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (assigned_to) REFERENCES users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT NOT NULL,
    commenter_id INT NOT NULL,
    comment_text TEXT,
    comment_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_pinned BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (task_id) REFERENCES tasks(task_id),
    FOREIGN KEY (commenter_id) REFERENCES users(user_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INT NOT NULL,
    project_id INT NOT NULL,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    assignment_type VARCHAR(50),
    notes TEXT,
    FOREIGN KEY (task_id) REFERENCES tasks(task_id),
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON users TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
INSERT INTO users (username, email) VALUES ('admin', 'admin@corp.com');
INSERT INTO projects (project_name, status) VALUES ('Migration Alpha', 'Active');
INSERT INTO projects (project_name, status) VALUES ('System Beta', 'Planning');
INSERT INTO projects (project_name, status) VALUES ('Cloud Gamma', 'Paused');
INSERT INTO projects (project_name, status) VALUES ('Data Delta', 'Archived');
INSERT INTO projects (project_name, status) VALUES ('Network Epsilon', 'Active');
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Initial Setup', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Database Schema', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (2, 'Design Docs', 2);
INSERT INTO tasks (project_id, title, priority) VALUES (2, 'Architecture', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (3, 'Security Audit', 3);
INSERT INTO tasks (project_id, title, priority) VALUES (4, 'Cleanup', 5);
INSERT INTO tasks (project_id, title, priority) VALUES (5, 'Wiring', 2);
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (1, 1, 'Starting task');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (1, 1, 'Progressing well');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (2, 1, 'Schema defined');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (3, 1, 'Drafting docs');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (4, 1, 'Reviewing architecture');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (5, 1, 'Audit starting');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (6, 1, 'Archiving data');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (7, 1, 'Cable management');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN cost_center INT;
ALTER TABLE tasks ADD COLUMN complexity_score INT;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN priority_rank INT;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN completion_date TIMESTAMP;