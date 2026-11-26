DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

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
    hire_date DATE,
    salary NUMERIC(12, 2),
    department_id INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building C', 150000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-10', 85000.00, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Bob', 'Jones', 'bob@company.com', '2021-03-15', 70000.00, 2);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2019-11-22', 65000.00, 1);

INSERT INTO projects (title, description, start_date, end_date, status) VALUES ('Cloud Migration', 'Migrate servers to cloud', '2023-01-01', '2023-12-31', 'active');
INSERT INTO projects (title, description, start_date, end_date, status) VALUES ('Brand Refresh', 'Update company logo', '2023-06-01', '2023-09-01', 'active');

INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (1, 'Initial Analysis', 'Review current infrastructure', 1, '2023-02-01 17:00:00');
INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (1, 'Backup', 'Perform full database backup', 2, '2023-02-15 17:00:00');
INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (2, 'Design Drafts', 'Prepare initial design concepts', 1, '2023-07-01 17:00:00');

INSERT INTO task_assignments (task_id, employee_id) VALUES (1, 1);
INSERT INTO task_assignments (task_id, employee_id) VALUES (2, 3);
INSERT INTO task_assignments (task_id, employee_id) VALUES (3, 2);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 3, 'Contributor');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 2, 'Lead');

ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN completed_at TIMESTAMP;
ALTER TABLE project_members ADD COLUMN joined_date DATE;

UPDATE employees SET phone_number = '555-0101', address = '123 Maple St' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102', address = '456 Oak St' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103', address = '789 Pine St' WHERE employee_id = 3;

UPDATE projects SET manager_id = 1, priority_level = 1 WHERE project_id = 1;
UPDATE projects SET manager_id = 2, priority_level = 2 WHERE project_id = 2;

UPDATE departments SET internal_code = 'ENG-01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'MKT-01' WHERE department_id = 2;
UPDATE departments SET internal_code = 'HR-01' WHERE department_id = 3;

UPDATE tasks SET estimated_hours = 40, completed_at = NULL WHERE task_id = 1;
UPDATE tasks SET estimated_hours = 20, completed_at = NULL WHERE task_id = 2;
UPDATE tasks SET estimated_hours = 30, completed_at = NULL WHERE task_id = 3;

UPDATE project_members SET joined_date = '2023-01-01' WHERE membership_id = 1;
UPDATE project_members SET joined_date = '2023-01-05' WHERE membership_id = 2;
UPDATE project_members SET joined_date = '2023-06-01' WHERE membership_id = 3;