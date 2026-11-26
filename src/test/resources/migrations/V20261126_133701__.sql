DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS viewer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    due_date DATE,
    priority INTEGER,
    description TEXT
);

CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    milestone_name VARCHAR(255),
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(20),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    username VARCHAR(100)
);

CREATE TABLE employee_performance (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role VARCHAR(100)
);

CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER viewer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_performance TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO admin_user;

GRANT SELECT ON departments TO viewer_user;
GRANT SELECT ON employees TO viewer_user;
GRANT SELECT ON projects TO viewer_user;
GRANT SELECT ON project_tasks TO viewer_user;
GRANT SELECT ON project_milestones TO viewer_user;
GRANT SELECT ON audit_logs TO viewer_user;
GRANT SELECT ON employee_performance TO viewer_user;
GRANT SELECT ON project_assignments TO viewer_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000, 'Building B');

INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000, 'Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 95000, 'Senior Developer');

INSERT INTO projects (project_name, start_date, end_date, department_id, status) VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 1, 'In Progress');
INSERT INTO projects (project_name, start_date, end_date, department_id, status) VALUES ('Brand Refresh', '2024-03-01', '2024-06-01', 2, 'Planning');

INSERT INTO project_tasks (project_id, task_name, due_date, priority, description) VALUES (1, 'Setup VPC', '2024-01-15', 1, 'Initial Network Configuration');
INSERT INTO project_tasks (project_id, task_name, due_date, priority, description) VALUES (1, 'Deploy DB', '2024-02-01', 2, 'Migration of database instances');

INSERT INTO project_milestones (project_id, milestone_name, completed) VALUES (1, 'Architecture Approval', TRUE);
INSERT INTO project_milestones (project_id, milestone_name, completed) VALUES (1, 'VPC Setup', FALSE);

INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (1, '2024-01-10', 5, 'Excellent performance on initial setup');
INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (2, '2024-01-10', 5, 'Strong leadership');

INSERT INTO project_assignments (employee_id, project_id, role) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (2, 1, 'Technical Architect');

INSERT INTO audit_logs (table_name, action_type, username) VALUES ('employees', 'INSERT', 'admin_user');
INSERT INTO audit_logs (table_name, action_type, username) VALUES ('projects', 'INSERT', 'admin_user');

ALTER TABLE departments ADD COLUMN IF NOT EXISTS active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS office_floor INTEGER;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS manager_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS estimated_hours INTEGER;
ALTER TABLE employee_performance ADD COLUMN IF NOT EXISTS reviewer_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS hours_allocated INTEGER;

UPDATE departments SET active = TRUE WHERE budget > 0;
UPDATE employees SET phone_number = '555-0101' WHERE email = 'john.doe@corp.com';
UPDATE projects SET priority_level = 2 WHERE status = 'In Progress';
UPDATE employees SET office_floor = 2 WHERE job_title = 'Developer';
UPDATE departments SET manager_id = 1 WHERE name = 'Engineering';
UPDATE projects SET manager_id = 2 WHERE project_name = 'Cloud Migration';
UPDATE project_tasks SET estimated_hours = 40 WHERE priority = 1;
UPDATE employee_performance SET reviewer_id = 2 WHERE rating = 5;
UPDATE audit_logs SET ip_address = '127.0.0.1' WHERE action_type = 'INSERT';
UPDATE project_assignments SET hours_allocated = 20 WHERE role = 'Lead Engineer'