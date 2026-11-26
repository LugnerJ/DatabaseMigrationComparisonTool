DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    manager_id INT
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    hire_date DATE NOT NULL,
    salary INT NOT NULL,
    department_id INT REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    budget INT NOT NULL,
    deadline DATE NOT NULL,
    status TEXT NOT NULL,
    department_id INT REFERENCES departments(id)
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role TEXT NOT NULL,
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title TEXT NOT NULL,
    description TEXT,
    priority INT NOT NULL,
    assigned_to INT REFERENCES employees(id),
    due_date DATE
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(id),
    employee_id INT REFERENCES employees(id),
    hours_allocated INT NOT NULL
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO junior_dev;
GRANT SELECT ON employees TO junior_dev;
GRANT SELECT ON projects TO junior_dev;
GRANT SELECT ON project_tasks TO junior_dev;
INSERT INTO departments (name, code, manager_id) VALUES ('Engineering', 'ENG', 1);
INSERT INTO departments (name, code, manager_id) VALUES ('Design', 'DES', 2);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-01', 90000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Bob', 'Jones', 'bob@company.com', '2021-05-15', 85000, 1);
INSERT INTO projects (name, budget, deadline, status, department_id) VALUES ('Database Migration', 50000, '2024-12-31', 'IN_PROGRESS', 1);
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to, due_date) VALUES (1, 'Schema Design', 'Create core tables', 1, 1, '2024-06-01');
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to, due_date) VALUES (1, 'Data Import', 'Load historical data', 2, 2, '2024-07-01');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Contributor');
INSERT INTO project_assignments (task_id, employee_id, hours_allocated) VALUES (1, 1, 40);
INSERT INTO project_assignments (task_id, employee_id, hours_allocated) VALUES (2, 2, 80);
ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE departments ADD COLUMN office_location TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
INSERT INTO departments (name, code, office_location) VALUES ('Marketing', 'MKT', 'New York');
INSERT INTO departments (name, code, office_location) VALUES ('Finance', 'FIN', 'London');
INSERT INTO departments (name, code, office_location) VALUES ('HR', 'HRM', 'Tokyo');
INSERT INTO departments (name, code, office_location) VALUES ('Sales', 'SLS', 'Berlin');
INSERT INTO departments (name, code, office_location) VALUES ('Logistics', 'LOG', 'Paris');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2022-02-01', 70000, 2);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('David', 'Miller', 'david@company.com', '2023-03-01', 75000, 3);
INSERT INTO projects (name, budget, deadline, status, department_id, priority_level) VALUES ('Branding Update', 10000, '2025-01-01', 'PLANNED', 2, 1);
INSERT INTO projects (name, budget, deadline, status, department_id, priority_level) VALUES ('Annual Audit', 20000, '2025-02-01', 'PLANNED', 4, 2);
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to, due_date, estimated_hours) VALUES (2, 'Logo Design', 'Update branding assets', 1, 3, '2024-10-01', 20);
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to, due_date, estimated_hours) VALUES (3, 'Review Ledger', 'Check all files', 2, 4, '2024-11-01', 100);
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 4, 'Consultant');
INSERT INTO project_assignments (task_id, employee_id, hours_allocated) VALUES (3, 3, 20);
INSERT INTO project_assignments (task_id, employee_id, hours_allocated) VALUES (4, 4, 100);