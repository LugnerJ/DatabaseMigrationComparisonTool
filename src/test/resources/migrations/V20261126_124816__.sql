DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INT REFERENCES departments(department_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(50),
    joined_date TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES employees(employee_id),
    status VARCHAR(50)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(200),
    priority INT,
    due_date TIMESTAMP,
    assigned_to INT REFERENCES employees(employee_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    comment_text TEXT,
    created_by INT REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    allocation_percentage INT
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Product', 300000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Alice', 'Smith', 'alice@example.com', 1, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Bob', 'Jones', 'bob@example.com', 1, '2021-03-22');
INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('Database Migration', 'Migrate to Postgres 16', '2023-01-01', 1, 'Active');
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (1, 'Schema Design', 1, 2);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (1, 'Data Import', 2, 2);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'Initial schema looks good.', 1);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'Added index to primary keys.', 2);
INSERT INTO project_assignments (project_id, employee_id, allocation_percentage) VALUES (1, 1, 100);
INSERT INTO project_assignments (project_id, employee_id, allocation_percentage) VALUES (1, 2, 100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(500);
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 1;
ALTER TABLE tasks ADD COLUMN estimated_hours INT;
ALTER TABLE tasks ADD COLUMN actual_hours INT;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_manager_id INT REFERENCES employees(employee_id);
ALTER TABLE team_members ADD COLUMN security_clearance INT;
ALTER TABLE team_members ADD COLUMN supervisor_id INT REFERENCES employees(employee_id);
INSERT INTO departments (name, budget, location) VALUES ('Operations', 100000.00, 'New York');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, phone_number) VALUES ('Charlie', 'Brown', 'charlie@example.com', 2, '2022-05-10', '555-0199');
INSERT INTO projects (title, description, start_date, manager_id, status, priority_level) VALUES ('Cloud Infra', 'AWS to Azure', '2023-06-01', 1, 'Planning', 3);
INSERT INTO tasks (project_id, title, priority, assigned_to, estimated_hours) VALUES (2, 'Networking Setup', 1, 2, 40);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (2, 'Waiting for permissions.', 2);
INSERT INTO project_assignments (project_id, employee_id, allocation_percentage) VALUES (2, 2, 50);
INSERT INTO team_members (employee_id, role, joined_date, security_clearance) VALUES (1, 'Lead', CURRENT_TIMESTAMP, 5);
INSERT INTO team_members (employee_id, role, joined_date, security_clearance) VALUES (2, 'Engineer', CURRENT_TIMESTAMP, 3);
UPDATE employees SET phone_number = '555-0100' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 2;
UPDATE tasks SET actual_hours = 10 WHERE task_id = 1;
UPDATE projects SET status = 'Completed' WHERE project_id = 1;
INSERT INTO departments (name, budget, location) VALUES ('HR', 50000.00, 'Chicago');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Diana', 'Prince', 'diana@example.com', 3, '2023-08-01');
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Open';
ALTER TABLE team_members ALTER COLUMN joined_date SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (2, 'Security Audit', 2, 3);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (3, 'Reviewing compliance', 3);
INSERT INTO project_assignments (project_id, employee_id, allocation_percentage) VALUES (2, 3, 20);
INSERT INTO team_members (employee_id, role, joined_date, security_clearance) VALUES (3, 'Auditor', CURRENT_TIMESTAMP, 4);