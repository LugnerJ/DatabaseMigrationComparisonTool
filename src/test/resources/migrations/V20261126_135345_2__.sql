DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS company_meta;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_role;
DROP ROLE IF EXISTS guest_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    role_type VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    deadline DATE,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assignment_date DATE,
    role_description TEXT,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    priority_level INTEGER,
    status VARCHAR(50)
);

CREATE TABLE company_meta (
    key VARCHAR(50) PRIMARY KEY,
    value TEXT,
    last_updated TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE staff_role;
CREATE USER guest_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO guest_user;
GRANT SELECT, INSERT, UPDATE ON departments, employees, projects TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO staff_role;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('HR', 100000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Legal', 150000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john@company.com', 1, 80000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane@company.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Brown', 'bob@company.com', 2, 60000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Davis', 'alice@company.com', 2, 62000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Wilson', 'charlie@company.com', 3, 55000);

INSERT INTO projects (title, description, department_id) VALUES ('Alpha', 'Core infrastructure migration', 1);
INSERT INTO projects (title, description, department_id) VALUES ('Beta', 'Market research campaign', 2);
INSERT INTO projects (title, description, department_id) VALUES ('Gamma', 'Recruitment drive', 3);
INSERT INTO projects (title, description, department_id) VALUES ('Delta', 'Sales expansion', 4);
INSERT INTO projects (title, description, department_id) VALUES ('Epsilon', 'Compliance audit', 5);

INSERT INTO project_tasks (project_id, task_name, estimated_hours, priority_level, status) VALUES (1, 'Server Setup', 40, 1, 'In Progress');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, priority_level, status) VALUES (1, 'Database Refactor', 80, 1, 'Pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, priority_level, status) VALUES (2, 'Ad Campaign', 20, 2, 'Completed');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, priority_level, status) VALUES (3, 'Interviewing', 100, 3, 'In Progress');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, priority_level, status) VALUES (4, 'Lead Generation', 60, 2, 'Pending');

INSERT INTO company_meta (key, value, last_updated) VALUES ('version', '1.0.0', CURRENT_TIMESTAMP);
INSERT INTO company_meta (key, value, last_updated) VALUES ('environment', 'production', CURRENT_TIMESTAMP);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN priority INTEGER;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;

UPDATE departments SET description = 'Main engineering hub' WHERE name = 'Engineering';
UPDATE departments SET description = 'Marketing and branding' WHERE name = 'Marketing';
UPDATE departments SET description = 'Human resources department' WHERE name = 'HR';
UPDATE departments SET description = 'Sales department' WHERE name = 'Sales';
UPDATE departments SET description = 'Legal and compliance' WHERE name = 'Legal';

UPDATE projects SET priority = 1 WHERE title = 'Alpha';
UPDATE projects SET priority = 2 WHERE title = 'Beta';
UPDATE projects SET priority = 3 WHERE title = 'Gamma';
UPDATE projects SET priority = 4 WHERE title = 'Delta';
UPDATE projects SET priority = 5 WHERE title = 'Epsilon';

UPDATE project_tasks SET due_date = CURRENT_DATE + INTERVAL '7 days' WHERE priority_level = 1;
UPDATE project_tasks SET due_date = CURRENT_DATE + INTERVAL '14 days' WHERE priority_level = 2;
UPDATE project_tasks SET due_date = CURRENT_DATE + INTERVAL '30 days' WHERE priority_level = 3;

GRANT manager_role TO guest_user;
GRANT staff_role TO guest_user;

INSERT INTO project_members (project_id, employee_id, assignment_date, role_description) VALUES (1, 1, CURRENT_DATE, 'Lead Developer');
INSERT INTO project_members (project_id, employee_id, assignment_date, role_description) VALUES (1, 2, CURRENT_DATE, 'System Architect');
INSERT INTO project_members (project_id, employee_id, assignment_date, role_description) VALUES (2, 3, CURRENT_DATE, 'Marketing Lead');
INSERT INTO project_members (project_id, employee_id, assignment_date, role_description) VALUES (3, 5, CURRENT_DATE, 'HR Coordinator');