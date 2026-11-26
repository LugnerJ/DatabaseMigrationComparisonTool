DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS worker_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(12, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_date DATE DEFAULT CURRENT_DATE,
    role_description VARCHAR(255)
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE worker_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO worker_user;
GRANT SELECT ON employees TO worker_user;
GRANT SELECT, UPDATE ON projects TO worker_user;
GRANT SELECT, UPDATE ON project_tasks TO worker_user;
GRANT SELECT ON project_assignments TO worker_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'London', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Paris', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Tokyo', 350000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Berlin', 200000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 92000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Alice', 'Johnson', 'alice.j@corp.com', '2019-06-10', 78000, 2);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Bob', 'Brown', 'bob.b@corp.com', '2022-11-05', 65000, 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Charlie', 'Davis', 'charlie.d@corp.com', '2023-01-20', 72000, 4);

INSERT INTO projects (title, description, start_date, end_date, status, department_id) VALUES ('Cloud Migration', 'Moving infra to AWS', '2023-01-01', '2023-12-31', 'In Progress', 1);
INSERT INTO projects (title, description, start_date, end_date, status, department_id) VALUES ('Q3 Marketing Campaign', 'Social media blitz', '2023-07-01', '2023-09-30', 'Planned', 2);
INSERT INTO projects (title, description, start_date, end_date, status, department_id) VALUES ('Internal Audit', 'Annual review', '2023-05-01', '2023-06-01', 'Completed', 4);
INSERT INTO projects (title, description, start_date, end_date, status, department_id) VALUES ('Hiring Spree', 'Recruit 10 engineers', '2023-02-01', '2023-08-01', 'Active', 3);
INSERT INTO projects (title, description, start_date, end_date, status, department_id) VALUES ('Global Sales Expansion', 'Enter Asian markets', '2023-03-01', '2024-03-01', 'Active', 5);

INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Setup VPC', 1, '2023-02-15');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Database Migration', 1, '2023-05-20');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (2, 'Design Ad Creatives', 2, '2023-07-15');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (3, 'Review Ledger', 1, '2023-05-15');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (4, 'Post Job Ads', 3, '2023-02-20');

INSERT INTO project_assignments (employee_id, task_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (employee_id, task_id, role_description) VALUES (2, 2, 'DBA');
INSERT INTO project_assignments (employee_id, task_id, role_description) VALUES (3, 3, 'Campaign Manager');
INSERT INTO project_assignments (employee_id, task_id, role_description) VALUES (5, 4, 'HR Coordinator');
INSERT INTO project_assignments (employee_id, task_id, role_description) VALUES (4, 5, 'Financial Auditor');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;