DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS team_member;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER team_member WITH PASSWORD 'iAmAHighlySecure!Password!1';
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
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    priority INTEGER
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assignment_date DATE DEFAULT CURRENT_DATE
);
GRANT SELECT ON departments TO team_member;
GRANT SELECT ON employees TO team_member;
GRANT SELECT ON projects TO team_member;
GRANT SELECT ON tasks TO team_member;
GRANT SELECT ON project_assignments TO team_member;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building C', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building A', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Research', 'Building D', 800000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('John', 'Doe', 'j.doe@company.com', 1, '2020-01-15', 95000.00, 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Jane', 'Smith', 'j.smith@company.com', 2, '2019-03-22', 80000.00, 'HR Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Alice', 'Brown', 'a.brown@company.com', 1, '2021-06-10', 92000.00, 'Software Developer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Bob', 'Wilson', 'b.wilson@company.com', 3, '2022-02-01', 75000.00, 'Marketing Analyst');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Charlie', 'Davis', 'c.davis@company.com', 5, '2018-11-12', 110000.00, 'Researcher');
INSERT INTO projects (project_name, description, start_date, end_date, manager_id, status, priority) VALUES ('Alpha', 'Core infrastructure upgrade', '2023-01-01', '2023-12-31', 1, 'In Progress', 1);
INSERT INTO projects (project_name, description, start_date, end_date, manager_id, status, priority) VALUES ('Beta', 'Market expansion strategy', '2023-02-15', '2023-08-30', 4, 'Planning', 2);
INSERT INTO projects (project_name, description, start_date, end_date, manager_id, status, priority) VALUES ('Gamma', 'New product research', '2023-03-01', '2024-03-01', 5, 'Active', 1);
INSERT INTO tasks (project_id, title, details, assigned_to, due_date, is_completed, estimated_hours) VALUES (1, 'Server Migrations', 'Move data to new cluster', 1, '2023-06-01', FALSE, 40);
INSERT INTO tasks (project_id, title, details, assigned_to, due_date, is_completed, estimated_hours) VALUES (1, 'Load Balancer Config', 'Optimize routing', 3, '2023-06-15', FALSE, 24);
INSERT INTO tasks (project_id, title, details, assigned_to, due_date, is_completed, estimated_hours) VALUES (2, 'Social Media Campaign', 'Plan content calendar', 4, '2023-05-20', TRUE, 16);
INSERT INTO tasks (project_id, title, details, assigned_to, due_date, is_completed, estimated_hours) VALUES (3, 'Prototype Phase', 'Initial testing of components', 5, '2023-07-01', FALSE, 120);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Project Manager');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 3, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 4, 'Analyst');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 5, 'Lead Researcher');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE employee_id = 5;
UPDATE projects SET budget_estimate = 50000.00 WHERE project_id = 1;
UPDATE projects SET budget_estimate = 20000.00 WHERE project_id = 2;
UPDATE projects SET budget_estimate = 100000.00 WHERE project_id = 3;
UPDATE tasks SET severity_level = 'High' WHERE task_id = 1;
UPDATE tasks SET severity_level = 'Medium' WHERE task_id = 2;
UPDATE tasks SET severity_level = 'Low' WHERE task_id = 3;
UPDATE tasks SET severity_level = 'High' WHERE task_id = 4;
UPDATE departments SET internal_code = 'ENG-01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'HR-01' WHERE department_id = 2;
UPDATE departments SET internal_code = 'MKT-01' WHERE department_id = 3;
UPDATE departments SET internal_code = 'FIN-01' WHERE department_id = 4;
UPDATE departments SET internal_code = 'RND-01' WHERE department_id = 5;