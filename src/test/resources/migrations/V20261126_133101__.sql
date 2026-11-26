DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS viewer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(20) DEFAULT 'active',
    last_login TIMESTAMP,
    preferences TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES users(id),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER viewer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO admin_user;

GRANT SELECT ON departments TO viewer_user;
GRANT SELECT ON users TO viewer_user;
GRANT SELECT ON projects TO viewer_user;
GRANT SELECT ON project_members TO viewer_user;
GRANT SELECT ON project_tasks TO viewer_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 300000.00);
INSERT INTO departments (name, budget) VALUES ('HR', 150000.00);
INSERT INTO departments (name, budget) VALUES ('Finance', 200000.00);

INSERT INTO users (username, email, department_id) VALUES ('alice', 'alice@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob', 'bob@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('charlie', 'charlie@company.com', 2);
INSERT INTO users (username, email, department_id) VALUES ('david', 'david@company.com', 3);
INSERT INTO users (username, email, department_id) VALUES ('eve', 'eve@company.com', 4);

INSERT INTO projects (title, manager_id, priority) VALUES ('Cloud Migration', 1, 3);
INSERT INTO projects (title, manager_id, priority) VALUES ('Brand Refresh', 3, 2);
INSERT INTO projects (title, manager_id, priority) VALUES ('Q4 Sales Drive', 4, 3);
INSERT INTO projects (title, manager_id, priority) VALUES ('Internal Portal', 1, 1);
INSERT INTO projects (title, manager_id, priority) VALUES ('Employee Survey', 5, 1);

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'Coordinator');
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 4, 'Analyst');
INSERT INTO project_members (project_id, user_id, role) VALUES (4, 1, 'Owner');
INSERT INTO project_members (project_id, user_id, role) VALUES (4, 2, 'Contributor');
INSERT INTO project_members (project_id, user_id, role) VALUES (5, 5, 'Manager');

INSERT INTO project_tasks (project_id, assigned_to, description, deadline) VALUES (1, 1, 'Setup environment', '2023-12-01 09:00:00');
INSERT INTO project_tasks (project_id, assigned_to, description, deadline) VALUES (1, 2, 'Migration script', '2023-12-05 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, description, deadline) VALUES (2, 3, 'Design assets', '2023-12-10 12:00:00');
INSERT INTO project_tasks (project_id, assigned_to, description, deadline) VALUES (3, 4, 'Lead report', '2023-12-15 10:00:00');
INSERT INTO project_tasks (project_id, assigned_to, description, deadline) VALUES (4, 2, 'UI cleanup', '2023-12-20 18:00:00');
INSERT INTO project_tasks (project_id, assigned_to, description, deadline) VALUES (5, 5, 'Analyze results', '2023-12-25 15:00:00');

ALTER TABLE users ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'planned';
ALTER TABLE project_tasks ADD COLUMN priority INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity INTEGER;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE project_members ADD COLUMN active BOOLEAN DEFAULT TRUE;

UPDATE users SET status = 'active' WHERE id > 0;
UPDATE projects SET status = 'in-progress' WHERE priority > 2;
UPDATE project_tasks SET complexity = 5 WHERE id > 0;
UPDATE departments SET location = 'Building A' WHERE id % 2 = 0;
UPDATE departments SET location = 'Building B' WHERE id % 2 != 0;
UPDATE project_members SET hours_allocated = 40 WHERE role = 'Lead';
UPDATE project_members SET hours_allocated = 20 WHERE role != 'Lead';
UPDATE users SET preferences = 'dark-mode' WHERE username = 'alice';
UPDATE projects SET category = 'IT' WHERE title LIKE '%Cloud%';
UPDATE projects SET category = 'Creative' WHERE title LIKE '%Brand%';
UPDATE project_tasks SET priority = 2 WHERE complexity > 3;
UPDATE project_tasks SET priority = 1 WHERE complexity <= 3;
UPDATE departments SET description = 'Main tech hub' WHERE name = 'Engineering';
UPDATE departments SET description = 'Core business unit' WHERE name = 'Sales';
UPDATE users SET phone_number = '555-0101' WHERE id = 1;
UPDATE users SET phone_number = '555-0102' WHERE id = 2;
UPDATE users SET phone_number = '555-0103' WHERE id = 3;
UPDATE users SET phone_number = '555-0104' WHERE id = 4;
UPDATE users SET phone_number = '555-0105' WHERE id = 5;
UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '30 days' WHERE status = 'planned';
UPDATE project_tasks SET deadline = CURRENT_TIMESTAMP + INTERVAL '7 days' WHERE is_completed = FALSE;