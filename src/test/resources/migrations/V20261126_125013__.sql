DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_projects;
DROP TABLE IF EXISTS system_users;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_viewer;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_viewer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_categories (
    id SERIAL PRIMARY KEY,
    category_code VARCHAR(50) UNIQUE NOT NULL,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE system_users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    status_flag CHAR(1) DEFAULT 'A',
    last_login TIMESTAMP,
    profile_data TEXT
);
CREATE TABLE user_projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES system_users(id),
    category_id INTEGER REFERENCES project_categories(id),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    priority_level INTEGER
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES user_projects(id),
    task_description TEXT NOT NULL,
    assigned_user_id INTEGER REFERENCES system_users(id),
    due_date TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES system_users(id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_name VARCHAR(255),
    performed_by VARCHAR(100),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES user_projects(id),
    user_id INTEGER REFERENCES system_users(id),
    role_assigned VARCHAR(100),
    allocation_percentage INTEGER
);
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_categories TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_users TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_admin;
GRANT SELECT ON departments TO app_viewer;
GRANT SELECT ON project_categories TO app_viewer;
GRANT SELECT ON system_users TO app_viewer;
GRANT SELECT ON user_projects TO app_viewer;
GRANT SELECT ON project_tasks TO app_viewer;
GRANT SELECT ON task_comments TO app_viewer;
GRANT SELECT ON audit_logs TO app_viewer;
GRANT SELECT ON project_assignments TO app_viewer;
INSERT INTO departments (dept_name, office_location) VALUES ('Engineering', 'Building A');
INSERT INTO departments (dept_name, office_location) VALUES ('Marketing', 'Building B');
INSERT INTO departments (dept_name, office_location) VALUES ('HR', 'Building C');
INSERT INTO project_categories (category_code, description) VALUES ('R&D', 'Research and Development projects');
INSERT INTO project_categories (category_code, description) VALUES ('OPS', 'Operational maintenance projects');
INSERT INTO system_users (username, email, dept_id) VALUES ('alice_dev', 'alice@company.com', 1);
INSERT INTO system_users (username, email, dept_id) VALUES ('bob_mark', 'bob@company.com', 2);
INSERT INTO user_projects (project_name, manager_id, category_id, priority_level) VALUES ('Alpha Migration', 1, 1, 1);
INSERT INTO user_projects (project_name, manager_id, category_id, priority_level) VALUES ('Beta Rollout', 2, 2, 2);
INSERT INTO project_tasks (project_id, task_description, assigned_user_id, completion_percentage) VALUES (1, 'Database schema update', 1, 50);
INSERT INTO project_tasks (project_id, task_description, assigned_user_id, completion_percentage) VALUES (1, 'Documentation update', 1, 20);
INSERT INTO project_tasks (project_id, task_description, assigned_user_id, completion_percentage) VALUES (2, 'Campaign launch', 2, 10);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial migration step completed');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Working on diagrams');
INSERT INTO audit_logs (event_name, performed_by, details) VALUES ('USER_CREATION', 'system', 'User alice_dev created');
INSERT INTO audit_logs (event_name, performed_by, details) VALUES ('PROJECT_CREATION', 'alice_dev', 'Project Alpha Migration started');
INSERT INTO project_assignments (project_id, user_id, role_assigned, allocation_percentage) VALUES (1, 1, 'Lead', 100);
INSERT INTO project_assignments (project_id, user_id, role_assigned, allocation_percentage) VALUES (2, 2, 'Manager', 100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE user_projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;