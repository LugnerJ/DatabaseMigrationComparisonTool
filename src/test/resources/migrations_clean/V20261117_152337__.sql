DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_code VARCHAR(10)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    task_details TEXT,
    priority_level INTEGER,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    comment_body TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_date DATE DEFAULT CURRENT_DATE,
    completion_percentage INTEGER DEFAULT 0
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users_profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT ON project_assignments TO project_manager;

GRANT SELECT ON users_profiles TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_members TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT, UPDATE ON project_assignments TO developer_user;

INSERT INTO users_profiles (username, email, full_name, account_level) VALUES ('admin_user', 'admin@org.com', 'System Admin', 10);
INSERT INTO users_profiles (username, email, full_name, account_level) VALUES ('dev_one', 'dev1@org.com', 'Developer One', 2);
INSERT INTO users_profiles (username, email, full_name, account_level) VALUES ('dev_two', 'dev2@org.com', 'Developer Two', 2);

INSERT INTO projects (name, description, budget, start_date, status, department_code) VALUES ('Migration Project', 'Cloud Migration', 50000.00, '2023-01-01', 'ACTIVE', 'ENG');
INSERT INTO projects (name, description, budget, start_date, status, department_code) VALUES ('Internal Portal', 'HR Portal Update', 25000.00, '2023-05-01', 'PLANNING', 'HR');

INSERT INTO project_tasks (project_id, title, task_details, priority_level, assigned_to, due_date) VALUES (1, 'Initial Schema Design', 'Define table structures', 1, 2, '2023-02-01');
INSERT INTO project_tasks (project_id, title, task_details, priority_level, assigned_to, due_date) VALUES (1, 'Security Hardening', 'Implement RBAC', 1, 3, '2023-03-01');
INSERT INTO project_tasks (project_id, title, task_details, priority_level, assigned_to, due_date) VALUES (2, 'Login UI', 'Build login page', 2, 2, '2023-06-01');
INSERT INTO project_tasks (project_id, title, task_details, priority_level, assigned_to, due_date) VALUES (2, 'Email Auth', 'Implement SMTP', 3, 3, '2023-06-15');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'Lead Developer');

INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 2, 'Schema defined successfully.');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (2, 3, 'RBAC policies applied.');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (3, 2, 'Waiting on design assets.');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (4, 3, 'SMTP test passing.');

INSERT INTO project_assignments (project_id, task_id, completion_percentage) VALUES (1, 1, 100);
INSERT INTO project_assignments (project_id, task_id, completion_percentage) VALUES (1, 2, 80);
INSERT INTO project_assignments (project_id, task_id, completion_percentage) VALUES (2, 3, 50);
INSERT INTO project_assignments (project_id, task_id, completion_percentage) VALUES (2, 4, 10);

ALTER TABLE users_profiles ADD COLUMN region_code VARCHAR(5);
ALTER TABLE users_profiles ADD COLUMN internal_note TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN priority_rank INTEGER DEFAULT 5;
ALTER TABLE projects ADD COLUMN last_modified_by VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN severity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN phase_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN dependency_id INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN job_title VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN created_by_user INTEGER;
ALTER TABLE projects ADD COLUMN client_ref_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN storage_bucket_uri TEXT;
ALTER TABLE users_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN recurrence_rule TEXT;