DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    budget_limit INTEGER,
    manager_id INTEGER REFERENCES employees(id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(id),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE department_resources (
    id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(id),
    resource_type VARCHAR(100),
    quantity INTEGER,
    last_maintained DATE
);
CREATE TABLE employee_performance (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    review_date DATE,
    rating INTEGER,
    comments TEXT,
    reviewer_name VARCHAR(255)
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    hours_allocated INTEGER,
    role_name VARCHAR(100)
);
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'North Building');
INSERT INTO departments (name, budget, location) VALUES ('HR', 150000.00, 'West Building');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000.00, 'East Building');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, status) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 1, 'Active');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, status) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2019-05-20', 92000, 1, 'Active');
INSERT INTO projects (title, start_date, end_date, priority, budget_limit, manager_id) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 50000, 1);
INSERT INTO projects (title, start_date, end_date, priority, budget_limit, manager_id) VALUES ('AI Research', '2023-06-01', '2024-06-01', 2, 75000, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, deadline, is_completed) VALUES (1, 'Server Setup', 1, '2023-03-01', TRUE);
INSERT INTO project_tasks (project_id, task_name, assigned_to, deadline, is_completed) VALUES (1, 'Data Backup', 2, '2023-04-01', FALSE);
INSERT INTO department_resources (dept_id, resource_type, quantity, last_maintained) VALUES (1, 'Server Rack', 10, '2023-01-10');
INSERT INTO department_resources (dept_id, resource_type, quantity, last_maintained) VALUES (1, 'Development Laptop', 50, '2023-02-15');
INSERT INTO employee_performance (employee_id, review_date, rating, comments, reviewer_name) VALUES (1, '2023-01-01', 5, 'Excellent performance.', 'Manager A');
INSERT INTO employee_performance (employee_id, review_date, rating, comments, reviewer_name) VALUES (2, '2023-01-01', 4, 'Very good technical skills.', 'Manager A');
INSERT INTO project_assignments (project_id, employee_id, hours_allocated, role_name) VALUES (1, 1, 120, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, hours_allocated, role_name) VALUES (2, 2, 200, 'Lead Scientist');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE department_resources ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE employee_performance ADD COLUMN next_review_date DATE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Finance', 300000.00, 'Center Building', 'FIN-001');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, status, phone_number) VALUES ('Alice', 'Brown', 'alice.b@corp.com', '2021-02-10', 70000, 3, 'Active', '555-0101');
INSERT INTO projects (title, start_date, end_date, priority, budget_limit, manager_id, status) VALUES ('Branding Update', '2023-09-01', '2023-11-01', 3, 20000, 1, 'In Progress');
INSERT INTO project_tasks (project_id, task_name, assigned_to, deadline, is_completed, priority_level) VALUES (3, 'Logo Redesign', 1, '2023-10-01', FALSE, 2);
INSERT INTO department_resources (dept_id, resource_type, quantity, last_maintained, serial_number) VALUES (3, 'Printer', 5, '2023-08-20', 'PRN-9988');
INSERT INTO employee_performance (employee_id, review_date, rating, comments, reviewer_name, next_review_date) VALUES (3, '2023-09-15', 5, 'High potential.', 'Manager B', '2024-03-15');
INSERT INTO project_assignments (project_id, employee_id, hours_allocated, role_name, start_date) VALUES (3, 3, 80, 'Designer', '2023-09-01');