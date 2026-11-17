DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_audit_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    manager_id INTEGER REFERENCES users(id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(100)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES users(id)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_audit_logs (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    action_performed VARCHAR(255),
    performed_by INTEGER REFERENCES users(id),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    allocation_percentage INTEGER,
    assignment_start_date DATE,
    assignment_end_date DATE
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');

INSERT INTO users (username, email, department_id) VALUES ('alice_eng', 'alice@example.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob_hr', 'bob@example.com', 2);
INSERT INTO users (username, email, department_id) VALUES ('charlie_fin', 'charlie@example.com', 3);
INSERT INTO users (username, email, department_id) VALUES ('david_mkt', 'david@example.com', 4);
INSERT INTO users (username, email, department_id) VALUES ('eve_ops', 'eve@example.com', 5);

INSERT INTO projects (name, description, manager_id, budget) VALUES ('Cloud Migration', 'Migrating to AWS', 1, 50000.00);
INSERT INTO projects (name, description, manager_id, budget) VALUES ('Office Renovation', 'Redesigning lobby', 2, 25000.00);

INSERT INTO tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Setup VPC', 1, 'In Progress', 1);
INSERT INTO tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Deploy Database', 2, 'Pending', 1);
INSERT INTO tasks (project_id, title, priority, status, assigned_to) VALUES (2, 'Paint Walls', 3, 'Open', 5);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'VPC initialized successfully');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Security groups pending');

INSERT INTO task_audit_logs (task_id, action_performed, performed_by) VALUES (1, 'Task Created', 1);
INSERT INTO task_audit_logs (task_id, action_performed, performed_by) VALUES (1, 'Status Updated', 1);

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Finance Oversight');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Project Coordinator');

INSERT INTO project_assignments (project_id, user_id, allocation_percentage, assignment_start_date) VALUES (1, 1, 100, '2023-01-01');
INSERT INTO project_assignments (project_id, user_id, allocation_percentage, assignment_start_date) VALUES (2, 5, 50, '2023-02-01');

ALTER TABLE projects ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN budget_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN exit_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_audit_logs ADD COLUMN previous_value TEXT;
ALTER TABLE task_audit_logs ADD COLUMN new_value TEXT;
ALTER TABLE project_assignments ADD COLUMN skill_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;