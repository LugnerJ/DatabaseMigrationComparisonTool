DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS report_viewer;
DROP ROLE IF EXISTS data_editor;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    location_city VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    summary TEXT,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    author_id INTEGER REFERENCES employees(id)
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE report_viewer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE data_editor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO report_viewer;
GRANT SELECT ON employees TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON tasks TO report_viewer;
GRANT SELECT ON task_comments TO report_viewer;
GRANT SELECT ON project_assignments TO report_viewer;
GRANT SELECT, INSERT, UPDATE ON departments TO data_editor;
GRANT SELECT, INSERT, UPDATE ON employees TO data_editor;
GRANT SELECT, INSERT, UPDATE ON projects TO data_editor;
GRANT SELECT, INSERT, UPDATE ON tasks TO data_editor;
GRANT SELECT, INSERT, UPDATE ON task_comments TO data_editor;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO data_editor;
ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(512);
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
INSERT INTO departments (name, code, budget, location_city) VALUES ('Engineering', 'ENG', 500000.00, 'New York');
INSERT INTO departments (name, code, budget, location_city) VALUES ('Human Resources', 'HR', 150000.00, 'London');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2022-01-15', 85000, 'Software Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2, '2021-03-22', 75000, 'HR Specialist');
INSERT INTO projects (title, description, start_date, status, cost_center) VALUES ('Cloud Migration', 'Move servers to cloud', '2023-01-01', 'In Progress', 'CC-99');
INSERT INTO tasks (project_id, assigned_to, summary, due_date, estimated_hours) VALUES (1, 1, 'Configure VPC', '2023-06-01', 40);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial setup complete', 1);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
UPDATE employees SET salary = salary + 5000 WHERE department_id = 1;
UPDATE projects SET status = 'Completed' WHERE id = 1 AND end_date < CURRENT_DATE;
UPDATE tasks SET completed = TRUE WHERE actual_hours <= estimated_hours;
INSERT INTO departments (name, code, budget, location_city) VALUES ('Sales', 'SAL', 300000.00, 'Berlin');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Alice', 'Brown', 'alice.b@corp.com', 3, '2023-05-10', 65000, 'Sales Representative');
INSERT INTO projects (title, description, start_date, status, cost_center) VALUES ('Marketing Campaign', 'Q3 Launch', '2023-07-01', 'Planned', 'CC-101');
INSERT INTO tasks (project_id, assigned_to, summary, due_date, estimated_hours) VALUES (2, 2, 'Design Flyers', '2023-07-15', 20);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Waiting for assets', 2);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 2, 'Project Manager');
UPDATE employees SET job_title = 'Senior Software Engineer' WHERE first_name = 'John' AND last_name = 'Doe';
UPDATE departments SET budget = budget * 1.1 WHERE code = 'ENG';
INSERT INTO departments (name, code, budget, location_city) VALUES ('Finance', 'FIN', 400000.00, 'Tokyo');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Bob', 'Wilson', 'bob.w@corp.com', 4, '2020-09-12', 95000, 'Financial Analyst');
INSERT INTO projects (title, description, start_date, status, cost_center) VALUES ('Budget Audit', 'Annual review', '2023-08-01', 'Planned', 'CC-202');
INSERT INTO tasks (project_id, assigned_to, summary, due_date, estimated_hours) VALUES (3, 3, 'Collate reports', '2023-08-30', 60);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'Needs manager approval', 3);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 3, 'Auditor');
UPDATE projects SET status = 'Active' WHERE status = 'Planned' AND start_date <= CURRENT_DATE;
UPDATE tasks SET tags = ARRAY['urgent', 'finance'] WHERE id = 3;
UPDATE employees SET phone_number = '555-0101' WHERE email = 'john.doe@corp.com';
UPDATE employees SET phone_number = '555-0102' WHERE email = 'jane.smith@corp.com';
UPDATE employees SET phone_number = '555-0103' WHERE email = 'alice.b@corp.com';
UPDATE employees SET phone_number = '555-0104' WHERE email = 'bob.w@corp.com';
UPDATE departments SET region = 'North America' WHERE location_city = 'New York';
UPDATE departments SET region = 'Europe' WHERE location_city IN ('London', 'Berlin');
UPDATE departments SET region = 'Asia' WHERE location_city = 'Tokyo';
UPDATE projects SET documentation_url = 'https://docs.corp.com/p1' WHERE id = 1;
UPDATE projects SET documentation_url = 'https://docs.corp.com/p2' WHERE id = 2;
UPDATE projects SET documentation_url = 'https://docs.corp.com/p3' WHERE id = 3;
UPDATE tasks SET review_required = TRUE WHERE id = 1;
UPDATE tasks SET review_required = FALSE WHERE id = 2;
UPDATE tasks SET review_required = TRUE WHERE id = 3;
DELETE FROM task_comments WHERE id = 999;
DELETE FROM project_assignments WHERE id = 999;
DELETE FROM tasks WHERE id = 999;
DELETE FROM projects WHERE id = 999;
DELETE FROM employees WHERE id = 999;
DELETE FROM departments WHERE id = 999;
INSERT INTO departments (name, code, budget, location_city, region) VALUES ('Operations', 'OPS', 250000.00, 'Paris', 'Europe');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title, phone_number) VALUES ('Charlie', 'Davis', 'c.davis@corp.com', 5, '2023-11-01', 70000, 'Ops Manager', '555-0105');
INSERT INTO projects (title, description, start_date, status, cost_center, documentation_url) VALUES ('Logistics Review', 'Supply chain audit', '2023-12-01', 'Planned', 'CC-303', 'https://docs.corp.com/p4');
INSERT INTO tasks (project_id, assigned_to, summary, due_date, estimated_hours, tags) VALUES (4, 4, 'Map processes', '2023-12-15', 30, ARRAY['ops', 'review']);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (4, 'Initiated mapping', 4);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (4, 4, 'Analyst')