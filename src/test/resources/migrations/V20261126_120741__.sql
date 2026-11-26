DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS employee_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority INTEGER,
    status VARCHAR(50),
    description TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    task_type VARCHAR(50),
    notes TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_in_project VARCHAR(100),
    hourly_rate INTEGER
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE employee_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO employee_user;
GRANT SELECT ON employees TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT ON tasks TO employee_user;
GRANT SELECT ON project_assignments TO employee_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 1000000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 500000);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building C', 750000);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building D', 200000);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building E', 300000);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, role) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 90000, 'Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, role) VALUES ('Bob', 'Jones', 'bob@company.com', '2021-03-22', 1, 95000, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, role) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 2, 80000, 'Designer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, role) VALUES ('David', 'Davis', 'david@company.com', '2022-07-01', 3, 70000, 'Sales Rep');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, role) VALUES ('Eve', 'Evans', 'eve@company.com', '2023-02-10', 4, 60000, 'HR Specialist');

INSERT INTO projects (project_name, start_date, end_date, department_id, priority, status, description) VALUES ('Alpha System', '2023-01-01', '2023-12-31', 1, 1, 'In Progress', 'Building core architecture');
INSERT INTO projects (project_name, start_date, end_date, department_id, priority, status, description) VALUES ('Beta Campaign', '2023-06-01', '2023-09-01', 2, 2, 'Planned', 'New market outreach');
INSERT INTO projects (project_name, start_date, end_date, department_id, priority, status, description) VALUES ('Gamma Audit', '2023-08-01', '2023-10-01', 5, 3, 'Not Started', 'Yearly financial review');

INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours, completed, task_type) VALUES (1, 'Database Schema', 1, '2023-02-01', 40, TRUE, 'Dev');
INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours, completed, task_type) VALUES (1, 'API Development', 2, '2023-03-01', 80, FALSE, 'Dev');
INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours, completed, task_type) VALUES (2, 'Ad Copy', 3, '2023-06-15', 20, FALSE, 'Creative');

INSERT INTO project_assignments (project_id, employee_id, role_in_project, hourly_rate) VALUES (1, 1, 'Lead Dev', 60);
INSERT INTO project_assignments (project_id, employee_id, role_in_project, hourly_rate) VALUES (1, 2, 'Architect', 80);
INSERT INTO project_assignments (project_id, employee_id, role_in_project, hourly_rate) VALUES (2, 3, 'Creative Lead', 50);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN severity_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE employee_id = 5;

UPDATE projects SET manager_id = 2 WHERE project_id = 1;
UPDATE projects SET manager_id = 3 WHERE project_id = 2;
UPDATE projects SET manager_id = 5 WHERE project_id = 3;

UPDATE departments SET internal_code = 'ENG-01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'MKT-01' WHERE department_id = 2;
UPDATE departments SET internal_code = 'SAL-01' WHERE department_id = 3;
UPDATE departments SET internal_code = 'HR-01' WHERE department_id = 4;
UPDATE departments SET internal_code = 'FIN-01' WHERE department_id = 5;

UPDATE tasks SET severity_level = 1 WHERE task_id = 1;
UPDATE tasks SET severity_level = 2 WHERE task_id = 2;
UPDATE tasks SET severity_level = 3 WHERE task_id = 3;

UPDATE project_assignments SET is_remote = FALSE WHERE assignment_id = 1;
UPDATE project_assignments SET is_remote = TRUE WHERE assignment_id = 2;
UPDATE project_assignments SET is_remote = TRUE WHERE assignment_id = 3;