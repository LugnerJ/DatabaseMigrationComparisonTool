DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS analyst_user;

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITHOUT TIME ZONE,
    bio TEXT,
    profile_picture_url VARCHAR(500),
    department VARCHAR(100),
    employee_id INTEGER UNIQUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES users_profiles(user_id),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    description TEXT,
    metadata_info TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    title VARCHAR(255) NOT NULL,
    task_description TEXT,
    status VARCHAR(50) DEFAULT 'todo',
    due_date TIMESTAMP WITHOUT TIME ZONE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE,
    is_milestone BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO service_app;

GRANT SELECT ON users_profiles TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

CREATE INDEX idx_users_username ON users_profiles(username);
CREATE INDEX idx_projects_manager ON projects(manager_id);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_tasks_status ON tasks(status);
CREATE INDEX idx_comments_task ON task_comments(task_id);

INSERT INTO users_profiles (username, email, bio) VALUES ('admin_user', 'admin@corp.com', 'System Administrator');
INSERT INTO users_profiles (username, email, bio) VALUES ('dev_user', 'dev@corp.com', 'Lead Developer');

INSERT INTO projects (project_name, start_date, budget, manager_id) 
VALUES ('Cloud Migration', CURRENT_DATE, 50000.00, 1);

INSERT INTO tasks (project_id, assigned_to, title, status)
VALUES (1, 2, 'Setup Terraform modules', 'in_progress');

INSERT INTO task_comments (task_id, user_id, comment_text)
VALUES (1, 1, 'Ensure all modules are tested');

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN estimation_hours INTEGER DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN internal_code VARCHAR(20) DEFAULT 'N/A';
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

INSERT INTO tasks (project_id, assigned_to, title, status) VALUES (1, 2, 'IAM Policy configuration', 'todo');
INSERT INTO tasks (project_id, assigned_to, title, status) VALUES (1, 2, 'Network VCP design', 'todo');
INSERT INTO tasks (project_id, assigned_to, title, status) VALUES (1, 2, 'Database migration plan', 'todo');
INSERT INTO tasks (project_id, assigned_to, title, status) VALUES (1, 2, 'Logging aggregation setup', 'todo');
INSERT INTO tasks (project_id, assigned_to, title, status) VALUES (1, 2, 'CI/CD pipeline hardening', 'todo');
INSERT INTO tasks (project_id, assigned_to, title, status) VALUES (1, 2, 'Cost analysis', 'todo');
INSERT INTO tasks (project_id, assigned_to, title, status) VALUES (1, 2, 'Security audit', 'todo');
INSERT INTO tasks (project_id, assigned_to, title, status) VALUES (1, 2, 'Disaster recovery test', 'todo');
INSERT INTO tasks (project_id, assigned_to, title, status) VALUES (1, 2, 'Load testing', 'todo');
INSERT INTO tasks (project_id, assigned_to, title, status) VALUES (1, 2, 'Documentation update', 'todo');