DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id),
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INT,
    status VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    internal_rating INT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INT REFERENCES employees(id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    deadline TIMESTAMP,
    priority INT,
    progress_percentage INT DEFAULT 0
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    assigned_to INT REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    author_id INT REFERENCES employees(id),
    body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_logs (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    action_type VARCHAR(100),
    old_value VARCHAR(255),
    new_value VARCHAR(255),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT ON task_logs TO project_manager;
GRANT SELECT, INSERT ON project_assignments TO project_manager;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE (is_completed) ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Design', 250000.00);
INSERT INTO employees (department_id, full_name, email, salary) VALUES (1, 'Alice Smith', 'alice@company.com', 85000);
INSERT INTO employees (department_id, full_name, email, salary) VALUES (1, 'Bob Jones', 'bob@company.com', 75000);
INSERT INTO projects (owner_id, title, priority, progress_percentage) VALUES (1, 'Database Migration', 1, 10);
INSERT INTO projects (owner_id, title, priority, progress_percentage) VALUES (1, 'UI Redesign', 2, 0);
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 2, 'Setup Schemas', 10);
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 2, 'Migrate Data', 20);
INSERT INTO task_comments (task_id, author_id, body) VALUES (1, 1, 'Ensure indices are optimized');
INSERT INTO task_comments (task_id, author_id, body) VALUES (2, 2, 'Starting migration scripts');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 2, 'Junior Designer');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(500);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN location VARCHAR(255);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE task_comments ALTER COLUMN body SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN role_name SET DEFAULT 'Member';
INSERT INTO task_logs (task_id, action_type, new_value) VALUES (1, 'CREATE', 'New task initialized');
INSERT INTO task_logs (task_id, action_type, new_value) VALUES (2, 'CREATE', 'New task initialized');
INSERT INTO task_logs (task_id, action_type, new_value) VALUES (1, 'UPDATE', 'Assignee changed to Bob Jones');
INSERT INTO task_logs (task_id, action_type, new_value) VALUES (2, 'UPDATE', 'Status changed to In Progress');
INSERT INTO task_logs (task_id, action_type, new_value) VALUES (1, 'UPDATE', 'Deadline set to 2024-12-31');
INSERT INTO task_logs (task_id, action_type, new_value) VALUES (1, 'UPDATE', 'Priority increased');
INSERT INTO task_logs (task_id, action_type, new_value) VALUES (2, 'UPDATE', 'Description expanded');
INSERT INTO task_logs (task_id, action_type, new_value) VALUES (1, 'UPDATE', 'Completed set to false');
INSERT INTO task_logs (task_id, action_type, new_value) VALUES (2, 'UPDATE', 'Assigned to Bob Jones');
INSERT INTO task_logs (task_id, action_type, new_value) VALUES (1, 'UPDATE', 'Estimated hours set to 10');
INSERT INTO task_logs (task_id, action_type, new_value) VALUES (2, 'UPDATE', 'Estimated hours set to 20');
INSERT INTO task_logs (task_id, action_type, new_value) VALUES (1, 'UPDATE', 'Task reviewed');
INSERT INTO task_logs (task_id, action_type, new_value) VALUES (2, 'UPDATE', 'Task reviewed');
INSERT INTO task_logs (task_id, action_type, new_value) VALUES (1, 'UPDATE', 'Tags updated');
INSERT INTO task_logs (task_id, action_type, new_value) VALUES (2, 'UPDATE', 'Tags updated');
INSERT INTO task_logs (task_id, action_type, new_value) VALUES (1, 'UPDATE', 'Audit log entry created');
INSERT INTO task_logs (task_id, action_type, new_value) VALUES (2, 'UPDATE', 'Audit log entry created');
INSERT INTO task_logs (task_id, action_type, new_value) VALUES (1, 'UPDATE', 'System check passed');
INSERT INTO task_logs (task_id, action_type, new_value) VALUES (2, 'UPDATE', 'System check passed');
INSERT INTO task_logs (task_id, action_type, new_value) VALUES (1, 'UPDATE', 'Access granted');
INSERT INTO task_logs (task_id, action_type, new_value) VALUES (2, 'UPDATE', 'Access granted');
INSERT INTO task_logs (task_id, action_type, new_value) VALUES (1, 'UPDATE', 'Environment initialized');
INSERT INTO task_logs (task_id, action_type, new_value) VALUES (2, 'UPDATE', 'Environment initialized');
INSERT INTO task_logs (task_id, action_type, new_value) VALUES (1, 'UPDATE', 'Database connection established');
INSERT INTO task_logs (task_id, action_type, new_value) VALUES (2, 'UPDATE', 'Database connection established');
INSERT INTO task_logs (task_id, action_type, new_value) VALUES (1, 'UPDATE', 'Query performance optimized');
INSERT INTO task_logs (task_id, action_type, new_value) VALUES (2, 'UPDATE', 'Query performance optimized')