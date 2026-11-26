DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    priority INTEGER,
    due_date DATE,
    estimated_hours INTEGER
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Human Resources', 'Building C', 150000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Finance', 'Building D', 300000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Operations', 'Building E', 400000.00);

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 95000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 75000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'Wilson', 'bob.wilson@corp.com', 70000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Charlie', 'Davis', 'charlie.davis@corp.com', 80000.00);

INSERT INTO projects (title, description, start_date, manager_id, department_id) VALUES ('Alpha', 'Core Infrastructure', '2023-01-01', 1, 1);
INSERT INTO projects (title, description, start_date, manager_id, department_id) VALUES ('Beta', 'Market Expansion', '2023-02-01', 2, 2);
INSERT INTO projects (title, description, start_date, manager_id, department_id) VALUES ('Gamma', 'Hiring Blitz', '2023-03-01', 3, 3);
INSERT INTO projects (title, description, start_date, manager_id, department_id) VALUES ('Delta', 'Annual Audit', '2023-04-01', 4, 4);
INSERT INTO projects (title, description, start_date, manager_id, department_id) VALUES ('Epsilon', 'Supply Chain', '2023-05-01', 5, 5);

INSERT INTO project_tasks (project_id, task_name, status, priority, due_date) VALUES (1, 'Setup Servers', 'Done', 1, '2023-01-15');
INSERT INTO project_tasks (project_id, task_name, status, priority, due_date) VALUES (1, 'Configure Networking', 'In Progress', 1, '2023-02-15');
INSERT INTO project_tasks (project_id, task_name, status, priority, due_date) VALUES (2, 'Ad Campaign', 'Pending', 2, '2023-03-15');
INSERT INTO project_tasks (project_id, task_name, status, priority, due_date) VALUES (2, 'Social Media', 'Pending', 2, '2023-04-15');
INSERT INTO project_tasks (project_id, task_name, status, priority, due_date) VALUES (3, 'Interview Candidates', 'In Progress', 3, '2023-05-15');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;