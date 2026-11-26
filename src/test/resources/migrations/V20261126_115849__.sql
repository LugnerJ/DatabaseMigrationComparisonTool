DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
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
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    department_id INT REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INT REFERENCES employees(employee_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INT DEFAULT 1,
    assigned_to INT REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO staff_user;
GRANT SELECT ON employees TO staff_user;
GRANT SELECT, UPDATE ON project_tasks TO staff_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 200000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building C', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Building E', 250000.00);

INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', 85000.00, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Bob', 'Johnson', 'bob@company.com', 75000.00, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', 65000.00, 2);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('David', 'Wilson', 'david@company.com', 95000.00, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Eve', 'Davis', 'eve@company.com', 70000.00, 3);

INSERT INTO projects (project_name, start_date, status, manager_id) VALUES ('Cloud Migration', '2023-01-01', 'active', 1);
INSERT INTO projects (project_name, start_date, status, manager_id) VALUES ('Marketing Campaign', '2023-02-01', 'active', 3);
INSERT INTO projects (project_name, start_date, status, manager_id) VALUES ('Internal Portal', '2023-03-01', 'planned', 4);

INSERT INTO project_tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'Setup Servers', 'Configure AWS instances', 1, 2);
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'Data Migration', 'Move legacy data', 2, 4);
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to) VALUES (2, 'Social Media Post', 'Design graphics', 1, 3);
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to) VALUES (3, 'Requirement Gathering', 'Talk to stakeholders', 3, 1);

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 3, 'Specialist');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 4, 'Consultant');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 5, 'Assistant');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE employee_id = 5;

UPDATE projects SET description = 'Full migration to cloud environment' WHERE project_id = 1;
UPDATE projects SET description = 'Q1 Marketing outreach' WHERE project_id = 2;
UPDATE projects SET description = 'Company internal dashboard' WHERE project_id = 3;

UPDATE departments SET manager_email = 'mgr1@company.com' WHERE department_id = 1;
UPDATE departments SET manager_email = 'mgr2@company.com' WHERE department_id = 2;
UPDATE departments SET manager_email = 'mgr3@company.com' WHERE department_id = 3;
UPDATE departments SET manager_email = 'mgr4@company.com' WHERE department_id = 4;
UPDATE departments SET manager_email = 'mgr5@company.com' WHERE department_id = 5;

UPDATE project_tasks SET deadline = '2023-12-31' WHERE task_id = 1;
UPDATE project_tasks SET deadline = '2023-11-30' WHERE task_id = 2;
UPDATE project_tasks SET deadline = '2023-10-31' WHERE task_id = 3;
UPDATE project_tasks SET deadline = '2023-09-30' WHERE task_id = 4;

ALTER TABLE employees RENAME COLUMN hire_date TO joined_at;
ALTER TABLE projects RENAME COLUMN status TO state;
ALTER TABLE project_tasks RENAME COLUMN title TO task_name;

ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(14, 2);
ALTER TABLE departments ALTER COLUMN budget TYPE NUMERIC(18, 2);
ALTER TABLE project_assignments ALTER COLUMN role SET DEFAULT 'Standard Member';