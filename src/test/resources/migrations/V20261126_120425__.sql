DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER,
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500),
    manager_id INTEGER,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    project_id INTEGER,
    employee_id INTEGER,
    role_description TEXT,
    assignment_date DATE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER,
    task_name VARCHAR(500),
    description TEXT,
    priority INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building B', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building C', 250000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000, '2021-03-22');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 65000, '2019-11-05');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Diana', 'Prince', 'diana@company.com', 3, 75000, '2022-06-10');

INSERT INTO projects (title, manager_id, start_date, status) VALUES ('Cloud Migration', 1, '2023-01-01', 'In Progress');
INSERT INTO projects (title, manager_id, start_date, status) VALUES ('Corporate Branding', 4, '2023-02-15', 'Planning');

INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Infrastructure Setup', 1, 40);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Database Migration', 1, 80);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Testing', 2, 20);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Logo Design', 1, 10);

INSERT INTO project_members (project_id, employee_id, role_description, assignment_date) VALUES (1, 1, 'Project Manager', '2023-01-01');
INSERT INTO project_members (project_id, employee_id, role_description, assignment_date) VALUES (1, 2, 'Senior Developer', '2023-01-05');
INSERT INTO project_members (project_id, employee_id, role_description, assignment_date) VALUES (2, 4, 'Lead Designer', '2023-02-15');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE departments ADD COLUMN department_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;

UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE id = 4;

UPDATE projects SET budget_estimate = 50000 WHERE id = 1;
UPDATE projects SET budget_estimate = 20000 WHERE id = 2;

UPDATE project_tasks SET deadline = '2023-12-31' WHERE project_id = 1;
UPDATE project_tasks SET deadline = '2024-06-30' WHERE project_id = 2;

UPDATE departments SET department_code = 'ENG' WHERE name = 'Engineering';
UPDATE departments SET department_code = 'HR' WHERE name = 'Human Resources';
UPDATE departments SET department_code = 'MKT' WHERE name = 'Marketing';

ALTER TABLE employees RENAME TO staff_directory;
ALTER TABLE staff_directory RENAME COLUMN first_name TO given_name;
ALTER TABLE staff_directory RENAME COLUMN last_name TO family_name;

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_logs (table_name, action_type) VALUES ('staff_directory', 'INITIAL_IMPORT');
INSERT INTO audit_logs (table_name, action_type) VALUES ('projects', 'INITIAL_IMPORT');
INSERT INTO audit_logs (table_name, action_type) VALUES ('departments', 'INITIAL_IMPORT');