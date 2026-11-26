DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS staff_member;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_member WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO staff_member;
GRANT SELECT ON employees TO staff_member;
GRANT SELECT ON projects TO staff_member;
GRANT SELECT ON tasks TO staff_member;
GRANT SELECT ON project_assignments TO staff_member;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('HR', 100000.00, 'Building C');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 'Active');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 92000, 'Active');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (2, 'Bob', 'Johnson', 'bob.johnson@corp.com', '2019-11-10', 75000, 'Active');

INSERT INTO projects (department_id, title, description, start_date, end_date, priority) VALUES (1, 'Database Migration', 'Migrate legacy data to Postgres 16', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (department_id, title, description, start_date, end_date, priority) VALUES (1, 'Cloud Infrastructure', 'Setup K8s cluster', '2023-06-01', '2024-06-01', 2);

INSERT INTO tasks (project_id, title, details, estimated_hours, actual_hours, completed) VALUES (1, 'Analyze Schema', 'Review current oracle tables', 40, 35, TRUE);
INSERT INTO tasks (project_id, title, details, estimated_hours, actual_hours, completed) VALUES (1, 'Draft Mapping', 'Write transformation rules', 80, 70, FALSE);
INSERT INTO tasks (project_id, title, details, estimated_hours, actual_hours, completed) VALUES (2, 'Networking', 'Setup VPC and peering', 20, 15, FALSE);

INSERT INTO project_assignments (employee_id, project_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (2, 1, 'Developer');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (2, 2, 'DevOps');

ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN employee_id SET NOT NULL;
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Active';
ALTER TABLE tasks ALTER COLUMN completed SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 1;

UPDATE departments SET budget = budget * 1.05 WHERE name = 'Engineering';
UPDATE employees SET salary = salary + 5000 WHERE department_id = 1;
UPDATE tasks SET actual_hours = 45 WHERE task_id = 2;

DELETE FROM project_assignments WHERE role = 'Intern';
DELETE FROM tasks WHERE actual_hours < 0;
DELETE FROM employees WHERE status = 'Terminated';