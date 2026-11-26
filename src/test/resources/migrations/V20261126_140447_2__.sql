DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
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
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    priority SMALLINT,
    due_date TIMESTAMP,
    estimated_hours NUMERIC(5, 1),
    progress_percentage NUMERIC(5, 2),
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    task_id INTEGER REFERENCES tasks(id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO manager_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 200000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('HR', 100000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 150000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Support', 80000.00, 'Building E');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 90000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-10', 70000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'David', 'Wilson', 'david@company.com', '2022-05-01', 65000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (4, 'Eve', 'Davis', 'eve@company.com', '2023-02-14', 75000);

INSERT INTO tasks (assigned_to, title, description, priority, due_date, estimated_hours, progress_percentage) VALUES (1, 'Database Migration', 'Migrate production database', 1, '2024-12-31', 40.0, 10.0);
INSERT INTO tasks (assigned_to, title, description, priority, due_date, estimated_hours, progress_percentage) VALUES (2, 'Security Audit', 'Review system logs', 2, '2024-11-15', 20.0, 50.0);
INSERT INTO tasks (assigned_to, title, description, priority, due_date, estimated_hours, progress_percentage) VALUES (3, 'Client Meeting', 'Present quarterly results', 3, '2024-10-20', 5.0, 100.0);
INSERT INTO tasks (assigned_to, title, description, priority, due_date, estimated_hours, progress_percentage) VALUES (4, 'Onboarding', 'Train new hires', 2, '2024-12-01', 15.0, 0.0);
INSERT INTO tasks (assigned_to, title, description, priority, due_date, estimated_hours, progress_percentage) VALUES (5, 'Bug Fix', 'Resolve UI crash', 1, '2024-10-30', 10.0, 25.0);

INSERT INTO project_assignments (employee_id, task_id, role_description, is_lead) VALUES (1, 1, 'Lead Architect', TRUE);
INSERT INTO project_assignments (employee_id, task_id, role_description, is_lead) VALUES (2, 2, 'Security Analyst', TRUE);
INSERT INTO project_assignments (employee_id, task_id, role_description, is_lead) VALUES (3, 3, 'Presenter', TRUE);
INSERT INTO project_assignments (employee_id, task_id, role_description, is_lead) VALUES (4, 4, 'Trainer', TRUE);
INSERT INTO project_assignments (employee_id, task_id, role_description, is_lead) VALUES (5, 5, 'Developer', FALSE);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN street_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE project_assignments ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE project_assignments ADD COLUMN actual_cost NUMERIC(12, 2);
ALTER TABLE project_assignments ADD COLUMN status_code INTEGER;