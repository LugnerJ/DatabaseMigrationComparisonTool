DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS junior_dev;
DROP ROLE IF EXISTS senior_dev;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    hire_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE manager_role;
CREATE ROLE junior_dev;
CREATE ROLE senior_dev;
CREATE USER emp_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO senior_dev;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO senior_dev;
GRANT SELECT ON departments TO junior_dev;
GRANT SELECT ON projects TO junior_dev;
GRANT manager_role TO emp_admin;
GRANT senior_dev TO project_lead;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'London', 200000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000);
INSERT INTO projects (title, description, start_date, status) VALUES ('Cloud Migration', 'Migrate on-prem servers to cloud', '2023-01-01', 'in-progress');
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Setup VPC', 1, 20);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Database Migration', 2, 40);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'CI/CD Pipeline', 1, 30);
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
UPDATE employees SET salary = salary + 5000 WHERE department_id = 1;
UPDATE projects SET status = 'active' WHERE start_date < CURRENT_DATE;
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Paris', 300000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 70000);
INSERT INTO projects (title, description, start_date, status) VALUES ('New Brand Campaign', 'Global marketing initiative', '2023-06-01', 'planned');
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Market Research', 1, 50);
UPDATE project_tasks SET is_completed = TRUE WHERE project_id = 1 AND title = 'Setup VPC';
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Tokyo', 400000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('David', 'Miller', 'david@company.com', 3, 75000);
INSERT INTO projects (title, description, start_date, status) VALUES ('Q4 Sales Drive', 'Drive sales revenue in Asia', '2023-09-01', 'planned');
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (3, 'Lead Generation', 1, 100);
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Marketing Manager');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 4, 'Sales Lead');
UPDATE employees SET salary = salary * 1.05 WHERE salary < 80000;
UPDATE projects SET status = 'completed' WHERE id = 1 AND status = 'in-progress';
INSERT INTO departments (name, location, budget) VALUES ('Legal', 'Berlin', 150000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Eve', 'Wilson', 'eve@company.com', 4, 110000);
UPDATE project_tasks SET actual_hours = estimated_hours WHERE is_completed = TRUE;
INSERT INTO projects (title, description, start_date, status) VALUES ('Compliance Audit', 'Annual legal audit', '2023-11-01', 'planned');
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (4, 'Documentation Review', 1, 60);
INSERT INTO project_members (project_id, employee_id, role) VALUES (4, 5, 'Legal Counsel');
UPDATE employees SET email = 'e.wilson@company.com' WHERE email = 'eve@company.com';
UPDATE departments SET budget = budget + 50000 WHERE name = 'Engineering';
UPDATE projects SET client_name = 'TechCorp' WHERE id = 1;
UPDATE projects SET client_name = 'GlobalBrand' WHERE id = 2;
UPDATE projects SET client_name = 'AsianMarkets' WHERE id = 3;
UPDATE projects SET client_name = 'Internal' WHERE id = 4;
UPDATE project_tasks SET deadline = '2024-01-01 17:00:00' WHERE project_id = 1;
UPDATE project_tasks SET deadline = '2024-02-01 17:00:00' WHERE project_id = 2;
UPDATE project_tasks SET deadline = '2024-03-01 17:00:00' WHERE project_id = 3;
UPDATE project_tasks SET deadline = '2024-04-01 17:00:00' WHERE project_id = 4;
UPDATE employees SET phone_number = '555-0101' WHERE first_name = 'Alice';
UPDATE employees SET phone_number = '555-0102' WHERE first_name = 'Bob';
UPDATE employees SET phone_number = '555-0103' WHERE first_name = 'Charlie';
UPDATE employees SET phone_number = '555-0104' WHERE first_name = 'David';
UPDATE employees SET phone_number = '555-0105' WHERE first_name = 'Eve';
UPDATE employees SET address = '123 Main St' WHERE first_name = 'Alice';
UPDATE employees SET address = '456 Oak St' WHERE first_name = 'Bob';
UPDATE employees SET address = '789 Pine St' WHERE first_name = 'Charlie';
UPDATE employees SET address = '101 Maple St' WHERE first_name = 'David';
UPDATE employees SET address = '202 Cedar St' WHERE first_name = 'Eve'