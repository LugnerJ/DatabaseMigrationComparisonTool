DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50),
    department VARCHAR(100),
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    manager_id INTEGER REFERENCES users(user_id),
    description TEXT,
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50),
    priority VARCHAR(20)
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    log_details TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    log_type VARCHAR(50)
);

ALTER TABLE users ADD COLUMN full_name VARCHAR(200);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_assignments TO project_manager;
GRANT SELECT ON project_logs TO project_manager;

GRANT SELECT ON users TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT ON task_assignments TO developer_user;

INSERT INTO users (username, email, role, full_name) VALUES ('admin_user', 'admin@corp.com', 'Admin', 'System Admin');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Alpha Strategy', '2023-01-01', 50000.00, 'In Progress');
INSERT INTO tasks (title, status, priority) VALUES ('Database Setup', 'Pending', 'High');

INSERT INTO project_logs (project_id, log_details, log_type) VALUES (1, 'Initial migration completed', 'System');
INSERT INTO project_logs (project_id, log_details, log_type) VALUES (1, 'User roles defined', 'Security');

CREATE INDEX idx_user_username ON users(username);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_project ON tasks(project_id);
CREATE INDEX idx_task_status ON tasks(status);
CREATE INDEX idx_logs_project ON project_logs(project_id);

ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;

INSERT INTO users (username, email, role, full_name) VALUES ('dev_one', 'dev1@corp.com', 'Developer', 'John Doe');
INSERT INTO users (username, email, role, full_name) VALUES ('dev_two', 'dev2@corp.com', 'Developer', 'Jane Smith');

INSERT INTO tasks (project_id, title, status, priority) VALUES (1, 'API Design', 'Active', 'Critical');
INSERT INTO tasks (project_id, title, status, priority) VALUES (1, 'Frontend Layout', 'Pending', 'Medium');

INSERT INTO task_assignments (task_id, user_id, is_lead) VALUES (1, 2, TRUE);
INSERT INTO task_assignments (task_id, user_id) VALUES (2, 3);

INSERT INTO project_logs (project_id, log_details, log_type) VALUES (1, 'Task API Design assigned to user 2', 'Assignment');
INSERT INTO project_logs (project_id, log_details, log_type) VALUES (1, 'Task Frontend Layout assigned to user 3', 'Assignment');

ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);

COMMIT;