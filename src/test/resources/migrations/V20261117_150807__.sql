DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS department_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS user_roles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_reporter;
DROP USER IF EXISTS app_editor;

CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_locked BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP
);

CREATE TABLE user_roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL UNIQUE,
    description TEXT
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10)
);

CREATE TABLE department_members (
    member_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES application_users(user_id),
    dept_id INTEGER NOT NULL REFERENCES departments(dept_id),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE users_metadata (
    meta_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES application_users(user_id),
    preferences_theme VARCHAR(20),
    language_code VARCHAR(5),
    timezone VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    task_description TEXT,
    due_date TIMESTAMP,
    status_code VARCHAR(20)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES application_users(user_id),
    comment_body TEXT,
    post_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES application_users(user_id),
    role_assigned VARCHAR(50)
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reporter;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks, task_comments TO app_editor;

ALTER TABLE application_users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE application_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE application_users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE application_users ADD COLUMN password_hash VARCHAR(512);

ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES application_users(user_id);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category_id INTEGER;

ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;

ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN attachment_ref VARCHAR(255);

ALTER TABLE departments ADD COLUMN manager_user_id INTEGER REFERENCES application_users(user_id);
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE departments ADD COLUMN internal_phone_ext VARCHAR(10);

ALTER TABLE user_roles ADD COLUMN permissions_mask INTEGER;
ALTER TABLE user_roles ADD COLUMN created_by INTEGER REFERENCES application_users(user_id);
ALTER TABLE user_roles ADD COLUMN updated_at TIMESTAMP;

ALTER TABLE users_metadata ADD COLUMN avatar_url TEXT;
ALTER TABLE users_metadata ADD COLUMN bio TEXT;
ALTER TABLE users_metadata ADD COLUMN show_online_status BOOLEAN DEFAULT TRUE;

INSERT INTO departments (dept_name, location_code) VALUES ('Engineering', 'ENG-01');
INSERT INTO departments (dept_name, location_code) VALUES ('Marketing', 'MKT-01');
INSERT INTO departments (dept_name, location_code) VALUES ('Sales', 'SLS-01');
INSERT INTO user_roles (role_name, description) VALUES ('Admin', 'System Administrator');
INSERT INTO user_roles (role_name, description) VALUES ('User', 'Standard User');
INSERT INTO user_roles (role_name, description) VALUES ('Guest', 'Limited access');
INSERT INTO application_users (username, email) VALUES ('admin_user', 'admin@internal.com');
INSERT INTO application_users (username, email) VALUES ('dev_user', 'dev@internal.com');
INSERT INTO projects (project_name, budget) VALUES ('Migration Alpha', 50000.00);
INSERT INTO projects (project_name, budget) VALUES ('Cloud Shift', 120000.50);
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Refactor Database Schema');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Optimize Queries');
INSERT INTO project_tasks (project_id, task_title) VALUES (2, 'Setup Load Balancer');
INSERT INTO project_tasks (project_id, task_title) VALUES (2, 'Deploy Services');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 1, 'Starting refactor');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (2, 2, 'Working on indexes');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (3, 1, 'LB is ready');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (4, 2, 'Deployment completed');
INSERT INTO department_members (user_id, dept_id) VALUES (1, 1);
INSERT INTO department_members (user_id, dept_id) VALUES (2, 1);
INSERT INTO users_metadata (user_id, preferences_theme) VALUES (1, 'dark');
INSERT INTO users_metadata (user_id, preferences_theme) VALUES (2, 'light');
INSERT INTO project_assignments (project_id, user_id, role_assigned) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, user_id, role_assigned) VALUES (2, 2, 'Developer');