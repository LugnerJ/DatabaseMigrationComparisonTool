DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50),
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(20),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assignment_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;

INSERT INTO departments (department_id, department_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (2, 'Design', 'Building B', 200000.00);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (3, 'HR', 'Building C', 100000.00);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (4, 'Marketing', 'Building A', 300000.00);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (5, 'Sales', 'Building B', 400000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000.00, 'Senior Dev');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 92000.00, 'Lead Dev');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (103, 'Alice', 'Johnson', 'alice.j@corp.com', 2, '2019-11-10', 78000.00, 'UI Designer');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (104, 'Bob', 'Brown', 'bob.b@corp.com', 4, '2022-05-05', 65000.00, 'Marketing Specialist');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (105, 'Charlie', 'Davis', 'charlie.d@corp.com', 5, '2023-01-10', 70000.00, 'Sales Rep');

INSERT INTO projects (project_id, project_name, start_date, end_date, priority, status, manager_id) VALUES (1, 'Alpha', '2024-01-01', '2024-12-31', 1, 'Active', 102);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, status, manager_id) VALUES (2, 'Beta', '2024-02-01', '2024-06-01', 2, 'Planning', 102);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, status, manager_id) VALUES (3, 'Gamma', '2024-03-01', '2024-09-01', 3, 'Suspended', 101);

INSERT INTO tasks (task_id, project_id, task_name, description, assigned_to, due_date, estimated_hours, actual_hours, completion_percentage) VALUES (1, 1, 'Database Schema', 'Design phase', 101, '2024-02-01', 40, 35, 100);
INSERT INTO tasks (task_id, project_id, task_name, description, assigned_to, due_date, estimated_hours, actual_hours, completion_percentage) VALUES (2, 1, 'API Development', 'Core services', 102, '2024-03-01', 80, 60, 75);
INSERT INTO tasks (task_id, project_id, task_name, description, assigned_to, due_date, estimated_hours, actual_hours, completion_percentage) VALUES (3, 2, 'UI Mockups', 'Frontend design', 103, '2024-03-15', 20, 10, 50);

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, assignment_date) VALUES (1, 1, 101, 'Architect', '2024-01-01');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, assignment_date) VALUES (2, 1, 102, 'Lead Developer', '2024-01-01');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, assignment_date) VALUES (3, 2, 103, 'Designer', '2024-02-01');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(60);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ALTER COLUMN completion_percentage SET DEFAULT 0;
ALTER TABLE departments ADD COLUMN department_head INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Main Campus';
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);

UPDATE employees SET middle_name = 'X' WHERE employee_id = 101;
UPDATE employees SET middle_name = 'Y' WHERE employee_id = 102;
UPDATE projects SET budget_estimate = 50000.00 WHERE project_id = 1;
UPDATE tasks SET priority_level = 1 WHERE task_id = 1;
UPDATE tasks SET priority_level = 2 WHERE task_id = 2;
UPDATE tasks SET priority_level = 3 WHERE task_id = 3;
UPDATE departments SET department_head = 101 WHERE department_id = 1;

COMMIT;