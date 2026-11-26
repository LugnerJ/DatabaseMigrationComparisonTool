DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS alice_user;
DROP ROLE IF EXISTS bob_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    role_name VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assigned_role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    hours_worked NUMERIC(10, 2),
    log_date DATE,
    notes TEXT
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;

CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO alice_user;
GRANT employee_role TO bob_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON users TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON users TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT SELECT ON project_members TO employee_role;
GRANT SELECT, UPDATE(status) ON tasks TO employee_role;
GRANT SELECT, INSERT ON task_comments TO employee_role;
GRANT SELECT, INSERT ON project_assignments TO employee_role;

ALTER TABLE projects ADD COLUMN version_code INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE tasks ADD COLUMN complexity_level INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN approved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(30);

INSERT INTO departments (name, location, internal_code) VALUES ('Engineering', 'New York', 'ENG-001');
INSERT INTO departments (name, location, internal_code) VALUES ('Sales', 'Chicago', 'SAL-001');
INSERT INTO users (username, email, department_id, role_name) VALUES ('admin_user', 'admin@corp.com', 1, 'Admin');
INSERT INTO projects (project_name, description, budget) VALUES ('Alpha Project', 'Core infrastructure', 500000.00);
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Setup DB', 'Open');
INSERT INTO project_assignments (task_id, user_id, hours_worked) VALUES (1, 1, 8.5);

UPDATE projects SET budget = 600000.00 WHERE project_name = 'Alpha Project';
UPDATE tasks SET status = 'In Progress' WHERE title = 'Setup DB';
UPDATE users SET is_active = TRUE WHERE username = 'alice_user';
UPDATE departments SET name = 'Software Engineering' WHERE internal_code = 'ENG-001';
UPDATE task_comments SET comment_text = 'Initial implementation' WHERE id = 1;
UPDATE project_assignments SET approved = TRUE WHERE hours_worked > 5.0;

SELECT count(*) FROM users;
SELECT * FROM projects WHERE budget > 10000;
SELECT * FROM tasks WHERE status = 'Open';
SELECT * FROM departments ORDER BY name ASC;
SELECT * FROM project_members JOIN users ON project_members.user_id = users.id;
SELECT * FROM task_comments WHERE created_at > '2023-01-01';
SELECT * FROM project_assignments WHERE log_date = CURRENT_DATE;
SELECT * FROM projects WHERE end_date IS NULL;
SELECT * FROM tasks WHERE complexity_level > 5;
SELECT * FROM users WHERE email LIKE '%@corp.com';