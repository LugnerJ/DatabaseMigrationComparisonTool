DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP USER IF EXISTS project_user;
CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE USER project_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT manager_role TO project_user;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    established_date DATE
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    status VARCHAR(50)
);
CREATE TABLE project_metadata (
    proj_id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    priority_level INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES project_metadata(proj_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    resource_type VARCHAR(100),
    quantity INTEGER,
    last_inventory_check DATE
);
CREATE TABLE employee_performance (
    perf_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    proj_id INTEGER REFERENCES project_metadata(proj_id),
    role_description VARCHAR(255),
    assigned_date DATE
);
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_metadata TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO manager_role;
GRANT SELECT, INSERT, UPDATE ON department_resources TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON project_metadata TO analyst_role;
GRANT SELECT ON project_milestones TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;
INSERT INTO departments (name, budget, location, established_date) VALUES ('Engineering', 5000000, 'New York', '2010-01-01');
INSERT INTO departments (name, budget, location, established_date) VALUES ('Marketing', 2000000, 'San Francisco', '2012-05-15');
INSERT INTO departments (name, budget, location, established_date) VALUES ('Sales', 1500000, 'Chicago', '2015-08-20');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, status) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-02-01', 1, 95000, 'active');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, status) VALUES ('Bob', 'Johnson', 'bob@company.com', '2021-03-15', 1, 85000, 'active');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, status) VALUES ('Charlie', 'Davis', 'charlie@company.com', '2019-11-10', 2, 75000, 'active');
INSERT INTO project_metadata (title, description, priority_level) VALUES ('Alpha', 'Core System Upgrade', 1);
INSERT INTO project_metadata (title, description, priority_level) VALUES ('Beta', 'Market Expansion', 2);
INSERT INTO project_milestones (proj_id, milestone_name, due_date) VALUES (1, 'Requirement Analysis', '2024-06-01');
INSERT INTO project_milestones (proj_id, milestone_name, due_date) VALUES (1, 'Development Start', '2024-07-01');
INSERT INTO project_milestones (proj_id, milestone_name, due_date) VALUES (2, 'Campaign Strategy', '2024-09-01');
INSERT INTO employee_performance (emp_id, review_date, rating, comments) VALUES (1, '2023-12-31', 5, 'Excellent performance');
INSERT INTO employee_performance (emp_id, review_date, rating, comments) VALUES (2, '2023-12-31', 4, 'Very good contribution');
INSERT INTO project_assignments (emp_id, proj_id, role_description, assigned_date) VALUES (1, 1, 'Lead Architect', '2024-01-01');
INSERT INTO project_assignments (emp_id, proj_id, role_description, assigned_date) VALUES (2, 1, 'Developer', '2024-01-01');
INSERT INTO department_resources (dept_id, resource_type, quantity, last_inventory_check) VALUES (1, 'Server Rack', 10, '2024-01-10');
INSERT INTO department_resources (dept_id, resource_type, quantity, last_inventory_check) VALUES (1, 'Workstation', 50, '2024-01-10');
INSERT INTO department_resources (dept_id, resource_type, quantity, last_inventory_check) VALUES (2, 'Laptop', 20, '2024-01-15');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE project_metadata ADD COLUMN manager_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_milestones ADD COLUMN assigned_to INTEGER;
ALTER TABLE employee_performance ADD COLUMN self_assessment TEXT;
ALTER TABLE employee_performance ADD COLUMN peer_feedback TEXT;
ALTER TABLE project_assignments ADD COLUMN is_primary_project BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE department_resources ADD COLUMN manufacturer VARCHAR(100);
ALTER TABLE department_resources ADD COLUMN procurement_cost NUMERIC(12, 2);