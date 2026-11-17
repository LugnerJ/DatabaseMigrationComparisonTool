DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE NOT NULL,
    end_date DATE,
    owner_id INTEGER REFERENCES users(id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role TEXT NOT NULL,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    due_date DATE NOT NULL
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(id),
    name TEXT NOT NULL,
    status TEXT DEFAULT 'pending',
    priority INTEGER DEFAULT 1
);

CREATE TABLE task_assignments (
    task_id INTEGER REFERENCES project_tasks(id),
    user_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_logs (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    message TEXT NOT NULL,
    log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    severity TEXT
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_assignments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_logs TO app_admin;

GRANT SELECT ON departments TO app_user;
GRANT SELECT, UPDATE ON users TO app_user;
GRANT SELECT ON projects TO app_user;
GRANT SELECT ON project_members TO app_user;
GRANT SELECT ON project_milestones TO app_user;
GRANT SELECT, UPDATE ON project_tasks TO app_user;
GRANT SELECT ON task_assignments TO app_user;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN login_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN status TEXT DEFAULT 'draft';
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_logs ADD COLUMN user_id INTEGER REFERENCES users(id);

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Design', 'DSN');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');

INSERT INTO users (username, email, department_id, last_login) VALUES ('alice', 'alice@company.com', 1, CURRENT_TIMESTAMP);
INSERT INTO users (username, email, department_id, last_login) VALUES ('bob', 'bob@company.com', 1, CURRENT_TIMESTAMP);
INSERT INTO users (username, email, department_id, last_login) VALUES ('charlie', 'charlie@company.com', 2, CURRENT_TIMESTAMP);

INSERT INTO projects (name, budget, start_date, owner_id) VALUES ('Alpha Platform', 50000.00, '2023-01-01', 1);
INSERT INTO projects (name, budget, start_date, owner_id) VALUES ('Beta UI', 25000.00, '2023-02-01', 3);

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'Designer');

INSERT INTO project_milestones (project_id, title, due_date) VALUES (1, 'MVP Release', '2023-06-01');
INSERT INTO project_milestones (project_id, title, due_date) VALUES (2, 'Design Mockups', '2023-03-15');

INSERT INTO project_tasks (milestone_id, name, status, priority, description, estimated_hours) VALUES (1, 'Database Schema', 'in-progress', 1, 'Setup production db', 20);
INSERT INTO project_tasks (milestone_id, name, status, priority, description, estimated_hours) VALUES (1, 'API Setup', 'pending', 2, 'Implement auth routes', 40);
INSERT INTO project_tasks (milestone_id, name, status, priority, description, estimated_hours) VALUES (2, 'Landing Page', 'pending', 1, 'Main landing page design', 30);

INSERT INTO task_assignments (task_id, user_id) VALUES (1, 2);
INSERT INTO task_assignments (task_id, user_id) VALUES (3, 3);

INSERT INTO project_logs (project_id, message, severity, user_id) VALUES (1, 'Project Alpha initialized', 'info', 1);
INSERT INTO project_logs (project_id, message, severity, user_id) VALUES (1, 'Database schema task started', 'debug', 2);