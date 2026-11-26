DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS reporting_user;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    budget NUMERIC(15, 2),
    location_city VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INT REFERENCES departments(dept_id),
    status VARCHAR(20)
);

CREATE TABLE department_resources (
    resource_id INT PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    resource_name VARCHAR(100),
    quantity INT,
    last_maintained DATE
);

CREATE TABLE employee_performance (
    performance_id INT PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    review_date DATE,
    rating INT,
    comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    project_name VARCHAR(100),
    hours_allocated INT
);

CREATE ROLE analyst_role;
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;
GRANT analyst_role TO reporting_user;

INSERT INTO departments (dept_id, dept_name, dept_code, budget, location_city) VALUES
(1, 'Engineering', 'ENG', 500000.00, 'New York'),
(2, 'Human Resources', 'HR', 150000.00, 'Chicago'),
(3, 'Finance', 'FIN', 300000.00, 'San Francisco'),
(4, 'Marketing', 'MKT', 250000.00, 'Austin'),
(5, 'Sales', 'SAL', 400000.00, 'Seattle'),
(6, 'Legal', 'LEG', 200000.00, 'Boston'),
(7, 'IT Operations', 'ITO', 350000.00, 'Denver'),
(8, 'Product', 'PROD', 450000.00, 'Portland'),
(9, 'Customer Support', 'SUP', 120000.00, 'Atlanta'),
(10, 'Research', 'RES', 600000.00, 'Boulder');

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, status) VALUES
(101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, 1, 'Active'),
(102, 'Bob', 'Jones', 'bob@company.com', '2019-03-22', 72000.00, 2, 'Active'),
(103, 'Charlie', 'Brown', 'charlie@company.com', '2021-06-10', 95000.00, 3, 'Active'),
(104, 'Diana', 'Prince', 'diana@company.com', '2018-11-05', 88000.00, 4, 'Active'),
(105, 'Edward', 'Norton', 'edward@company.com', '2022-02-28', 79000.00, 5, 'Active'),
(106, 'Fiona', 'Gallagher', 'fiona@company.com', '2017-09-12', 92000.00, 6, 'Active'),
(107, 'George', 'Costanza', 'george@company.com', '2023-04-01', 75000.00, 7, 'Active'),
(108, 'Hannah', 'Abbott', 'hannah@company.com', '2020-08-19', 82000.00, 8, 'Active'),
(109, 'Ian', 'Malcolm', 'ian@company.com', '2021-12-05', 68000.00, 9, 'Active'),
(110, 'Julia', 'Roberts', 'julia@company.com', '2016-05-20', 105000.00, 10, 'Active');

INSERT INTO employee_performance (performance_id, emp_id, review_date, rating, comments) VALUES
(1, 101, '2023-01-01', 5, 'Excellent performance'),
(2, 102, '2023-01-01', 4, 'Very good work'),
(3, 103, '2023-01-01', 5, 'Exceptional detail'),
(4, 104, '2023-01-01', 3, 'Meets expectations'),
(5, 105, '2023-01-01', 4, 'Strong results'),
(6, 106, '2023-01-01', 5, 'Highly reliable'),
(7, 107, '2023-01-01', 4, 'Rapid onboarding'),
(8, 108, '2023-01-01', 3, 'Consistent quality'),
(9, 109, '2023-01-01', 4, 'Improving rapidly'),
(10, 110, '2023-01-01', 5, 'Leading innovation');

INSERT INTO department_resources (resource_id, dept_id, resource_name, quantity, last_maintained) VALUES
(1, 1, 'Server Rack', 10, '2023-01-10'),
(2, 2, 'Printer', 5, '2023-02-15'),
(3, 3, 'Accounting Software License', 20, '2023-03-20'),
(4, 4, 'Campaign Assets', 50, '2023-04-05'),
(5, 5, 'CRM Seats', 100, '2023-05-12'),
(6, 6, 'Legal Archive', 1, '2023-06-20'),
(7, 7, 'Switches', 15, '2023-07-01'),
(8, 8, 'Prototyping Kit', 3, '2023-07-15'),
(9, 9, 'Headsets', 30, '2023-08-01'),
(10, 10, 'Microscopes', 8, '2023-08-10');

INSERT INTO project_assignments (assignment_id, emp_id, project_name, hours_allocated) VALUES
(1, 101, 'Alpha', 160),
(2, 102, 'Beta', 80),
(3, 103, 'Gamma', 120),
(4, 104, 'Delta', 200),
(5, 105, 'Epsilon', 90),
(6, 106, 'Zeta', 150),
(7, 107, 'Eta', 110),
(8, 108, 'Theta', 130),
(9, 109, 'Iota', 70),
(10, 110, 'Kappa', 180);

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(30);
ALTER TABLE departments ADD COLUMN internal_contact VARCHAR(100);
ALTER TABLE employee_performance ADD COLUMN next_review_date DATE;
ALTER TABLE department_resources ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN project_deadline DATE;

UPDATE employees SET seniority_level = 'Senior' WHERE salary > 90000;
UPDATE employees SET seniority_level = 'Junior' WHERE salary <= 90000;
UPDATE departments SET internal_contact = 'Admin Team';
UPDATE employee_performance SET next_review_date = review_date + INTERVAL '1 year';
UPDATE department_resources SET vendor_name = 'Generic Vendor';
UPDATE project_assignments SET project_deadline = CURRENT_DATE + INTERVAL '6 months';

ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Active';
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE employee_performance ALTER COLUMN rating SET DEFAULT 3;
ALTER TABLE department_resources ALTER COLUMN quantity SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN hours_allocated SET DEFAULT 0;