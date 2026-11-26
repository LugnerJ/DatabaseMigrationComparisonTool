DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS client_contacts;
DROP TABLE IF EXISTS clients;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER
);

CREATE TABLE clients (
    id SERIAL PRIMARY KEY,
    company_name VARCHAR(255),
    industry VARCHAR(100),
    registration_number VARCHAR(50)
);

CREATE TABLE client_contacts (
    id SERIAL PRIMARY KEY,
    client_id INTEGER REFERENCES clients(id),
    full_name VARCHAR(255),
    phone_number VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    client_id INTEGER REFERENCES clients(id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    priority INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO dev_user;
GRANT SELECT, INSERT, UPDATE ON employees TO dev_user;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO dev_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON clients TO analyst_user;
GRANT SELECT ON client_contacts TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 100000.00);
INSERT INTO departments (name, budget) VALUES ('Finance', 150000.00);
INSERT INTO departments (name, budget) VALUES ('Operations', 200000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, '2021-03-22', 88000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Davis', 'charlie@company.com', 2, '2019-11-05', 75000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Diana', 'Evans', 'diana@company.com', 3, '2022-06-10', 65000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Edward', 'Franklin', 'edward@company.com', 4, '2018-08-30', 92000);

INSERT INTO clients (company_name, industry, registration_number) VALUES ('TechCorp', 'Software', 'TC-12345');
INSERT INTO clients (company_name, industry, registration_number) VALUES ('RetailGroup', 'Retail', 'RG-67890');
INSERT INTO clients (company_name, industry, registration_number) VALUES ('BuildCo', 'Construction', 'BC-55443');

INSERT INTO client_contacts (client_id, full_name, phone_number) VALUES (1, 'Fiona Miller', '555-0101');
INSERT INTO client_contacts (client_id, full_name, phone_number) VALUES (1, 'George Harris', '555-0102');
INSERT INTO client_contacts (client_id, full_name, phone_number) VALUES (2, 'Hannah Scott', '555-0103');
INSERT INTO client_contacts (client_id, full_name, phone_number) VALUES (3, 'Ian Wright', '555-0104');

INSERT INTO projects (title, client_id, start_date, end_date, status) VALUES ('System Migration', 1, '2023-01-01', '2023-12-31', 'InProgress');
INSERT INTO projects (title, client_id, start_date, end_date, status) VALUES ('Marketing Revamp', 2, '2023-02-15', '2023-08-15', 'Planned');
INSERT INTO projects (title, client_id, start_date, end_date, status) VALUES ('Warehouse Expansion', 3, '2023-03-10', '2024-03-10', 'Active');

INSERT INTO project_tasks (project_id, description, assigned_to, priority, deadline) VALUES (1, 'Database Schema Design', 1, 1, '2023-02-01 17:00:00');
INSERT INTO project_tasks (project_id, description, assigned_to, priority, deadline) VALUES (1, 'API Integration', 2, 2, '2023-03-01 17:00:00');
INSERT INTO project_tasks (project_id, description, assigned_to, priority, deadline) VALUES (2, 'Brand Audit', 3, 1, '2023-04-01 17:00:00');
INSERT INTO project_tasks (project_id, description, assigned_to, priority, deadline) VALUES (3, 'Permit Filing', 5, 1, '2023-05-01 17:00:00');

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Backend Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 3, 'Marketing Lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 5, 'Finance Lead');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE clients ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE clients ADD COLUMN region VARCHAR(100);

UPDATE employees SET phone_number = '555-1000' WHERE id = 1;
UPDATE employees SET phone_number = '555-1001' WHERE id = 2;
UPDATE employees SET phone_number = '555-1002' WHERE id = 3;
UPDATE employees SET phone_number = '555-1003' WHERE id = 4;
UPDATE employees SET phone_number = '555-1004' WHERE id = 5;

UPDATE projects SET manager_id = 1 WHERE id = 1;
UPDATE projects SET manager_id = 3 WHERE id = 2;
UPDATE projects SET manager_id = 5 WHERE id = 3;

UPDATE projects SET budget_estimate = 50000.00 WHERE id = 1;
UPDATE projects SET budget_estimate = 25000.00 WHERE id = 2;
UPDATE projects SET budget_estimate = 75000.00 WHERE id = 3;

UPDATE clients SET contact_email = 'contact@techcorp.com', region = 'North America' WHERE id = 1;
UPDATE clients SET contact_email = 'info@retailgroup.com', region = 'Europe' WHERE id = 2;
UPDATE clients SET contact_email = 'support@buildco.com', region = 'Asia' WHERE id = 3;