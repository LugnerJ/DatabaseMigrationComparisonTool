DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'member'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50) DEFAULT 'planning',
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER DEFAULT 0,
    difficulty_level INTEGER DEFAULT 1
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    content TEXT,
    commented_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_role VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS report_viewer;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE report_viewer;

DROP USER IF EXISTS project_manager_1;
DROP USER IF EXISTS dev_user_1;
DROP USER IF EXISTS auditor_1;

CREATE USER project_manager_1 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user_1 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_1 WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO project_manager_1;
GRANT developer_role TO dev_user_1;
GRANT report_viewer TO auditor_1;

GRANT SELECT, INSERT, UPDATE ON users TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_role;

GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

GRANT SELECT ON users TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON tasks TO report_viewer;
GRANT SELECT ON project_assignments TO report_viewer;

INSERT INTO users (username, email, role) VALUES ('admin_user', 'admin@corp.com', 'admin');
INSERT INTO users (username, email, role) VALUES ('john_doe', 'john@corp.com', 'member');
INSERT INTO users (username, email, role) VALUES ('jane_smith', 'jane@corp.com', 'member');

INSERT INTO projects (name, description, budget, manager_id, status) 
VALUES ('Alpha Migration', 'Migrating legacy systems to PostgreSQL', 50000.00, 1, 'active');

INSERT INTO projects (name, description, budget, manager_id, status) 
VALUES ('Beta Optimization', 'Optimizing query performance', 25000.00, 1, 'planning');

INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) 
VALUES (1, 'Setup DB Schema', 2, 10);

INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) 
VALUES (1, 'Migrate User Data', 3, 20);

INSERT INTO project_assignments (project_id, user_id, assigned_role) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_assignments (project_id, user_id, assigned_role) VALUES (1, 3, 'Data Analyst');

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN target_environment VARCHAR(50);
ALTER TABLE tasks ADD COLUMN epic_name VARCHAR(100);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN access_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN testing_status VARCHAR(50);
ALTER TABLE users ADD COLUMN notification_preference VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN weekly_hours_allocation INTEGER;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;