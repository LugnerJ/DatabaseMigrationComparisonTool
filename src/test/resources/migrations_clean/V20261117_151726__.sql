DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    status TEXT,
    priority INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_user;

ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) 
VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000.00, '555-0101');
INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) 
VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 92000.00, '555-0102');

INSERT INTO projects (project_name, start_date, status, priority, client_name, budget_estimate) 
VALUES ('Migration Alpha', '2023-01-01', 'Active', 1, 'Alpha Corp', 150000.00);
INSERT INTO projects (project_name, start_date, status, priority, client_name, budget_estimate) 
VALUES ('Beta Optimization', '2023-06-01', 'Planning', 2, 'Beta Inc', 75000.00);

INSERT INTO tasks (project_id, title, description, assigned_to, due_date, estimated_hours) 
VALUES (1, 'DB Schema Design', 'Define primary and foreign keys', 1, '2023-02-01 17:00:00', 40);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, estimated_hours) 
VALUES (1, 'Migration Script', 'Write SQL for table creation', 2, '2023-02-15 17:00:00', 80);

INSERT INTO task_comments (task_id, author_id, comment_text) 
VALUES (1, 2, 'Looks good to proceed with normalized structure.');
INSERT INTO task_comments (task_id, author_id, comment_text) 
VALUES (2, 1, 'Started working on the script, expect delays due to constraints.');

INSERT INTO project_assignments (project_id, employee_id, role_description) 
VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) 
VALUES (1, 2, 'Database Administrator');

ALTER TABLE departments ADD COLUMN department_code TEXT;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE employees ADD COLUMN office_room TEXT;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER DEFAULT 1;

UPDATE departments SET department_code = 'ENG' WHERE name = 'Engineering';
UPDATE departments SET department_code = 'MKT' WHERE name = 'Marketing';
UPDATE projects SET category = 'Infrastructure' WHERE project_name = 'Migration Alpha';
UPDATE projects SET category = 'Optimization' WHERE project_name = 'Beta Optimization';
UPDATE tasks SET complexity_level = 5 WHERE task_id = 1;
UPDATE tasks SET complexity_level = 8 WHERE task_id = 2;
UPDATE employees SET office_room = '101' WHERE email = 'john.doe@corp.com';
UPDATE employees SET office_room = '102' WHERE email = 'jane.smith@corp.com';