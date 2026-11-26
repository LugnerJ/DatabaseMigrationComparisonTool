DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP USER IF EXISTS alice_dev;
DROP USER IF EXISTS bob_mgr;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    owner_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    status VARCHAR(50),
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_attachments (
    attachment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    file_path VARCHAR(500),
    file_type VARCHAR(50),
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER alice_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_mgr WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;

GRANT developer_role TO alice_dev;
GRANT manager_role TO bob_mgr;

INSERT INTO departments (department_name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (department_name, budget) VALUES ('Marketing', 250000.00);

INSERT INTO users (username, email, department_id) VALUES ('alice_dev', 'alice@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob_mgr', 'bob@company.com', 1);

INSERT INTO projects (project_name, start_date, owner_id) VALUES ('Alpha', '2023-01-01', 2);
INSERT INTO projects (project_name, start_date, owner_id) VALUES ('Beta', '2023-02-01', 2);

INSERT INTO tasks (project_id, title, priority, status) VALUES (1, 'Setup DB', 1, 'In Progress');
INSERT INTO tasks (project_id, title, priority, status) VALUES (1, 'Configure CI', 2, 'Open');

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial migration created');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Waiting for credentials');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN location VARCHAR(200);
ALTER TABLE task_attachments ADD COLUMN file_size_bytes INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;

CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_users_dept ON users(department_id);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_projects_owner ON projects(owner_id);

INSERT INTO departments (department_name, budget, location) VALUES ('HR', 100000.00, 'Building A');
INSERT INTO departments (department_name, budget, location) VALUES ('Finance', 300000.00, 'Building B');
INSERT INTO departments (department_name, budget, location) VALUES ('Sales', 200000.00, 'Building C');
INSERT INTO departments (department_name, budget, location) VALUES ('R&D', 800000.00, 'Building D');
INSERT INTO departments (department_name, budget, location) VALUES ('Ops', 150000.00, 'Building E');

INSERT INTO users (username, email, department_id) VALUES ('user1', 'u1@comp.com', 2);
INSERT INTO users (username, email, department_id) VALUES ('user2', 'u2@comp.com', 3);
INSERT INTO users (username, email, department_id) VALUES ('user3', 'u3@comp.com', 4);
INSERT INTO users (username, email, department_id) VALUES ('user4', 'u4@comp.com', 5);
INSERT INTO users (username, email, department_id) VALUES ('user5', 'u5@comp.com', 6);

INSERT INTO projects (project_name, start_date, owner_id) VALUES ('Gamma', '2023-03-01', 3);
INSERT INTO projects (project_name, start_date, owner_id) VALUES ('Delta', '2023-04-01', 4);
INSERT INTO projects (project_name, start_date, owner_id) VALUES ('Epsilon', '2023-05-01', 5);
INSERT INTO projects (project_name, start_date, owner_id) VALUES ('Zeta', '2023-06-01', 6);
INSERT INTO projects (project_name, start_date, owner_id) VALUES ('Eta', '2023-07-01', 7);

INSERT INTO tasks (project_id, title, priority, status) VALUES (3, 'T1', 1, 'Done');
INSERT INTO tasks (project_id, title, priority, status) VALUES (4, 'T2', 2, 'Open');
INSERT INTO tasks (project_id, title, priority, status) VALUES (5, 'T3', 3, 'In Progress');
INSERT INTO tasks (project_id, title, priority, status) VALUES (6, 'T4', 1, 'Done');
INSERT INTO tasks (project_id, title, priority, status) VALUES (7, 'T5', 2, 'Open');

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'Done');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 4, 'Working');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 5, 'Busy');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (6, 6, 'Clear');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (7, 7, 'Pending');