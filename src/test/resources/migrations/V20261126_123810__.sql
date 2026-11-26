DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(20) DEFAULT 'pending',
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP,
    priority INTEGER DEFAULT 1
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES users(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    allocated_hours INTEGER DEFAULT 0,
    assignment_date DATE DEFAULT CURRENT_DATE
);
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON users TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO users (username, email, department_id) VALUES ('alice_eng', 'alice@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob_mkt', 'bob@company.com', 2);
INSERT INTO projects (title, description, manager_id) VALUES ('Database Migration', 'Migrating systems to PG16', 1);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (1, 'Setup Schema', 1);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (1, 'Migrate Data', 1);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (1, 'Verify Integrity', 1);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Schema created successfully');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 1, 'Data migration in progress');
INSERT INTO project_assignments (project_id, user_id, allocated_hours) VALUES (1, 1, 40);
INSERT INTO project_assignments (project_id, user_id, allocated_hours) VALUES (1, 2, 10);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20) DEFAULT 'low';
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN approved BOOLEAN DEFAULT FALSE;
ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN title TYPE VARCHAR(500);
ALTER TABLE tasks ALTER COLUMN title TYPE VARCHAR(500);
ALTER TABLE departments ALTER COLUMN name TYPE VARCHAR(300);
ALTER TABLE task_comments ALTER COLUMN content TYPE TEXT;
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');
INSERT INTO departments (name, code) VALUES ('Sales', 'SALES');
INSERT INTO users (username, email, department_id) VALUES ('hr_user', 'hr@company.com', 3);
INSERT INTO users (username, email, department_id) VALUES ('fin_user', 'fin@company.com', 4);
INSERT INTO users (username, email, department_id) VALUES ('ops_user', 'ops@company.com', 5);
INSERT INTO projects (title, description, manager_id) VALUES ('Q3 Audit', 'Quarterly financial audit', 2);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (2, 'Gather Documents', 4);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (2, 'Review Ledger', 4);
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 4, 'Ledger review started');
INSERT INTO task_comments (task_id, author_id, content) VALUES (5, 4, 'Ready for approval');
INSERT INTO project_assignments (project_id, user_id, allocated_hours) VALUES (2, 4, 25);
INSERT INTO project_assignments (project_id, user_id, allocated_hours) VALUES (2, 5, 15);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (1, 'Final Cleanup', 1);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (2, 'Submit Report', 4);
INSERT INTO task_comments (task_id, author_id, content) VALUES (6, 1, 'Cleanup done');
INSERT INTO task_comments (task_id, author_id, content) VALUES (7, 4, 'Report submitted');
INSERT INTO project_assignments (project_id, user_id, allocated_hours) VALUES (1, 5, 5);
INSERT INTO project_assignments (project_id, user_id, allocated_hours) VALUES (2, 3, 5);
INSERT INTO departments (name, code) VALUES ('Support', 'SUP');
INSERT INTO users (username, email, department_id) VALUES ('sup_user', 'sup@company.com', 7);
INSERT INTO projects (title, description, manager_id) VALUES ('Support Portal', 'New support ticketing system', 6);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (3, 'UI Design', 6);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (3, 'Backend API', 1);
INSERT INTO task_comments (task_id, author_id, content) VALUES (8, 6, 'UI design wireframes ready');
INSERT INTO task_comments (task_id, author_id, content) VALUES (9, 1, 'API documentation ongoing');
INSERT INTO project_assignments (project_id, user_id, allocated_hours) VALUES (3, 6, 20);
INSERT INTO project_assignments (project_id, user_id, allocated_hours) VALUES (3, 1, 20);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (3, 'Database Setup', 1);
INSERT INTO task_comments (task_id, author_id, content) VALUES (10, 1, 'Postgres setup initiated');
INSERT INTO project_assignments (project_id, user_id, allocated_hours) VALUES (3, 5, 10);
UPDATE users SET is_active = FALSE WHERE username = 'hr_user';
UPDATE projects SET priority_level = 1 WHERE title = 'Database Migration';
UPDATE tasks SET status = 'completed' WHERE id = 1;
UPDATE task_comments SET is_flagged = TRUE WHERE content LIKE '%error%';
UPDATE departments SET office_location = 'Building A' WHERE code = 'ENG';
UPDATE departments SET office_location = 'Building B' WHERE code = 'MKT';
UPDATE departments SET office_location = 'Building C' WHERE code = 'HR';
UPDATE departments SET office_location = 'Building D' WHERE code = 'FIN';
UPDATE departments SET office_location = 'Building E' WHERE code = 'OPS';
UPDATE departments SET office_location = 'Building F' WHERE code = 'SUP';
UPDATE tasks SET severity = 'high' WHERE priority > 5;
UPDATE project_assignments SET approved = TRUE WHERE allocated_hours > 10;
COMMIT;