DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2)
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    role_type VARCHAR(20) DEFAULT 'member',
    last_login TIMESTAMP,
    bio TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES users(id),
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assigned_role VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    member_id INTEGER REFERENCES project_members(id),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    estimated_hours INTEGER DEFAULT 0
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON users TO project_manager;

GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

ALTER TABLE users ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN IF NOT EXISTS address TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_level INTEGER DEFAULT 5;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS technical_notes TEXT;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS office_location VARCHAR(255);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS head_of_dept VARCHAR(100);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS hourly_rate INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS contract_type VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS edited_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS status_update VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS priority_override INTEGER;

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 100000.00);
INSERT INTO departments (name, code, budget) VALUES ('Finance', 'FIN', 300000.00);
INSERT INTO departments (name, code, budget) VALUES ('Operations', 'OPS', 450000.00);

INSERT INTO users (username, email, dept_id, bio) VALUES ('alice_mgr', 'alice@company.com', 1, 'Senior Project Manager');
INSERT INTO users (username, email, dept_id, bio) VALUES ('bob_dev', 'bob@company.com', 1, 'Lead Software Developer');
INSERT INTO users (username, email, dept_id, bio) VALUES ('charlie_hr', 'charlie@company.com', 3, 'HR Specialist');

INSERT INTO projects (project_name, manager_id, start_date, status) VALUES ('Cloud Migration', 1, '2023-01-01', 'active');
INSERT INTO projects (project_name, manager_id, start_date, status) VALUES ('Marketing Campaign', 1, '2023-05-15', 'planned');

INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Database Schema Design', 'Design the new database schema for v2', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'API Documentation', 'Write Swagger documentation for endpoints', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (2, 'Social Media Setup', 'Configure corporate social accounts', 3);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Initial schema draft uploaded');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Looks good, please finalize');

INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (2, 2, 'Consultant');

INSERT INTO project_assignments (task_id, member_id, estimated_hours) VALUES (1, 1, 40);
INSERT INTO project_assignments (task_id, member_id, estimated_hours) VALUES (2, 1, 20);

UPDATE users SET bio = 'Project Manager with 10 years experience' WHERE username = 'alice_mgr';
UPDATE projects SET status = 'completed' WHERE id = 1 AND status = 'active';
UPDATE project_tasks SET priority = 5 WHERE priority = 1;

INSERT INTO departments (name, code, budget) VALUES ('R&D', 'RD1', 999999.99);
INSERT INTO departments (name, code, budget) VALUES ('Legal', 'LEG', 150000.00);
INSERT INTO departments (name, code, budget) VALUES ('Support', 'SUP', 200000.00);
INSERT INTO departments (name, code, budget) VALUES ('Sales', 'SAL', 400000.00);
INSERT INTO departments (name, code, budget) VALUES ('Logistics', 'LOG', 350000.00);