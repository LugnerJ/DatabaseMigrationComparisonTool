DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT ON project_tasks TO developer_role;
GRANT SELECT ON employees TO developer_role;

GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON project_tasks TO intern_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('IT Support', 100000, 'Building E');

INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 80000, '2020-01-15');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 75000, '2021-03-22');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 60000, '2019-11-05');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (3, 'David', 'Davis', 'david@company.com', 65000, '2022-06-10');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (4, 'Eve', 'Miller', 'eve@company.com', 70000, '2023-01-20');

INSERT INTO projects (title, description, start_date, end_date, status) VALUES ('Database Migration', 'Migrate legacy data', '2023-01-01', '2023-12-31', 'In Progress');
INSERT INTO projects (title, description, start_date, end_date, status) VALUES ('Cloud Infrastructure', 'Move servers to cloud', '2023-02-01', '2024-02-01', 'Active');
INSERT INTO projects (title, description, start_date, end_date, status) VALUES ('UI Refresh', 'Update dashboard design', '2023-04-01', '2023-09-01', 'Planned');
INSERT INTO projects (title, description, start_date, end_date, status) VALUES ('Security Audit', 'Conduct third party audit', '2023-05-01', '2023-06-01', 'Completed');
INSERT INTO projects (title, description, start_date, end_date, status) VALUES ('Training Program', 'New staff onboarding', '2023-06-01', '2023-12-31', 'Active');

INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (1, 'Schema Design', 1, 1);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (1, 'Data Import', 2, 2);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (2, 'Provisioning', 1, 1);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (3, 'Wireframing', 3, 4);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (5, 'Prepare Docs', 2, 3);

INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_date) VALUES (1, 1, 'Lead Developer', '2023-01-05');
INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_date) VALUES (1, 2, 'Data Engineer', '2023-01-05');
INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_date) VALUES (2, 1, 'Infrastructure Lead', '2023-02-05');
INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_date) VALUES (3, 4, 'Designer', '2023-04-05');
INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_date) VALUES (5, 3, 'HR Coordinator', '2023-06-05');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(15);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

UPDATE departments SET internal_code = 'DEPT-001' WHERE department_id = 1;
UPDATE departments SET internal_code = 'DEPT-002' WHERE department_id = 2;
UPDATE departments SET internal_code = 'DEPT-003' WHERE department_id = 3;
UPDATE departments SET internal_code = 'DEPT-004' WHERE department_id = 4;
UPDATE departments SET internal_code = 'DEPT-005' WHERE department_id = 5;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE employee_id = 5;

UPDATE projects SET priority_level = 1 WHERE project_id = 1;
UPDATE projects SET priority_level = 2 WHERE project_id = 2;
UPDATE projects SET priority_level = 3 WHERE project_id = 3;
UPDATE projects SET priority_level = 1 WHERE project_id = 4;
UPDATE projects SET priority_level = 2 WHERE project_id = 5;

UPDATE project_tasks SET due_date = '2023-12-01' WHERE task_id = 1;
UPDATE project_tasks SET due_date = '2023-12-15' WHERE task_id = 2;
UPDATE project_tasks SET due_date = '2024-01-10' WHERE task_id = 3;
UPDATE project_tasks SET due_date = '2023-08-15' WHERE task_id = 4;
UPDATE project_tasks SET due_date = '2023-12-20' WHERE task_id = 5;

UPDATE project_assignments SET is_active = TRUE WHERE assignment_id = 1;
UPDATE project_assignments SET is_active = TRUE WHERE assignment_id = 2;
UPDATE project_assignments SET is_active = TRUE WHERE assignment_id = 3;
UPDATE project_assignments SET is_active = TRUE WHERE assignment_id = 4;
UPDATE project_assignments SET is_active = TRUE WHERE assignment_id = 5;