DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS system_projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS task_editor;

CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email_address VARCHAR(100) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL UNIQUE REFERENCES application_users(user_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    bio TEXT,
    date_of_birth DATE
);

CREATE TABLE system_projects (
    project_id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) NOT NULL UNIQUE,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget_allocation DECIMAL(15, 2),
    department_code CHAR(5)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES system_projects(project_id),
    task_title VARCHAR(200) NOT NULL,
    priority_level INT DEFAULT 1,
    estimated_hours INT,
    status_state VARCHAR(20) DEFAULT 'OPEN'
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    user_id INT REFERENCES application_users(user_id),
    comment_body TEXT,
    entry_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES application_users(user_id),
    project_id INT REFERENCES system_projects(project_id),
    role_name VARCHAR(50),
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER task_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON system_projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT ON project_assignments TO project_manager;
GRANT SELECT ON application_users TO project_manager;

GRANT SELECT ON system_projects TO task_editor;
GRANT SELECT, UPDATE(status_state) ON project_tasks TO task_editor;
GRANT SELECT, INSERT ON task_comments TO task_editor;

INSERT INTO application_users (username, email_address) VALUES ('admin_user', 'admin@example.com');
INSERT INTO application_users (username, email_address) VALUES ('manager_user', 'manager@example.com');
INSERT INTO application_users (username, email_address) VALUES ('dev_user', 'dev@example.com');

INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Admin');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'Project', 'Manager');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (3, 'Developer', 'One');

INSERT INTO system_projects (project_code, project_name, budget_allocation) VALUES ('PRJ001', 'Database Migration', 50000.00);
INSERT INTO system_projects (project_code, project_name, budget_allocation) VALUES ('PRJ002', 'Cloud Infrastructure', 75000.00);

INSERT INTO project_tasks (project_id, task_title, priority_level) VALUES (1, 'Schema Design', 1);
INSERT INTO project_tasks (project_id, task_title, priority_level) VALUES (1, 'Migration Scripting', 2);
INSERT INTO project_tasks (project_id, task_title, priority_level) VALUES (2, 'Network Config', 1);

INSERT INTO project_assignments (user_id, project_id, role_name) VALUES (2, 1, 'Lead');
INSERT INTO project_assignments (user_id, project_id, role_name) VALUES (3, 1, 'Support');

INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 2, 'Initial schema looks good.');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 3, 'Adding indices to improve performance.');

ALTER TABLE system_projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE application_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN is_visible BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_project_code ON system_projects(project_code);
CREATE INDEX idx_task_status ON project_tasks(status_state);
CREATE INDEX idx_user_email ON application_users(email_address);
CREATE INDEX idx_assignment_user ON project_assignments(user_id);
CREATE INDEX idx_comment_task ON task_comments(task_id);

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO task_editor;

INSERT INTO application_users (username, email_address) VALUES ('auditor_user', 'auditor@example.com');
INSERT INTO system_projects (project_code, project_name, budget_allocation) VALUES ('PRJ003', 'Security Audit', 10000.00);
INSERT INTO project_tasks (project_id, task_title, priority_level) VALUES (3, 'Vulnerability Scan', 3);
INSERT INTO project_assignments (user_id, project_id, role_name) VALUES (4, 3, 'Auditor');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (3, 4, 'Starting scan phase.');