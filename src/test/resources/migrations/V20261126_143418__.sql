DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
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
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255),
    priority INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT ON task_comments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 100000.00, 'Chicago');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000.00, 'London');
INSERT INTO departments (name, budget, location) VALUES ('Research', 450000.00, 'Berlin');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 88000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 72000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('David', 'Wilson', 'david@company.com', 3, '2022-07-10', 65000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Eve', 'Davis', 'eve@company.com', 4, '2021-09-30', 92000);

INSERT INTO projects (title, description, start_date, budget_allocated, status) VALUES ('Cloud Migration', 'Migrate to AWS', '2023-01-01', 50000, 'Active');
INSERT INTO projects (title, description, start_date, budget_allocated, status) VALUES ('Data Pipeline', 'Build ETL process', '2023-02-15', 75000, 'In Progress');
INSERT INTO projects (title, description, start_date, budget_allocated, status) VALUES ('Mobile App', 'Customer facing iOS app', '2023-04-01', 120000, 'Planning');
INSERT INTO projects (title, description, start_date, budget_allocated, status) VALUES ('Security Audit', 'Internal penetration test', '2023-06-01', 30000, 'Active');
INSERT INTO projects (title, description, start_date, budget_allocated, status) VALUES ('UI Redesign', 'Update dashboard theme', '2023-08-01', 45000, 'Planning');

INSERT INTO tasks (project_id, assigned_to, title, priority, deadline) VALUES (1, 1, 'Analyze legacy systems', 1, '2023-02-01 17:00:00');
INSERT INTO tasks (project_id, assigned_to, title, priority, deadline) VALUES (1, 2, 'Provision VPC', 2, '2023-02-15 17:00:00');
INSERT INTO tasks (project_id, assigned_to, title, priority, deadline) VALUES (2, 1, 'Define data schema', 1, '2023-03-01 17:00:00');
INSERT INTO tasks (project_id, assigned_to, title, priority, deadline) VALUES (3, 3, 'Design wireframes', 3, '2023-05-01 17:00:00');
INSERT INTO tasks (project_id, assigned_to, title, priority, deadline) VALUES (4, 2, 'Patch critical vulnerabilities', 1, '2023-06-15 17:00:00');

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'First pass analysis complete.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Need more resources for the DB migration part.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'VPC set up successfully.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 3, 'Waiting for marketing feedback.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (5, 2, 'Security patches applied, verified.');

INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Backend Developer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 1, 'Data Engineer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (3, 3, 'UI Designer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (4, 2, 'Security Lead');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN assignment_notes TEXT;

UPDATE employees SET phone_number = '555-0101', office_room = '101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102', office_room = '102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103', office_room = '201' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104', office_room = '202' WHERE id = 4;
UPDATE employees SET phone_number = '555-0105', office_room = '301' WHERE id = 5;

UPDATE projects SET priority_level = 1, category = 'Infrastructure' WHERE id = 1;
UPDATE projects SET priority_level = 2, category = 'Data' WHERE id = 2;
UPDATE projects SET priority_level = 3, category = 'Software' WHERE id = 3;
UPDATE projects SET priority_level = 1, category = 'Security' WHERE id = 4;
UPDATE projects SET priority_level = 4, category = 'Design' WHERE id = 5;

UPDATE tasks SET estimated_hours = 40, actual_hours = 45 WHERE id = 1;
UPDATE tasks SET estimated_hours = 20, actual_hours = 20 WHERE id = 2;
UPDATE tasks SET estimated_hours = 60, actual_hours = 30 WHERE id = 3;
UPDATE tasks SET estimated_hours = 30, actual_hours = 25 WHERE id = 4;
UPDATE tasks SET estimated_hours = 50, actual_hours = 0 WHERE id = 5;

UPDATE departments SET internal_code = 'ENG01', is_active = TRUE WHERE id = 1;
UPDATE departments SET internal_code = 'MKT02', is_active = TRUE WHERE id = 2;
UPDATE departments SET internal_code = 'HRS03', is_active = TRUE WHERE id = 3;
UPDATE departments SET internal_code = 'FIN04', is_active = TRUE WHERE id = 4;
UPDATE departments SET internal_code = 'RSH05', is_active = TRUE WHERE id = 5;

UPDATE project_assignments SET is_primary_assignment = TRUE, assignment_notes = 'High priority project.' WHERE project_id = 1;
UPDATE project_assignments SET is_primary_assignment = TRUE, assignment_notes = 'Critical path.' WHERE project_id = 2;
UPDATE project_assignments SET is_primary_assignment = FALSE, assignment_notes = 'Part-time support.' WHERE project_id = 3;
UPDATE project_assignments SET is_primary_assignment = TRUE, assignment_notes = 'Mandatory security task.' WHERE project_id = 4;
UPDATE project_assignments SET is_primary_assignment = TRUE, assignment_notes = 'Standard resource allocation.' WHERE project_id = 5