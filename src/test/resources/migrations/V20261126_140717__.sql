DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_dependencies;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS analyst_user;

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
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'pending'
);

CREATE TABLE task_dependencies (
    task_id INTEGER REFERENCES tasks(id),
    depends_on_task_id INTEGER REFERENCES tasks(id),
    dependency_type VARCHAR(50),
    PRIMARY KEY (task_id, depends_on_task_id)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES users(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON users TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Data Science', 'DS');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');

INSERT INTO users (username, email, department_id) VALUES ('alice_dev', 'alice@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob_data', 'bob@company.com', 2);
INSERT INTO users (username, email, department_id) VALUES ('charlie_mgr', 'charlie@company.com', 1);

INSERT INTO projects (name, budget, start_date, manager_id) VALUES ('Migration Project', 50000.00, '2023-01-01', 3);
INSERT INTO projects (name, budget, start_date, manager_id) VALUES ('Data Warehouse', 75000.00, '2023-02-01', 3);

INSERT INTO tasks (project_id, title, description, priority, status) VALUES (1, 'Setup DB', 'Initialize base tables', 1, 'completed');
INSERT INTO tasks (project_id, title, description, priority, status) VALUES (1, 'Migrate Data', 'Move production data', 2, 'in_progress');
INSERT INTO tasks (project_id, title, description, priority, status) VALUES (2, 'Define Schema', 'Create staging schemas', 1, 'pending');

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial migration setup finished successfully.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 3, 'Please ensure backups are taken before execution.');

INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 2, 'Data Architect');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN status_code VARCHAR(10);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE tasks ADD COLUMN completed_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);

CREATE INDEX idx_task_project ON tasks(project_id);
CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_assignments_user ON project_assignments(user_id);
CREATE INDEX idx_task_status ON tasks(status);
CREATE INDEX idx_project_start ON projects(start_date);
CREATE INDEX idx_users_dept ON users(department_id);
CREATE INDEX idx_task_priority ON tasks(priority);
CREATE INDEX idx_dept_code ON departments(code);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
GRANT SELECT, INSERT ON ALL TABLES IN SCHEMA public TO analyst_user;

ALTER TABLE users RENAME COLUMN joined_date TO date_of_joining;
ALTER TABLE projects RENAME COLUMN manager_id TO primary_contact_id;
ALTER TABLE tasks RENAME COLUMN description TO details;
ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE task_comments RENAME COLUMN comment_text TO body;
ALTER TABLE project_assignments RENAME COLUMN role_name TO job_role;
ALTER TABLE tasks RENAME COLUMN priority TO task_priority;
ALTER TABLE projects RENAME COLUMN budget TO total_budget;
ALTER TABLE users RENAME COLUMN is_active TO status_active;
ALTER TABLE departments RENAME COLUMN code TO dept_code;