DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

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
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    progress_percentage INTEGER DEFAULT 0
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

GRANT manager_role TO analyst_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building A', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Building C', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building D', 400000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary, status) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 95000, 'Active');
INSERT INTO employees (department_id, first_name, last_name, email, salary, status) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', 105000, 'Active');
INSERT INTO employees (department_id, first_name, last_name, email, salary, status) VALUES (2, 'Bob', 'Johnson', 'bob.j@corp.com', 75000, 'Active');
INSERT INTO employees (department_id, first_name, last_name, email, salary, status) VALUES (3, 'Alice', 'Williams', 'alice.w@corp.com', 80000, 'Active');
INSERT INTO employees (department_id, first_name, last_name, email, salary, status) VALUES (4, 'Charlie', 'Brown', 'charlie.b@corp.com', 85000, 'Active');

INSERT INTO projects (department_id, name, description, priority) VALUES (1, 'Cloud Migration', 'Move servers to AWS', 1);
INSERT INTO projects (department_id, name, description, priority) VALUES (2, 'Q4 Campaign', 'Global branding strategy', 2);
INSERT INTO projects (department_id, name, description, priority) VALUES (1, 'API Refactoring', 'Update internal REST endpoints', 3);

INSERT INTO project_tasks (project_id, title, assigned_to, progress_percentage) VALUES (1, 'Setup VPC', 1, 100);
INSERT INTO project_tasks (project_id, title, assigned_to, progress_percentage) VALUES (1, 'Configure S3', 2, 50);
INSERT INTO project_tasks (project_id, title, assigned_to, progress_percentage) VALUES (2, 'Market Analysis', 3, 75);
INSERT INTO project_tasks (project_id, title, assigned_to, progress_percentage) VALUES (3, 'Auth Service', 1, 25);
INSERT INTO project_tasks (project_id, title, assigned_to, progress_percentage) VALUES (3, 'Logging Service', 2, 10);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(500);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;

UPDATE projects SET budget_estimate = 50000.00 WHERE project_id = 1;
UPDATE projects SET budget_estimate = 20000.00 WHERE project_id = 2;
UPDATE projects SET budget_estimate = 35000.00 WHERE project_id = 3;

UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 2;
UPDATE project_tasks SET estimated_hours = 60 WHERE task_id = 3;
UPDATE project_tasks SET estimated_hours = 80 WHERE task_id = 4;
UPDATE project_tasks SET estimated_hours = 30 WHERE task_id = 5;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE employee_id = 5;

UPDATE departments SET contact_email = 'eng@corp.com' WHERE department_id = 1;
UPDATE departments SET contact_email = 'mkt@corp.com' WHERE department_id = 2;
UPDATE departments SET contact_email = 'hr@corp.com' WHERE department_id = 3;
UPDATE departments SET contact_email = 'ops@corp.com' WHERE department_id = 4;
UPDATE departments SET contact_email = 'sales@corp.com' WHERE department_id = 5;

INSERT INTO project_members (project_id, employee_id, role_name, hours_allocated) VALUES (1, 1, 'Lead', 160);
INSERT INTO project_members (project_id, employee_id, role_name, hours_allocated) VALUES (1, 2, 'Developer', 120);
INSERT INTO project_members (project_id, employee_id, role_name, hours_allocated) VALUES (2, 3, 'Analyst', 80);
INSERT INTO project_members (project_id, employee_id, role_name, hours_allocated) VALUES (3, 1, 'Architect', 200);
INSERT INTO project_members (project_id, employee_id, role_name, hours_allocated) VALUES (3, 2, 'Tester', 40);