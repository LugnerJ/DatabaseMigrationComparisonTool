DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employee_metadata;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP USER IF EXISTS manager_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    head_of_dept VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(255)
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(60) DEFAULT 'Active',
    designation VARCHAR(200),
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);
CREATE TABLE employee_metadata (
    meta_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    preferences VARCHAR(200),
    system_flags BIT(8),
    internal_note VARCHAR(500)
);
CREATE TABLE employee_performance (
    review_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    rating INTEGER DEFAULT 3,
    comments VARCHAR(1000),
    reviewer_name VARCHAR(300)
);
CREATE TABLE project_assignments (
    project_id INTEGER,
    emp_id INTEGER REFERENCES employees(emp_id),
    start_date DATE,
    end_date DATE,
    role_in_project VARCHAR(200),
    status VARCHAR(50) DEFAULT 'Not Started',
    priority_level INTEGER DEFAULT 3,
    notes TEXT,
    tags TEXT,
    PRIMARY KEY (project_id, emp_id)
);
CREATE ROLE analyst_role;
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON employees TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO analyst_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT USAGE ON SCHEMA public TO analyst_role;
GRANT analyst_role TO manager_user;
INSERT INTO departments (dept_id, dept_name, dept_code, head_of_dept, budget, office_location) VALUES (1, 'Engineering', 'ENG', 'Alice', 500000.00, 'New York');
INSERT INTO departments (dept_id, dept_name, dept_code, head_of_dept, budget, office_location) VALUES (2, 'Sales', 'SAL', 'Bob', 250000.00, 'London');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, status, designation, manager_id) VALUES (101, 'John', 'Doe', 'john@example.com', '2020-01-01', 80000, 1, 'Active', 'Senior Dev', NULL);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, status, designation, manager_id) VALUES (102, 'Jane', 'Smith', 'jane@example.com', '2021-05-15', 75000, 1, 'Active', 'Junior Dev', 101);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, status, designation, manager_id) VALUES (103, 'Mike', 'Brown', 'mike@example.com', '2019-11-20', 60000, 2, 'Active', 'Sales Rep', NULL);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, status, designation, manager_id) VALUES (104, 'Alex', 'Johnson', 'alex@example.com', '2023-08-01', 95000, 1, 'Active', 'Manager', NULL);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, status, designation, manager_id) VALUES (105, 'Sam', 'Wilson', 'sam@example.com', '2023-09-01', 55000, 2, 'Active', 'Assistant', 103);
INSERT INTO employee_performance (emp_id, review_date, rating, comments, reviewer_name) VALUES (101, '2023-01-10', 5, 'Excellent performance', 'Manager A');
INSERT INTO employee_performance (emp_id, review_date, rating, comments, reviewer_name) VALUES (102, '2023-01-10', 4, 'Good work', 'Manager A');
INSERT INTO employee_performance (emp_id, review_date, rating, comments, reviewer_name) VALUES (103, '2023-02-15', 3, 'Average performance', 'Manager B');
INSERT INTO employee_performance (emp_id, review_date, rating, comments, reviewer_name) VALUES (104, '2024-01-05', 5, 'Superb growth', 'CEO');
INSERT INTO employee_performance (emp_id, review_date, rating, comments, reviewer_name) VALUES (105, '2024-01-05', 4, 'Very helpful', 'Manager B');
INSERT INTO project_assignments (project_id, emp_id, start_date, end_date, role_in_project, status, priority_level) VALUES (5001, 101, '2023-01-01', '2023-12-31', 'Lead', 'In Progress', 1);
INSERT INTO project_assignments (project_id, emp_id, start_date, end_date, role_in_project, status, priority_level) VALUES (5001, 102, '2023-01-01', '2023-12-31', 'Contributor', 'In Progress', 1);
INSERT INTO project_assignments (project_id, emp_id, start_date, end_date, role_in_project, status, priority_level) VALUES (5002, 103, '2023-03-01', '2023-06-01', 'Support', 'Completed', 2);
UPDATE employees SET salary = salary * 1.05 WHERE status = 'Active';
UPDATE departments SET budget = budget * 1.10 WHERE dept_name = 'Engineering';
UPDATE project_assignments SET status = 'Completed' WHERE end_date < CURRENT_DATE;
UPDATE employees SET designation = 'Senior ' || designation WHERE salary > 90000;
UPDATE project_assignments SET notes = 'Pending review' WHERE status = 'In Progress';
UPDATE project_assignments SET notes = 'Archived' WHERE status = 'Completed';
UPDATE project_assignments SET tags = 'Critical' WHERE priority_level = 1;
UPDATE project_assignments SET tags = 'Normal' WHERE priority_level = 2;
UPDATE project_assignments SET tags = 'Low' WHERE priority_level = 3;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN manager_id DROP NOT NULL;
ALTER TABLE departments ALTER COLUMN is_active DROP DEFAULT;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE employee_metadata ALTER COLUMN login_count DROP DEFAULT;
ALTER TABLE employee_metadata ALTER COLUMN login_count SET DEFAULT 0;
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Active';
ALTER TABLE employee_performance ALTER COLUMN rating SET DEFAULT 3;