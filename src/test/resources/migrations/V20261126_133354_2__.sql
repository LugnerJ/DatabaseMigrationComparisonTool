DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS admin_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(id)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(id)
);
CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    resource_name VARCHAR(255),
    quantity INTEGER
);
CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role VARCHAR(100),
    hours_allocated NUMERIC(5, 2)
);
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE ON employees TO admin_user;
GRANT SELECT, INSERT, UPDATE ON projects TO admin_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO admin_user;
GRANT SELECT, INSERT, UPDATE ON department_resources TO admin_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO admin_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO admin_user;
GRANT SELECT ON departments TO report_user;
GRANT SELECT ON employees TO report_user;
GRANT SELECT ON projects TO report_user;
GRANT SELECT ON project_tasks TO report_user;
GRANT SELECT ON department_resources TO report_user;
GRANT SELECT ON employee_performance TO report_user;
GRANT SELECT ON project_assignments TO report_user;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 5000000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 2000000.00, 'Building B');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('John', 'Doe', 'john.doe@example.com', '2020-01-15', 85000.00, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2019-03-22', 92000.00, 1);
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Cloud Migration', '2023-05-01', '2024-05-01', 'Active');
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (1, 'Database Schema Design', 1, 1);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (1, 'Load Balancer Config', 2, 2);
INSERT INTO department_resources (department_id, resource_name, quantity) VALUES (1, 'Server Rack', 5);
INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (1, '2023-12-01', 5, 'Excellent contributions to the cloud migration.');
INSERT INTO project_assignments (employee_id, project_id, role, hours_allocated) VALUES (1, 1, 'Lead Architect', 40.00);
INSERT INTO project_assignments (employee_id, project_id, role, hours_allocated) VALUES (2, 1, 'DevOps Engineer', 35.50);
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 500000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 1500000.00, 'Building B');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Robert', 'Brown', 'r.brown@example.com', '2021-07-10', 65000.00, 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Emily', 'Davis', 'e.davis@example.com', '2022-11-05', 70000.00, 4);
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Q4 Sales Drive', '2023-10-01', '2023-12-31', 'Completed');
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (2, 'Email Campaign', 1, 4);
INSERT INTO department_resources (department_id, resource_name, quantity) VALUES (4, 'Sales Software License', 50);
INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (4, '2023-12-15', 4, 'Very strong results in Q4.');
INSERT INTO project_assignments (employee_id, project_id, role, hours_allocated) VALUES (4, 2, 'Sales Lead', 20.00);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE department_resources ADD COLUMN acquisition_date DATE;
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;