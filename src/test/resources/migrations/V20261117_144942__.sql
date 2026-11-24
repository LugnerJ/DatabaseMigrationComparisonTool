DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_user_app;
CREATE USER service_user_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    account_created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget_allocated NUMERIC(15, 2),
    location_code VARCHAR(10)
);
CREATE TABLE department_members (
    member_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    joined_date DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_user_id INTEGER REFERENCES users(user_id),
    project_status VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    description TEXT,
    priority_rating INTEGER,
    deadline_ts TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_body TEXT,
    created_by INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description VARCHAR(100)
);
INSERT INTO users (username, email_address, access_level) VALUES ('admin_root', 'admin@internal.corp', 10);
INSERT INTO users (username, email_address, access_level) VALUES ('dev_user_01', 'dev1@internal.corp', 5);
INSERT INTO departments (dept_name, budget_allocated, location_code) VALUES ('Engineering', 500000.00, 'NYC-01');
INSERT INTO departments (dept_name, budget_allocated, location_code) VALUES ('Product', 250000.00, 'SF-02');
INSERT INTO projects (project_name, project_status) VALUES ('Infrastructure Migration', 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, task_title, priority_rating) VALUES (1, 'Setup DB Cluster', 1);
INSERT INTO project_tasks (project_id, task_title, priority_rating) VALUES (1, 'Configure Networking', 2);
INSERT INTO project_tasks (project_id, task_title, priority_rating) VALUES (1, 'Finalize Security Audit', 1);
INSERT INTO project_tasks (project_id, task_title, priority_rating) VALUES (1, 'Update Documentation', 3);
INSERT INTO task_comments (task_id, comment_body, created_by) VALUES (1, 'Initial setup complete', 1);
INSERT INTO task_comments (task_id, comment_body, created_by) VALUES (1, 'Waiting for network approval', 2);
GRANT SELECT, INSERT, UPDATE ON TABLE users TO service_user_app;
GRANT SELECT, INSERT, UPDATE ON TABLE departments TO service_user_app;
GRANT SELECT, INSERT, UPDATE ON TABLE department_members TO service_user_app;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO service_user_app;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO service_user_app;
GRANT SELECT, INSERT, UPDATE ON TABLE task_comments TO service_user_app;
GRANT SELECT, INSERT, UPDATE ON TABLE project_assignments TO service_user_app;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
INSERT INTO users (username, email_address, access_level) VALUES ('guest_tester', 'guest@ext.corp', 1);
INSERT INTO users (username, email_address, access_level) VALUES ('manager_pro', 'manager@internal.corp', 7);
INSERT INTO departments (dept_name, budget_allocated, location_code) VALUES ('Operations', 100000.00, 'LON-03');
INSERT INTO projects (project_name, project_status) VALUES ('Cloud Modernization', 'PLANNED');
INSERT INTO project_tasks (project_id, task_title, priority_rating) VALUES (2, 'Review Architecture', 2);
INSERT INTO task_comments (task_id, comment_body, created_by) VALUES (3, 'Review pending', 3);
INSERT INTO task_comments (task_id, comment_body, created_by) VALUES (4, 'Initial draft shared', 3);
INSERT INTO task_comments (task_id, comment_body, created_by) VALUES (2, 'Networking confirmed', 1);
INSERT INTO task_comments (task_id, comment_body, created_by) VALUES (3, 'Needs more research', 2);
INSERT INTO project_tasks (project_id, task_title, priority_rating) VALUES (1, 'Review access logs', 2);
INSERT INTO project_tasks (project_id, task_title, priority_rating) VALUES (1, 'Optimize queries', 1);
INSERT INTO task_comments (task_id, comment_body, created_by) VALUES (5, 'Log format issue', 1);
INSERT INTO task_comments (task_id, comment_body, created_by) VALUES (6, 'Query analysis started', 2);
INSERT INTO project_tasks (project_id, task_title, priority_rating) VALUES (1, 'Update backups', 1);
INSERT INTO task_comments (task_id, comment_body, created_by) VALUES (7, 'Backup strategy active', 1);
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN department_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE project_tasks ADD COLUMN assignee_user_id INTEGER REFERENCES users(user_id);
ALTER TABLE project_assignments ADD COLUMN assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;