DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_viewer;
CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(500),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    department VARCHAR(100),
    user_role VARCHAR(50) DEFAULT 'member'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    manager_id INTEGER REFERENCES users_app(user_id),
    priority_level INTEGER DEFAULT 1,
    category_code VARCHAR(10)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users_app(user_id),
    due_date TIMESTAMP,
    status VARCHAR(50),
    effort_hours INTEGER DEFAULT 0,
    complexity_score INTEGER,
    created_by INTEGER REFERENCES users_app(user_id),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users_app(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT FALSE,
    visibility_level INTEGER DEFAULT 1
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_app(user_id),
    role_description VARCHAR(255),
    allocated_percentage INTEGER DEFAULT 100,
    start_date DATE,
    end_date DATE,
    is_primary_lead BOOLEAN DEFAULT FALSE
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_viewer;
INSERT INTO users_app (username, email, full_name, department) VALUES ('admin_user', 'admin@corp.com', 'System Admin', 'IT');
INSERT INTO projects (project_name, description, status, budget) VALUES ('Migration Alpha', 'System database migration', 'IN_PROGRESS', 50000.00);
INSERT INTO tasks (project_id, title, status, effort_hours) VALUES (1, 'Initial Schema Setup', 'COMPLETED', 10);
INSERT INTO tasks (project_id, title, status, effort_hours) VALUES (1, 'Permission Review', 'IN_PROGRESS', 5);
INSERT INTO tasks (project_id, title, status, effort_hours) VALUES (1, 'Data Validation', 'PENDING', 20);
INSERT INTO tasks (project_id, title, status, effort_hours) VALUES (1, 'Security Audit', 'PENDING', 15);
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Schema migration started successfully.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 1, 'Reviewing roles for app_manager.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (3, 1, 'Data validation scripts prepared.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (4, 1, 'Scheduling security audit.');
ALTER TABLE users_app ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_app ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE users_app ADD COLUMN city VARCHAR(100);
ALTER TABLE users_app ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN created_by_user VARCHAR(100);
INSERT INTO users_app (username, email, full_name, department) VALUES ('dev_lead', 'lead@corp.com', 'Development Lead', 'Engineering');
INSERT INTO projects (project_name, description, status, budget) VALUES ('Cloud Transition', 'Moving services to cloud', 'PLANNED', 150000.00);
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (2, 2, 'Project Lead');
INSERT INTO tasks (project_id, title, status, effort_hours) VALUES (2, 'Infrastructure Setup', 'PLANNED', 40);
INSERT INTO tasks (project_id, title, status, effort_hours) VALUES (2, 'Networking Config', 'PLANNED', 30);
INSERT INTO task_comments (task_id, user_id, content) VALUES (5, 2, 'Setting up cloud VPC.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (6, 2, 'Defining subnet masks.');
INSERT INTO users_app (username, email, full_name, department) VALUES ('tester_one', 'test1@corp.com', 'Quality Engineer', 'QA');
INSERT INTO tasks (project_id, title, status, effort_hours) VALUES (1, 'Regression Tests', 'PLANNED', 50);
INSERT INTO tasks (project_id, title, status, effort_hours) VALUES (2, 'UAT Scenarios', 'PLANNED', 30);
INSERT INTO task_comments (task_id, user_id, content) VALUES (7, 3, 'Preparing test suites.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (8, 3, 'UAT documents ready.');
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN git_repository VARCHAR(500);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE users_app ADD COLUMN security_clearance_level INTEGER DEFAULT 1;
UPDATE users_app SET security_clearance_level = 5 WHERE username = 'admin_user';
UPDATE projects SET status = 'COMPLETED' WHERE project_name = 'Migration Alpha';
UPDATE tasks SET status = 'IN_PROGRESS' WHERE status = 'PENDING' AND project_id = 1;
UPDATE task_comments SET is_public = TRUE WHERE user_id = 1;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN archived_date TIMESTAMP;