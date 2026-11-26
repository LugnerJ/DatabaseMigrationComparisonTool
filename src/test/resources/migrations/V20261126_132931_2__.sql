DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    department_code VARCHAR(10)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_role VARCHAR(100)
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON users TO project_manager;
GRANT SELECT ON project_members TO project_manager;
GRANT SELECT, INSERT ON task_assignments TO developer_user;
GRANT SELECT ON tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;

ALTER TABLE users ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE users ADD COLUMN address_line2 VARCHAR(255);
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE project_members ADD COLUMN join_date DATE;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;

INSERT INTO users (username, email, role) VALUES ('admin', 'admin@corp.com', 'admin');
INSERT INTO projects (project_name, status, budget) VALUES ('Apollo', 'in-progress', 50000.00);
INSERT INTO projects (project_name, status, budget) VALUES ('Zeus', 'planned', 75000.00);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Database Schema Setup', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'API Integration', 2);
INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (1, 1, 'Lead');

UPDATE users SET last_login_ip = '127.0.0.1' WHERE username = 'admin';
UPDATE projects SET description = 'Main cloud infrastructure project' WHERE project_name = 'Apollo';
UPDATE tasks SET estimated_hours = 40 WHERE title = 'Database Schema Setup';
UPDATE tasks SET actual_hours = 35 WHERE title = 'Database Schema Setup';

ALTER TABLE users ADD COLUMN employee_id INTEGER;
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE task_assignments ADD COLUMN comment TEXT;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;

INSERT INTO users (username, email, role) VALUES ('dev_one', 'dev1@corp.com', 'dev');
INSERT INTO users (username, email, role) VALUES ('dev_two', 'dev2@corp.com', 'dev');
INSERT INTO projects (project_name, status, budget) VALUES ('Hermes', 'complete', 10000.00);
INSERT INTO tasks (project_id, title, priority) VALUES (2, 'Frontend Mockups', 3);
INSERT INTO task_assignments (task_id, user_id, comment) VALUES (1, 2, 'Starting work on schema');

ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN currency VARCHAR(3);
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE users ADD COLUMN profile_summary TEXT;
ALTER TABLE users ADD COLUMN skills TEXT;

UPDATE projects SET manager_id = 1 WHERE project_name = 'Apollo';
UPDATE projects SET currency = 'USD' WHERE project_name = 'Apollo';
UPDATE tasks SET category = 'Backend' WHERE title = 'Database Schema Setup';
UPDATE users SET skills = 'SQL, Java, Python' WHERE username = 'admin';
UPDATE project_members SET is_lead = TRUE WHERE assigned_role = 'Lead';

ALTER TABLE users ADD COLUMN salary_bracket INTEGER;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN bug_severity VARCHAR(20);
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN contact_phone VARCHAR(20);

INSERT INTO projects (project_name, status, budget, internal_code) VALUES ('Atlas', 'on-hold', 20000.00, 'ATL-01');
INSERT INTO tasks (project_id, title, priority, category) VALUES (3, 'Review Legacy Code', 1, 'Maintenance');
INSERT INTO task_assignments (task_id, user_id, comment) VALUES (3, 3, 'Initial audit completed');

ALTER TABLE users ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE tasks ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE project_members ADD COLUMN department_name VARCHAR(100);

UPDATE tasks SET last_updated_by = 'admin' WHERE title = 'Database Schema Setup';
UPDATE projects SET launch_date = '2024-12-01' WHERE project_name = 'Apollo';
UPDATE users SET profile_summary = 'Senior Backend Engineer' WHERE username = 'admin';
UPDATE tasks SET bug_severity = 'Critical' WHERE title = 'Database Schema Setup';