DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    hire_date DATE,
    status VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    budget_allocated INTEGER,
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE department_resources (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    resource_name VARCHAR(255),
    quantity INTEGER,
    acquired_date DATE
);

CREATE TABLE employee_performance (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON department_resources TO project_manager;
GRANT SELECT ON employee_performance TO project_manager;
GRANT SELECT ON project_assignments TO project_manager;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON department_resources TO analyst_user;
GRANT SELECT ON employee_performance TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (name, budget, location, description) VALUES ('Engineering', 500000, 'New York', 'Core development team');
INSERT INTO departments (name, budget, location, description) VALUES ('Marketing', 250000, 'London', 'Campaigns and outreach');
INSERT INTO departments (name, budget, location, description) VALUES ('HR', 100000, 'Berlin', 'Personnel management');

INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date, status) VALUES ('John', 'Doe', 'john@example.com', 1, 90000, '2020-01-15', 'Active');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date, status) VALUES ('Jane', 'Smith', 'jane@example.com', 1, 95000, '2019-03-22', 'Active');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date, status) VALUES ('Alice', 'Brown', 'alice@example.com', 2, 80000, '2021-06-10', 'Active');

INSERT INTO projects (title, start_date, end_date, priority, budget_allocated, manager_id) VALUES ('Alpha', '2023-01-01', '2023-12-31', 1, 50000, 1);
INSERT INTO projects (title, start_date, end_date, priority, budget_allocated, manager_id) VALUES ('Beta', '2023-02-01', '2024-02-01', 2, 75000, 2);

INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, deadline) VALUES (1, 'UI Design', 100, 110, '2023-06-01 17:00:00');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, deadline) VALUES (1, 'API Integration', 200, 190, '2023-09-01 17:00:00');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, deadline) VALUES (2, 'Market Research', 50, 45, '2023-04-01 17:00:00');

INSERT INTO department_resources (department_id, resource_name, quantity, acquired_date) VALUES (1, 'Laptops', 20, '2022-01-01');
INSERT INTO department_resources (department_id, resource_name, quantity, acquired_date) VALUES (1, 'Monitors', 40, '2022-02-01');
INSERT INTO department_resources (department_id, resource_name, quantity, acquired_date) VALUES (2, 'Software Licenses', 10, '2022-03-01');

INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (1, '2023-01-01', 5, 'Excellent work');
INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (2, '2023-01-01', 4, 'Very good progress');
INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (3, '2023-01-01', 5, 'Outstanding performance');

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Project Lead');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Backend Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'Marketing Analyst');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE department_resources ADD COLUMN condition_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN tags TEXT;