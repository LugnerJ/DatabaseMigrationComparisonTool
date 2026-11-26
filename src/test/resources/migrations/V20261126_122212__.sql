DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS data_analyst_user;
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE data_analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    start_date DATE,
    deadline DATE,
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER DEFAULT 0
);
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 150000, 'Chicago');
INSERT INTO projects (title, department_id, start_date, status) VALUES ('Cloud Migration', 1, '2023-01-01', 'active');
INSERT INTO projects (title, department_id, start_date, status) VALUES ('SEO Optimization', 2, '2023-02-01', 'planned');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Johnson', 'bob@company.com', 2, 80000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Davis', 'charlie@company.com', 1, 105000);
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (1, 1, 'Lead Architect', 40);
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (2, 2, 'Content Strategist', 20);
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (3, 1, 'DevOps Engineer', 35);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
INSERT INTO departments (name, budget, location) VALUES ('Operations', 300000, 'Austin');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 100000, 'Seattle');
INSERT INTO projects (title, department_id, start_date, status) VALUES ('Infrastructure Upgrade', 1, '2023-05-01', 'planned');
INSERT INTO projects (title, department_id, start_date, status) VALUES ('Talent Acquisition', 5, '2023-06-01', 'planned');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Diana', 'Prince', 'diana@company.com', 3, 75000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Edward', 'Norton', 'edward@company.com', 4, 85000);
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (4, 3, 'Account Manager', 25);
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (5, 3, 'Site Reliability', 30);
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (1, 3, 'Security Audit', 15);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Fiona', 'Gallagher', 'fiona@company.com', 5, 65000);
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (6, 4, 'Recruiter', 40);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_id VARCHAR(50);
INSERT INTO projects (title, department_id, start_date, status) VALUES ('Network Optimization', 1, '2023-07-01', 'planned');
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (3, 5, 'Network Admin', 25);
UPDATE projects SET status = 'completed' WHERE title = 'Cloud Migration';
UPDATE employees SET salary = salary + 5000 WHERE department_id = 1;
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('George', 'Lucas', 'george@company.com', 4, 90000);
INSERT INTO projects (title, department_id, start_date, status) VALUES ('Supply Chain Update', 4, '2023-08-01', 'planned');
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (7, 6, 'Logistics Lead', 40);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN milestone_complete BOOLEAN DEFAULT FALSE;
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Hannah', 'Abbott', 'hannah@company.com', 2, 72000);
INSERT INTO projects (title, department_id, start_date, status) VALUES ('Social Media Campaign', 2, '2023-09-01', 'planned');
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (8, 7, 'Social Media Manager', 30);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(150);
ALTER TABLE departments ALTER COLUMN location SET DATA TYPE VARCHAR(150);
UPDATE departments SET region = 'North America' WHERE location LIKE '%New York%';
UPDATE departments SET region = 'West Coast' WHERE location LIKE '%San Francisco%';
UPDATE departments SET region = 'Central' WHERE location LIKE '%Chicago%';
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Ian', 'Malcolm', 'ian@company.com', 1, 98000);
INSERT INTO projects (title, department_id, start_date, status) VALUES ('Chaos Theory Simulation', 1, '2023-10-01', 'active');
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (9, 8, 'Researcher', 50);