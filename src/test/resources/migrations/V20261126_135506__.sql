DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    performance_score INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    deadline DATE,
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255),
    description TEXT,
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    commenter_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assignment_date DATE
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('HR', 100000.00, 'Building C');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 95000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, 75000.00);

INSERT INTO projects (project_name, status, priority_level) VALUES ('Cloud Migration', 'In Progress', 1);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Mobile App', 'Planning', 2);

INSERT INTO tasks (project_id, title, estimated_hours) VALUES (1, 'Database Schema Design', 40);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (1, 'API Integration', 80);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (2, 'UI Mockups', 20);

INSERT INTO task_comments (task_id, comment_text, commenter_name) VALUES (1, 'Initial design looks good.', 'Manager');
INSERT INTO task_comments (task_id, comment_text, commenter_name) VALUES (1, 'Need more storage capacity defined.', 'Senior Dev');

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Backend Dev');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'UX Designer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;

UPDATE employees SET salary = salary * 1.05 WHERE performance_score > 8;
UPDATE projects SET status = 'Completed' WHERE deadline < CURRENT_DATE;
UPDATE tasks SET actual_hours = estimated_hours WHERE actual_hours IS NULL;
UPDATE departments SET budget = budget * 1.10 WHERE name = 'Engineering';

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Wilson', 'bob.wilson@corp.com', 3, 65000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Davis', 'charlie.davis@corp.com', 2, 72000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Eve', 'Miller', 'eve.miller@corp.com', 1, 98000.00);

INSERT INTO projects (project_name, status, priority_level) VALUES ('Cyber Security Audit', 'Pending', 1);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Onboarding Portal', 'Active', 3);

INSERT INTO task_comments (task_id, comment_text, commenter_name) VALUES (2, 'Waiting for API docs.', 'Backend Dev');
INSERT INTO task_comments (task_id, comment_text, commenter_name) VALUES (3, 'Colors are too bright.', 'Manager');

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 2, 'Security Analyst');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (4, 3, 'Project Coordinator');