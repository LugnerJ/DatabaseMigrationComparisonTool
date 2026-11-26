DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS project_meta;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS data_entry_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation DECIMAL(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    salary INT,
    hire_date DATE,
    dept_id INT REFERENCES departments(id),
    rank_level INT DEFAULT 1,
    status_code VARCHAR(10)
);
CREATE TABLE project_meta (
    id SERIAL PRIMARY KEY,
    project_title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_score INT,
    budget_cap DECIMAL(15, 2),
    manager_id INT REFERENCES employees(id)
);
CREATE TABLE department_staff (
    id SERIAL PRIMARY KEY,
    dept_id INT REFERENCES departments(id),
    employee_id INT REFERENCES employees(id),
    role_title VARCHAR(50),
    assignment_date DATE
);
CREATE TABLE department_resources (
    id SERIAL PRIMARY KEY,
    dept_id INT REFERENCES departments(id),
    resource_name VARCHAR(100),
    quantity INT,
    last_maintenance DATE
);
CREATE TABLE employee_performance (
    id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(id),
    review_date DATE,
    rating INT,
    comments TEXT,
    reviewer_id INT REFERENCES employees(id)
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES project_meta(id),
    employee_id INT REFERENCES employees(id),
    allocation_percentage INT,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE USER data_entry_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_meta TO manager_role;
GRANT SELECT, INSERT, UPDATE ON department_staff TO manager_role;
GRANT SELECT, INSERT, UPDATE ON department_resources TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON project_meta TO analyst_role;
GRANT SELECT ON department_staff TO analyst_role;
GRANT SELECT ON department_resources TO analyst_role;
GRANT SELECT ON employee_performance TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;
GRANT SELECT, INSERT ON departments TO data_entry_user;
GRANT SELECT, INSERT ON employees TO data_entry_user;
GRANT SELECT, INSERT ON project_meta TO data_entry_user;
GRANT SELECT, INSERT ON department_staff TO data_entry_user;
GRANT SELECT, INSERT ON department_resources TO data_entry_user;
GRANT SELECT, INSERT ON project_assignments TO data_entry_user;
GRANT manager_role TO data_entry_user;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN audit_notes TEXT;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_meta ADD COLUMN milestone_count INT;
ALTER TABLE project_meta ADD COLUMN client_ref VARCHAR(50);
ALTER TABLE department_staff ADD COLUMN shift_pattern VARCHAR(20);
ALTER TABLE department_staff ADD COLUMN badge_id VARCHAR(50);
ALTER TABLE department_resources ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE department_resources ADD COLUMN depreciation_rate DECIMAL(5, 2);
ALTER TABLE employee_performance ADD COLUMN training_hours INT;
ALTER TABLE employee_performance ADD COLUMN bonus_amount DECIMAL(12, 2);
ALTER TABLE project_assignments ADD COLUMN phase_id INT;
ALTER TABLE project_assignments ADD COLUMN time_log_hours INT;
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Engineering', 'Floor 1', 500000.00);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Human Resources', 'Floor 2', 200000.00);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000, 1);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 92000, 1);
INSERT INTO project_meta (project_title, start_date, priority_score, budget_cap) VALUES ('Cloud Migration', '2023-01-01', 10, 100000.00);
INSERT INTO department_resources (dept_id, resource_name, quantity) VALUES (1, 'Server Rack', 5);
INSERT INTO employee_performance (employee_id, review_date, rating) VALUES (1, '2023-12-01', 5);
INSERT INTO project_assignments (project_id, employee_id, allocation_percentage) VALUES (1, 1, 100);