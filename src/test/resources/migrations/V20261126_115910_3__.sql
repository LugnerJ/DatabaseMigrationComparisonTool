DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS staff_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    salary NUMERIC(12, 2),
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    due_date DATE,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(employee_id),
    estimated_hours INTEGER,
    status VARCHAR(50) DEFAULT 'todo'
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO staff_user;
GRANT SELECT ON employees TO staff_user;
GRANT SELECT ON projects TO staff_user;
GRANT SELECT, UPDATE(status) ON tasks TO staff_user;
GRANT SELECT ON project_assignments TO staff_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 200000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('John', 'Doe', 'john.doe@example.com', '2022-01-15', 1, 85000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2021-06-01', 1, 92000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Alice', 'Brown', 'alice.brown@example.com', '2023-03-10', 2, 75000.00);
INSERT INTO projects (title, description, start_date, end_date, department_id, status) VALUES ('Database Migration', 'Migrate legacy data to Postgres 16', '2024-01-01', '2024-06-30', 1, 'in-progress');
INSERT INTO tasks (project_id, title, due_date, priority, assigned_to, estimated_hours, status) VALUES (1, 'Setup Schema', '2024-02-01', 1, 1, 40, 'todo');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Developer');
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building C', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Research', 'Building E', 600000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Bob', 'Wilson', 'bob@example.com', '2020-05-20', 3, 65000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Charlie', 'Davis', 'charlie@example.com', '2019-11-12', 4, 70000.00);
INSERT INTO projects (title, description, start_date, end_date, department_id, status) VALUES ('Product Launch', 'Marketing campaign', '2024-05-01', '2024-08-01', 2, 'planned');
INSERT INTO tasks (project_id, title, due_date, priority, assigned_to, estimated_hours, status) VALUES (1, 'Data Backup', '2024-02-15', 2, 2, 20, 'todo');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'DBA');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Eve', 'Miller', 'eve@example.com', '2022-09-01', 1, 88000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Frank', 'Taylor', 'frank@example.com', '2021-04-15', 2, 72000.00);
INSERT INTO projects (title, description, start_date, end_date, department_id, status) VALUES ('AI Research', 'Algorithm development', '2024-09-01', '2025-09-01', 5, 'planned');
INSERT INTO tasks (project_id, title, due_date, priority, assigned_to, estimated_hours, status) VALUES (1, 'User Testing', '2024-03-01', 3, 1, 60, 'todo');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 5, 'Junior Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Grace', 'Lee', 'grace@example.com', '2023-01-20', 3, 68000.00);
INSERT INTO projects (title, description, start_date, end_date, department_id, status) VALUES ('Sales Automation', 'CRM integration', '2024-04-01', '2024-12-01', 4, 'in-progress');
INSERT INTO tasks (project_id, title, due_date, priority, assigned_to, estimated_hours, status) VALUES (2, 'Design Phase', '2024-05-15', 1, 3, 80, 'todo');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 3, 'Marketing Lead');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Heidi', 'White', 'heidi@example.com', '2022-02-28', 5, 95000.00);
INSERT INTO projects (title, description, start_date, end_date, department_id, status) VALUES ('Building Upgrade', 'Infrastructure improvement', '2024-10-01', '2025-01-01', 1, 'planned');
INSERT INTO tasks (project_id, title, due_date, priority, assigned_to, estimated_hours, status) VALUES (3, 'Research Paper', '2024-10-15', 2, 6, 120, 'todo');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 6, 'Researcher');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Ivan', 'Harris', 'ivan@example.com', '2020-07-05', 4, 71000.00);
INSERT INTO projects (title, description, start_date, end_date, department_id, status) VALUES ('Internal Audit', 'Review processes', '2024-03-01', '2024-04-01', 3, 'completed');
INSERT INTO tasks (project_id, title, due_date, priority, assigned_to, estimated_hours, status) VALUES (4, 'Process Mapping', '2024-04-10', 1, 4, 30, 'todo');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (4, 4, 'Sales Lead');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Judy', 'Martin', 'judy@example.com', '2023-06-15', 5, 98000.00);
INSERT INTO projects (title, description, start_date, end_date, department_id, status) VALUES ('Network Refresh', 'Upgrade switches', '2024-06-01', '2024-08-01', 1, 'planned');
INSERT INTO tasks (project_id, title, due_date, priority, assigned_to, estimated_hours, status) VALUES (5, 'Contract Review', '2024-03-15', 1, 7, 40, 'todo');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (5, 7, 'Researcher');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Karl', 'Young', 'karl@example.com', '2018-09-12', 2, 74000.00);
INSERT INTO projects (title, description, start_date, end_date, department_id, status) VALUES ('Employee Training', 'Internal workshops', '2024-02-01', '2024-12-31', 3, 'in-progress');
INSERT INTO tasks (project_id, title, due_date, priority, assigned_to, estimated_hours, status) VALUES (2, 'Draft Documents', '2024-05-20', 2, 3, 50, 'todo');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (5, 5, 'Junior Developer');