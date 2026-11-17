DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    department_id INTEGER REFERENCES departments(department_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES users(user_id),
    bio TEXT,
    last_login TIMESTAMP,
    preferences TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON users TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;

ALTER TABLE users ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN status_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE user_profiles ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_primary_assignee BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;

INSERT INTO departments (department_name, budget_limit) VALUES ('Engineering', 500000.00);
INSERT INTO departments (department_name, budget_limit) VALUES ('Marketing', 250000.00);
INSERT INTO users (username, email, department_id) VALUES ('jdoe', 'jdoe@example.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('asmith', 'asmith@example.com', 2);
INSERT INTO projects (project_name, budget, start_date, status_code) VALUES ('Alpha Platform', 100000.00, '2023-01-01', 'ACTIVE');
INSERT INTO projects (project_name, budget, start_date, status_code) VALUES ('Beta Campaign', 50000.00, '2023-06-01', 'PLANNING');
INSERT INTO project_tasks (task_title, project_id, priority, status) VALUES ('Initial Architecture', 1, 1, 'IN_PROGRESS');
INSERT INTO project_tasks (task_title, project_id, priority, status) VALUES ('Database Migration', 1, 2, 'TODO');
INSERT INTO project_tasks (task_title, project_id, priority, status) VALUES ('Social Media Ads', 2, 1, 'TODO');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'LEAD');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'LEAD');
INSERT INTO user_profiles (user_id, bio, theme_preference) VALUES (1, 'Senior Engineer', 'DARK');
INSERT INTO user_profiles (user_id, bio, theme_preference) VALUES (2, 'Marketing Specialist', 'LIGHT');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 1, 'Starting the implementation.');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (2, 1, 'Refactoring existing schemas.');
INSERT INTO project_assignments (task_id, user_id, is_primary_assignee) VALUES (1, 1, TRUE);
INSERT INTO project_assignments (task_id, user_id, is_primary_assignee) VALUES (2, 1, TRUE);
INSERT INTO project_assignments (task_id, user_id, is_primary_assignee) VALUES (3, 2, TRUE);

CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_task_status ON project_tasks(status);
CREATE INDEX idx_assignment_user ON project_assignments(user_id);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_member_project ON project_members(project_id);
CREATE INDEX idx_user_dept ON users(department_id);
CREATE INDEX idx_project_start ON projects(start_date);
CREATE INDEX idx_tasks_priority ON project_tasks(priority);
CREATE INDEX idx_profiles_user ON user_profiles(user_id);
CREATE INDEX idx_user_username ON users(username);
CREATE INDEX idx_dept_name ON departments(department_name);
CREATE INDEX idx_project_status ON projects(status_code);
CREATE INDEX idx_task_due ON project_tasks(due_date);
CREATE INDEX idx_task_hours ON project_tasks(estimated_hours);
CREATE INDEX idx_users_active ON users(is_active);
CREATE INDEX idx_projects_budget ON projects(budget);
CREATE INDEX idx_task_comments_user ON task_comments(user_id);
CREATE INDEX idx_project_end ON projects(end_date);
CREATE INDEX idx_user_created ON users(created_at);