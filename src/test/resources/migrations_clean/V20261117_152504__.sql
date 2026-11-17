DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS worker_role;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS worker_user;

CREATE ROLE manager_role;
CREATE ROLE worker_role;

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER worker_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO manager_user;
GRANT worker_role TO worker_user;

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50) DEFAULT 'pending',
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON users_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_role;

GRANT SELECT ON projects TO worker_role;
GRANT SELECT, UPDATE ON tasks TO worker_role;
GRANT SELECT, INSERT ON task_comments TO worker_role;

INSERT INTO projects (project_name, description, budget) VALUES ('Alpha', 'Core infrastructure', 50000.00);
INSERT INTO projects (project_name, description, budget) VALUES ('Beta', 'Customer portal', 75000.00);
INSERT INTO projects (project_name, description, budget) VALUES ('Gamma', 'Analytics engine', 120000.00);

INSERT INTO users_profiles (username, email, first_name, last_name) VALUES ('admin', 'admin@org.com', 'System', 'Admin');
INSERT INTO users_profiles (username, email, first_name, last_name) VALUES ('jdoe', 'jdoe@org.com', 'John', 'Doe');
INSERT INTO users_profiles (username, email, first_name, last_name) VALUES ('asmith', 'asmith@org.com', 'Alice', 'Smith');

INSERT INTO tasks (project_id, title, description, assigned_to) VALUES (1, 'Init DB', 'Setup tables', 2);
INSERT INTO tasks (project_id, title, description, assigned_to) VALUES (2, 'Design API', 'Define endpoints', 3);
INSERT INTO tasks (project_id, title, description, assigned_to) VALUES (3, 'Setup ETL', 'Connect sources', 2);

INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (2, 3, 'Backend Engineer');

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Starting work on tables');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Looks good, please proceed');

ALTER TABLE projects ADD COLUMN category VARCHAR(50) DEFAULT 'General';
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN department VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_tasks_assigned ON tasks(assigned_to);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_assignments_user ON project_assignments(user_id);
CREATE INDEX idx_projects_name ON projects(project_name);

ANALYZE projects;
ANALYZE tasks;
ANALYZE users_profiles;
ANALYZE task_comments;
ANALYZE project_assignments;