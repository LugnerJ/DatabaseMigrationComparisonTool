DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    role_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_level INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(200),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 100000.00, 'Chicago');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000.00, 'London');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 450000.00, 'Berlin');

INSERT INTO employees (first_name, last_name, email, department_id, salary, role_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000, 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, role_title) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000, 'Software Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, role_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 70000, 'Marketing Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, salary, role_title) VALUES ('David', 'Davis', 'david@company.com', 4, 110000, 'Financial Analyst');
INSERT INTO employees (first_name, last_name, email, department_id, salary, role_title) VALUES ('Eve', 'Evans', 'eve@company.com', 3, 65000, 'HR Coordinator');

INSERT INTO projects (project_name, start_date, end_date, priority, manager_id, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 1, 'In Progress');
INSERT INTO projects (project_name, start_date, end_date, priority, manager_id, status) VALUES ('Brand Refresh', '2023-03-01', '2023-09-01', 2, 3, 'Planning');
INSERT INTO projects (project_name, start_date, end_date, priority, manager_id, status) VALUES ('Audit 2023', '2023-05-01', '2023-11-30', 3, 4, 'Active');

INSERT INTO tasks (project_id, description, assigned_to, due_date, estimated_hours, complexity_level) VALUES (1, 'Refactor DB schema', 1, '2023-06-01', 40, 5);
INSERT INTO tasks (project_id, description, assigned_to, due_date, estimated_hours, complexity_level) VALUES (1, 'Migrate User Tables', 2, '2023-06-15', 60, 4);
INSERT INTO tasks (project_id, description, assigned_to, due_date, estimated_hours, complexity_level) VALUES (2, 'Design new logo', 3, '2023-07-01', 20, 3);
INSERT INTO tasks (project_id, description, assigned_to, due_date, estimated_hours, complexity_level) VALUES (3, 'Review Expense Logs', 4, '2023-08-01', 80, 5);

INSERT INTO project_assignments (employee_id, project_id, role_description, allocation_percentage, start_date) VALUES (1, 1, 'Technical Lead', 100, '2023-01-01');
INSERT INTO project_assignments (employee_id, project_id, role_description, allocation_percentage, start_date) VALUES (2, 1, 'Implementer', 100, '2023-01-01');
INSERT INTO project_assignments (employee_id, project_id, role_description, allocation_percentage, start_date) VALUES (3, 2, 'Creative Director', 50, '2023-03-01');
INSERT INTO project_assignments (employee_id, project_id, role_description, allocation_percentage, start_date) VALUES (4, 3, 'Financial Auditor', 100, '2023-05-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN residence_city VARCHAR(100);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;