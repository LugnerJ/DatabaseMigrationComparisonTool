DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS manager_role;
DROP USER IF EXISTS intern_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    joined_date DATE DEFAULT CURRENT_DATE,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_title VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    created_by INTEGER REFERENCES users(user_id)
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    hours_allocated NUMERIC(10, 2),
    notes TEXT
);
CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON users TO analyst_role;
GRANT SELECT, INSERT ON project_tasks TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO analyst_role;
GRANT ALL PRIVILEGES ON projects TO manager_role;
GRANT ALL PRIVILEGES ON project_tasks TO manager_role;
GRANT ALL PRIVILEGES ON project_assignments TO manager_role;
GRANT manager_role TO intern_user;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN office_room_number INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN cost_center_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(50);
ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(100);
ALTER TABLE departments ALTER COLUMN dept_name TYPE VARCHAR(300);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(500);
ALTER TABLE project_tasks ALTER COLUMN task_description TYPE VARCHAR(2000);
INSERT INTO departments (dept_id, dept_name, location, budget, created_at, is_active, internal_code) VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, TRUE, 'ENG001');
INSERT INTO departments (dept_id, dept_name, location, budget, created_at, is_active, internal_code) VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP, TRUE, 'MKT001');
INSERT INTO users (user_id, username, email, dept_id) VALUES (1, 'admin_user', 'admin@example.com', 1);
INSERT INTO users (user_id, username, email, dept_id) VALUES (2, 'analyst_one', 'analyst1@example.com', 2);
INSERT INTO projects (project_id, project_name, manager_id, status) VALUES (101, 'Cloud Migration', 1, 'In Progress');
INSERT INTO project_tasks (task_id, project_id, task_description, priority) VALUES (1001, 101, 'Setup Database', 1);
INSERT INTO task_comments (comment_id, task_id, user_id, comment_text) VALUES (5001, 1001, 1, 'Initial setup started');
INSERT INTO project_assignments (assignment_id, task_id, user_id, hours_allocated) VALUES (9001, 1001, 2, 40.00)