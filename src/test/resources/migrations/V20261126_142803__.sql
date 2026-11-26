DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS worker_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary NUMERIC(12, 2),
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(id),
    status VARCHAR(50) DEFAULT 'pending'
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    hours_allocated NUMERIC(10, 2),
    role_name VARCHAR(100)
);

CREATE ROLE manager_role;
CREATE ROLE worker_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO worker_role;
GRANT SELECT ON employees TO worker_role;
GRANT SELECT ON projects TO worker_role;
GRANT SELECT ON project_tasks TO worker_role;
GRANT SELECT ON project_assignments TO worker_role;

GRANT manager_role TO app_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 92000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, 75000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'White', 'bob.white@corp.com', 3, 68000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Green', 'charlie.green@corp.com', 4, 72000.00);

INSERT INTO projects (title, budget, start_date, manager_id) VALUES ('System Migration', 50000.00, '2023-01-01', 1);
INSERT INTO projects (title, budget, start_date, manager_id) VALUES ('Cloud Infrastructure', 120000.00, '2023-02-01', 2);
INSERT INTO projects (title, budget, start_date, manager_id) VALUES ('Employee Portal', 30000.00, '2023-03-01', 3);
INSERT INTO projects (title, budget, start_date, manager_id) VALUES ('Q1 Marketing Campaign', 45000.00, '2023-04-01', 4);
INSERT INTO projects (title, budget, start_date, manager_id) VALUES ('Direct Sales Drive', 25000.00, '2023-05-01', 5);

INSERT INTO project_tasks (project_id, description, priority, assigned_to, status) VALUES (1, 'DB Schema Design', 1, 1, 'completed');
INSERT INTO project_tasks (project_id, description, priority, assigned_to, status) VALUES (1, 'Data Backup', 2, 2, 'in-progress');
INSERT INTO project_tasks (project_id, description, priority, assigned_to, status) VALUES (2, 'Network Config', 1, 1, 'pending');
INSERT INTO project_tasks (project_id, description, priority, assigned_to, status) VALUES (3, 'UI Mockups', 2, 3, 'completed');
INSERT INTO project_tasks (project_id, description, priority, assigned_to, status) VALUES (4, 'Social Media Post', 3, 4, 'pending');

INSERT INTO project_assignments (employee_id, project_id, hours_allocated, role_name) VALUES (1, 1, 160.00, 'Lead Architect');
INSERT INTO project_assignments (employee_id, project_id, hours_allocated, role_name) VALUES (2, 1, 120.00, 'Developer');
INSERT INTO project_assignments (employee_id, project_id, hours_allocated, role_name) VALUES (3, 3, 80.00, 'HR Liaison');
INSERT INTO project_assignments (employee_id, project_id, hours_allocated, role_name) VALUES (4, 4, 40.00, 'Creative Director');
INSERT INTO project_assignments (employee_id, project_id, hours_allocated, role_name) VALUES (5, 5, 200.00, 'Sales Lead');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'active';
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;

UPDATE employees SET phone_number = '555-0101', office_location = 'New York' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102', office_location = 'London' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103', office_location = 'Tokyo' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104', office_location = 'Berlin' WHERE id = 4;
UPDATE employees SET phone_number = '555-0105', office_location = 'Paris' WHERE id = 5;

UPDATE projects SET status = 'completed' WHERE id = 1;
UPDATE projects SET status = 'active' WHERE id = 2;
UPDATE projects SET status = 'pending' WHERE id = 3;
UPDATE projects SET status = 'active' WHERE id = 4;
UPDATE projects SET status = 'active' WHERE id = 5;

UPDATE departments SET description = 'Main engineering branch' WHERE id = 1;
UPDATE departments SET description = 'Hiring and payroll' WHERE id = 2;
UPDATE departments SET description = 'Public relations' WHERE id = 3;
UPDATE departments SET description = 'Direct customer reach' WHERE id = 4;
UPDATE departments SET description = 'General logistical support' WHERE id = 5;

UPDATE project_tasks SET due_date = '2023-12-31' WHERE id = 1;
UPDATE project_tasks SET due_date = '2023-11-30' WHERE id = 2;
UPDATE project_tasks SET due_date = '2023-10-31' WHERE id = 3;
UPDATE project_tasks SET due_date = '2023-09-30' WHERE id = 4;
UPDATE project_tasks SET due_date = '2023-08-31' WHERE id = 5;