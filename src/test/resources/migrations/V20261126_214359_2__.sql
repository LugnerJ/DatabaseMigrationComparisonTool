DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT manager_role TO developer_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 100000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 150000.00, 'Building E');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@example.com', '2022-01-15', 85000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@example.com', '2021-06-01', 92000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Alice', 'Johnson', 'alice.johnson@example.com', '2023-03-10', 65000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'Bob', 'Brown', 'bob.brown@example.com', '2020-11-20', 70000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (4, 'Charlie', 'Davis', 'charlie.davis@example.com', '2019-05-12', 75000.00);

INSERT INTO projects (name, start_date, end_date, department_id) VALUES ('System Migration', '2024-01-01', '2024-12-31', 1);
INSERT INTO projects (name, start_date, end_date, department_id) VALUES ('Q1 Marketing Campaign', '2024-01-01', '2024-03-31', 3);
INSERT INTO projects (name, start_date, end_date, department_id) VALUES ('Budget Review', '2024-04-01', '2024-06-30', 5);

INSERT INTO project_tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'Database Schema Update', 'Update indexes and tables', 5, 1);
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'API Documentation', 'Write Swagger docs', 3, 2);
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to) VALUES (2, 'Email Templates', 'Design new templates', 4, 4);

INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (2, 1, 'Backend Developer');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (4, 2, 'Marketing Lead');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);

UPDATE departments SET internal_code = 'ENG-01' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'HR-01' WHERE name = 'Human Resources';
UPDATE departments SET internal_code = 'MKT-01' WHERE name = 'Marketing';
UPDATE departments SET internal_code = 'SLS-01' WHERE name = 'Sales';
UPDATE departments SET internal_code = 'FIN-01' WHERE name = 'Finance';

UPDATE projects SET status = 'IN_PROGRESS' WHERE project_id = 1;
UPDATE projects SET status = 'PLANNED' WHERE project_id = 2;
UPDATE projects SET status = 'PLANNED' WHERE project_id = 3;

UPDATE project_tasks SET due_date = '2024-05-01', estimated_hours = 40 WHERE task_id = 1;
UPDATE project_tasks SET due_date = '2024-05-15', estimated_hours = 20 WHERE task_id = 2;
UPDATE project_tasks SET due_date = '2024-06-01', estimated_hours = 30 WHERE task_id = 3;

UPDATE project_assignments SET access_level = 'FULL' WHERE assignment_id = 1;
UPDATE project_assignments SET access_level = 'READ' WHERE assignment_id = 2;
UPDATE project_assignments SET access_level = 'WRITE' WHERE assignment_id = 3;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO manager_role;

REVOKE ALL PRIVILEGES ON TABLE departments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE employees FROM PUBLIC;

SELECT * FROM departments;
SELECT * FROM employees;
SELECT * FROM projects;
SELECT * FROM project_tasks;
SELECT * FROM project_assignments;