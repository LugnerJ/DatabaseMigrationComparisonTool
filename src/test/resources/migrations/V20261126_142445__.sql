DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline DATE,
    priority INTEGER,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    assigned_date DATE,
    role VARCHAR(100)
);

CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO dev_user;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_user;
GRANT SELECT, INSERT, UPDATE ON employees TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO dev_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Chicago');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000.00, 'Boston');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 200000.00, 'Seattle');

INSERT INTO projects (title, description, deadline, priority, department_id, status) VALUES ('Cloud Migration', 'Migrate all servers to AWS', '2025-12-31', 1, 1, 'In Progress');
INSERT INTO projects (title, description, deadline, priority, department_id, status) VALUES ('Brand Refresh', 'Update company logo and site', '2025-06-30', 2, 2, 'Pending');
INSERT INTO projects (title, description, deadline, priority, department_id, status) VALUES ('Payroll Automation', 'Implement new software', '2025-09-15', 1, 4, 'Planning');
INSERT INTO projects (title, description, deadline, priority, department_id, status) VALUES ('Office Renovation', 'Redesign workspace', '2026-01-15', 3, 3, 'Completed');
INSERT INTO projects (title, description, deadline, priority, department_id, status) VALUES ('Supply Chain Fix', 'Fix logistic bottlenecks', '2025-08-20', 1, 5, 'In Progress');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('John', 'Doe', 'jdoe@example.com', '2020-01-10', 95000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Jane', 'Smith', 'jsmith@example.com', '2019-05-22', 88000, 2);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Alice', 'Johnson', 'ajohnson@example.com', '2021-03-14', 75000, 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Bob', 'Brown', 'bbrown@example.com', '2018-11-02', 110000, 4);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Charlie', 'Davis', 'cdavis@example.com', '2022-07-01', 92000, 5);

INSERT INTO project_assignments (employee_id, project_id, assigned_date, role) VALUES (1, 1, '2024-01-05', 'Lead Architect');
INSERT INTO project_assignments (employee_id, project_id, assigned_date, role) VALUES (2, 2, '2024-02-10', 'Designer');
INSERT INTO project_assignments (employee_id, project_id, assigned_date, role) VALUES (3, 4, '2024-03-12', 'Coordinator');
INSERT INTO project_assignments (employee_id, project_id, assigned_date, role) VALUES (4, 3, '2024-04-01', 'Analyst');
INSERT INTO project_assignments (employee_id, project_id, assigned_date, role) VALUES (5, 5, '2024-05-15', 'Logistics Manager');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN cost_estimate NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;

UPDATE employees SET active = TRUE WHERE id > 0;
UPDATE departments SET internal_code = 'ENG-01' WHERE id = 1;
UPDATE departments SET internal_code = 'MKT-02' WHERE id = 2;
UPDATE departments SET internal_code = 'HR-03' WHERE id = 3;
UPDATE departments SET internal_code = 'FIN-04' WHERE id = 4;
UPDATE departments SET internal_code = 'OPS-05' WHERE id = 5;

UPDATE projects SET cost_estimate = 50000.00 WHERE id = 1;
UPDATE projects SET cost_estimate = 20000.00 WHERE id = 2;
UPDATE projects SET cost_estimate = 15000.00 WHERE id = 3;
UPDATE projects SET cost_estimate = 100000.00 WHERE id = 4;
UPDATE projects SET cost_estimate = 30000.00 WHERE id = 5;

UPDATE project_assignments SET hours_allocated = 120 WHERE id = 1;
UPDATE project_assignments SET hours_allocated = 80 WHERE id = 2;
UPDATE project_assignments SET hours_allocated = 40 WHERE id = 3;
UPDATE project_assignments SET hours_allocated = 60 WHERE id = 4;
UPDATE project_assignments SET hours_allocated = 100 WHERE id = 5;

ALTER TABLE employees RENAME COLUMN middle_name TO middle_initial;
ALTER TABLE departments RENAME COLUMN name TO department_name;
ALTER TABLE projects RENAME COLUMN title TO project_name;
ALTER TABLE projects RENAME COLUMN description TO project_description;
ALTER TABLE project_assignments RENAME COLUMN role TO job_title;

ALTER TABLE departments ALTER COLUMN department_name TYPE VARCHAR(300);
ALTER TABLE employees ALTER COLUMN first_name TYPE VARCHAR(150);
ALTER TABLE employees ALTER COLUMN last_name TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(300);