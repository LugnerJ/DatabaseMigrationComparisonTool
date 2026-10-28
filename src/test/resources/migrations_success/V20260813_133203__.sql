DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS staff_member;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary INTEGER,
    hire_date DATE,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_member WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON departments TO staff_member;
GRANT SELECT ON employees TO staff_member;
GRANT SELECT, UPDATE ON tasks TO staff_member;
GRANT SELECT, INSERT ON task_comments TO staff_member;
INSERT INTO departments (name, code, budget, location) VALUES ('Engineering', 'ENG', 500000.00, 'Building A');
INSERT INTO departments (name, code, budget, location) VALUES ('Human Resources', 'HR', 100000.00, 'Building B');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 85000, '2022-01-15');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 75000, '2022-02-20');
INSERT INTO projects (title, description, status, priority) VALUES ('Cloud Migration', 'Moving infra to cloud', 'in-progress', 2);
INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (1, 'Setup VPC', 1, '2023-12-01 17:00:00', 40);
INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (1, 'Configure Load Balancer', 2, '2023-12-15 17:00:00', 20);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial setup complete');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Pending security review');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Cloud Engineer');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_mail_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER DEFAULT 100;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN block_reason TEXT;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'new';
ALTER TABLE tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE employees RENAME COLUMN hire_date TO joined_at;
ALTER TABLE projects RENAME COLUMN title TO project_name;
ALTER TABLE tasks RENAME COLUMN estimated_hours TO man_hours;
ALTER TABLE departments RENAME COLUMN location TO building_site;
ALTER TABLE task_comments RENAME COLUMN comment_text TO body;
ALTER TABLE project_assignments RENAME COLUMN role_name TO designation;
ALTER TABLE employees RENAME TO staff_registry;
ALTER TABLE staff_registry RENAME TO employees;
ALTER TABLE projects RENAME TO project_master;
ALTER TABLE project_master RENAME TO projects;
ALTER TABLE tasks RENAME TO task_list;
ALTER TABLE task_list RENAME TO tasks;
ALTER TABLE task_comments RENAME TO feedback_logs;
ALTER TABLE feedback_logs RENAME TO task_comments;
ALTER TABLE project_assignments RENAME TO team_allocations;
ALTER TABLE team_allocations RENAME TO project_assignments;
INSERT INTO projects (project_name, description, status, priority, category) VALUES ('Security Audit', 'Reviewing compliance', 'new', 3, 'Security');
INSERT INTO tasks (project_id, title, assigned_to, due_date, man_hours, severity) VALUES (2, 'Scan Ports', 1, '2024-01-10 09:00:00', 10, 'High');
INSERT INTO tasks (project_id, title, assigned_to, due_date, man_hours, severity) VALUES (2, 'Review Logs', 2, '2024-01-12 09:00:00', 15, 'Medium');
INSERT INTO task_comments (task_id, author_id, body) VALUES (3, 1, 'Starting scan now');
INSERT INTO task_comments (task_id, author_id, body) VALUES (4, 2, 'Found potential anomalies');
INSERT INTO project_assignments (project_id, employee_id, designation, allocation_percentage) VALUES (2, 1, 'Senior Auditor', 50);
INSERT INTO project_assignments (project_id, employee_id, designation, allocation_percentage) VALUES (2, 2, 'Junior Auditor', 50);
UPDATE employees SET salary = salary + 5000 WHERE department_id = 1;
UPDATE projects SET status = 'completed' WHERE project_name = 'Cloud Migration';
UPDATE tasks SET is_completed = TRUE WHERE project_id = 1;
UPDATE task_comments SET is_flagged = FALSE WHERE author_id = 1;
UPDATE project_assignments SET allocation_percentage = 100 WHERE designation = 'Lead Architect';
UPDATE departments SET budget = budget * 1.05 WHERE code = 'ENG';
UPDATE employees SET active = FALSE WHERE first_name = 'Placeholder';
UPDATE projects SET priority = 1 WHERE priority > 5;
UPDATE tasks SET severity = 'Low' WHERE severity IS NULL;
UPDATE task_comments SET body = 'Updated: ' || body WHERE author_id = 2;