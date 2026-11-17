DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    lead_emp_id INTEGER REFERENCES employees(emp_id),
    start_date DATE,
    deadline DATE,
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES employee_projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_user;

INSERT INTO departments (dept_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Human Resources', 'Building C', 150000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Operations', 'Building E', 200000.00);

INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('John', 'Doe', 'jdoe@corp.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Jane', 'Smith', 'jsmith@corp.com', 1, 92000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Alice', 'Brown', 'abrown@corp.com', 2, 70000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Bob', 'Wilson', 'bwilson@corp.com', 2, 72000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Charlie', 'Davis', 'cdavis@corp.com', 3, 60000);

INSERT INTO employee_projects (project_name, lead_emp_id, start_date, priority_level) VALUES ('Cloud Migration', 1, '2023-01-01', 1);
INSERT INTO employee_projects (project_name, lead_emp_id, start_date, priority_level) VALUES ('Ad Campaign', 3, '2023-02-15', 2);
INSERT INTO employee_projects (project_name, lead_emp_id, start_date, priority_level) VALUES ('Audit Prep', 5, '2023-03-01', 3);

INSERT INTO project_tasks (project_id, assigned_to, task_description, status, estimated_hours) VALUES (1, 1, 'Database schema update', 'IN_PROGRESS', 40);
INSERT INTO project_tasks (project_id, assigned_to, task_description, status, estimated_hours) VALUES (1, 2, 'API refactoring', 'PENDING', 60);
INSERT INTO project_tasks (project_id, assigned_to, task_description, status, estimated_hours) VALUES (2, 3, 'Social media strategy', 'COMPLETED', 20);
INSERT INTO project_tasks (project_id, assigned_to, task_description, status, estimated_hours) VALUES (2, 4, 'Creative assets creation', 'IN_PROGRESS', 30);
INSERT INTO project_tasks (project_id, assigned_to, task_description, status, estimated_hours) VALUES (3, 5, 'File organization', 'PENDING', 15);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employee_projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN comments TEXT;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;

INSERT INTO departments (dept_name, office_location, budget, contact_email) VALUES ('Research', 'Building F', 400000.00, 'research@corp.com');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, phone_number) VALUES ('Eve', 'Miller', 'emiller@corp.com', 4, 75000, '555-0101');
INSERT INTO employee_projects (project_name, lead_emp_id, start_date, priority_level, is_archived) VALUES ('Quantum Computing', 1, '2024-01-01', 1, FALSE);
INSERT INTO project_tasks (project_id, assigned_to, task_description, status, estimated_hours, priority_label) VALUES (4, 1, 'Research phase', 'PENDING', 100, 'HIGH');

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE project_tasks SET status = 'COMPLETED' WHERE status = 'IN_PROGRESS' AND estimated_hours < 20;
UPDATE departments SET budget = budget + 5000 WHERE dept_name = 'Marketing';
UPDATE employees SET is_active = FALSE WHERE email = 'cdavis@corp.com';
UPDATE employee_projects SET priority_level = 1 WHERE project_name = 'Ad Campaign';
UPDATE project_tasks SET actual_hours = estimated_hours WHERE status = 'COMPLETED';
UPDATE departments SET office_location = 'New Building A' WHERE dept_name = 'Engineering';
UPDATE employees SET middle_name = 'Ann' WHERE first_name = 'Alice';
UPDATE project_tasks SET dependency_id = 1 WHERE task_id = 2;
UPDATE employee_projects SET deadline = '2024-12-31' WHERE project_name = 'Cloud Migration';