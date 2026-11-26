DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS guest_user;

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
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50) DEFAULT 'pending',
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES users(id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_attachments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    file_name VARCHAR(512),
    file_size INTEGER,
    upload_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER guest_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_attachments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_role;

GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
GRANT SELECT, INSERT ON task_attachments TO developer_role;

GRANT SELECT ON projects TO guest_user;
GRANT SELECT ON project_tasks TO guest_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');

INSERT INTO users (username, email, department_id) VALUES ('alice_mgr', 'alice@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob_dev', 'bob@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('charlie_dev', 'charlie@company.com', 1);

INSERT INTO projects (name, budget, start_date, manager_id) VALUES ('Alpha System', 50000.00, '2023-01-01', 1);
INSERT INTO projects (name, budget, start_date, manager_id) VALUES ('Beta Integration', 75000.00, '2023-02-01', 1);

INSERT INTO project_tasks (project_id, title, description, status, priority, assigned_to) VALUES (1, 'Setup DB', 'Initialize schema', 'done', 1, 2);
INSERT INTO project_tasks (project_id, title, description, status, priority, assigned_to) VALUES (1, 'Write Tests', 'Cover API', 'in-progress', 2, 3);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Database schema setup completed successfully.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 3, 'Tests are running slow, checking index performance.');

INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Lead Dev');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 3, 'Junior Dev');

ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN budget_center VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE task_attachments ADD COLUMN file_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_id INTEGER REFERENCES users(id);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE task_attachments ADD COLUMN uploaded_by INTEGER REFERENCES users(id);
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER REFERENCES project_tasks(id);
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(1024);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3,2);