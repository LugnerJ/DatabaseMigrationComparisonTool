DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    birth_date DATE,
    is_admin BOOLEAN DEFAULT FALSE,
    salary_grade INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    deadline TIMESTAMP,
    created_by INTEGER REFERENCES users(user_id)
);

CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    change_type VARCHAR(50),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    hours_allocated NUMERIC(10, 2),
    is_billable BOOLEAN DEFAULT TRUE
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user_write;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');

INSERT INTO users (username, email, department_id, first_name, last_name) VALUES ('john_doe', 'john@example.com', 1, 'John', 'Doe');
INSERT INTO users (username, email, department_id, first_name, last_name) VALUES ('jane_smith', 'jane@example.com', 2, 'Jane', 'Smith');
INSERT INTO users (username, email, department_id, first_name, last_name) VALUES ('bob_jones', 'bob@example.com', 1, 'Bob', 'Jones');
INSERT INTO users (username, email, department_id, first_name, last_name) VALUES ('alice_wong', 'alice@example.com', 3, 'Alice', 'Wong');
INSERT INTO users (username, email, department_id, first_name, last_name) VALUES ('charlie_brown', 'charlie@example.com', 4, 'Charlie', 'Brown');

INSERT INTO projects (name, budget, status) VALUES ('Project Alpha', 50000.00, 'Planning');
INSERT INTO projects (name, budget, status) VALUES ('Project Beta', 75000.00, 'In Progress');
INSERT INTO projects (name, budget, status) VALUES ('Project Gamma', 120000.00, 'Review');
INSERT INTO projects (name, budget, status) VALUES ('Project Delta', 30000.00, 'Completed');
INSERT INTO projects (name, budget, status) VALUES ('Project Epsilon', 200000.00, 'Planning');

INSERT INTO project_tasks (project_id, title, priority, created_by) VALUES (1, 'Initial Analysis', 1, 1);
INSERT INTO project_tasks (project_id, title, priority, created_by) VALUES (1, 'Database Schema Design', 1, 1);
INSERT INTO project_tasks (project_id, title, priority, created_by) VALUES (2, 'API Integration', 2, 3);
INSERT INTO project_tasks (project_id, title, priority, created_by) VALUES (2, 'Frontend Components', 2, 3);
INSERT INTO project_tasks (project_id, title, priority, created_by) VALUES (3, 'Marketing Audit', 3, 2);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Need more requirements.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 3, 'Drafting initial document.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Looking good so far.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'Waiting for API keys.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 2, 'Reviewing styles.');

INSERT INTO project_assignments (project_id, task_id, user_id, hours_allocated) VALUES (1, 1, 1, 20.0);
INSERT INTO project_assignments (project_id, task_id, user_id, hours_allocated) VALUES (1, 2, 3, 40.0);
INSERT INTO project_assignments (project_id, task_id, user_id, hours_allocated) VALUES (2, 3, 3, 30.0);
INSERT INTO project_assignments (project_id, task_id, user_id, hours_allocated) VALUES (2, 4, 1, 25.0);
INSERT INTO project_assignments (project_id, task_id, user_id, hours_allocated) VALUES (3, 5, 2, 15.0);

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN joined_at DATE;
ALTER TABLE task_history ADD COLUMN performed_by INTEGER;

CREATE INDEX idx_user_department ON users(department_id);
CREATE INDEX idx_project_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_project_assignments_user ON project_assignments(user_id);
CREATE INDEX idx_task_comments_task ON task_comments(task_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_task_history_task ON task_history(task_id);
CREATE INDEX idx_project_members_project ON project_members(project_id);
CREATE INDEX idx_project_tasks_created_by ON project_tasks(created_by);
CREATE INDEX idx_departments_code ON departments(code);