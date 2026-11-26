DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS reporting_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20)
);
CREATE TABLE employee_performance (
    perf_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE NOT NULL,
    rating INTEGER,
    comments TEXT,
    reviewer_name VARCHAR(100),
    fiscal_year INTEGER
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    role VARCHAR(50),
    allocation_percentage INTEGER
);
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO dev_user;
GRANT SELECT, INSERT, UPDATE ON employees TO dev_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO dev_user;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON employee_performance TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;
INSERT INTO departments (dept_id, dept_name, location, budget, manager_id) VALUES (1, 'Engineering', 'New York', 500000.00, 101);
INSERT INTO departments (dept_id, dept_name, location, budget, manager_id) VALUES (2, 'Marketing', 'San Francisco', 250000.00, 102);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, status) VALUES (101, 'John', 'Doe', 'jdoe@example.com', 95000, 1, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, status) VALUES (102, 'Jane', 'Smith', 'jsmith@example.com', 88000, 2, 'Active');
INSERT INTO employee_performance (perf_id, emp_id, review_date, rating, comments, reviewer_name, fiscal_year) VALUES (1, 101, '2023-01-15', 5, 'Excellent performance.', 'Alice', 2023);
INSERT INTO employee_performance (perf_id, emp_id, review_date, rating, comments, reviewer_name, fiscal_year) VALUES (2, 102, '2023-02-20', 4, 'Good work.', 'Bob', 2023);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, role, allocation_percentage) VALUES (1, 101, 'Cloud Migration', '2023-03-01', '2023-12-31', 'Lead', 100);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, role, allocation_percentage) VALUES (2, 102, 'Brand Refresh', '2023-04-01', '2023-09-30', 'Support', 50);
INSERT INTO departments (dept_id, dept_name, location, budget, manager_id) VALUES (3, 'Human Resources', 'Chicago', 150000.00, 103);
INSERT INTO departments (dept_id, dept_name, location, budget, manager_id) VALUES (4, 'Sales', 'Austin', 300000.00, 104);
INSERT INTO departments (dept_id, dept_name, location, budget, manager_id) VALUES (5, 'Operations', 'Seattle', 400000.00, 105);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, status) VALUES (103, 'Robert', 'Brown', 'rbrown@example.com', 75000, 3, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, status) VALUES (104, 'Emily', 'Davis', 'edavis@example.com', 82000, 4, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, status) VALUES (105, 'Michael', 'Wilson', 'mwilson@example.com', 92000, 5, 'Active');
INSERT INTO employee_performance (perf_id, emp_id, review_date, rating, comments, reviewer_name, fiscal_year) VALUES (3, 103, '2023-05-10', 3, 'Satisfactory.', 'Alice', 2023);
INSERT INTO employee_performance (perf_id, emp_id, review_date, rating, comments, reviewer_name, fiscal_year) VALUES (4, 104, '2023-06-15', 5, 'Exceeded expectations.', 'Bob', 2023);
INSERT INTO employee_performance (perf_id, emp_id, review_date, rating, comments, reviewer_name, fiscal_year) VALUES (5, 105, '2023-07-20', 4, 'Steady progress.', 'Charlie', 2023);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, role, allocation_percentage) VALUES (3, 103, 'Policy Review', '2023-08-01', '2023-11-30', 'Coordinator', 25);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, role, allocation_percentage) VALUES (4, 104, 'New Market Expansion', '2023-09-01', '2024-03-31', 'Analyst', 75);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, role, allocation_percentage) VALUES (5, 105, 'Supply Chain Audit', '2023-10-01', '2024-02-29', 'Manager', 100);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, status) VALUES (106, 'Sarah', 'Miller', 'smiller@example.com', 68000, 1, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, status) VALUES (107, 'David', 'Anderson', 'danderson@example.com', 71000, 2, 'Active');
INSERT INTO employee_performance (perf_id, emp_id, review_date, rating, comments, reviewer_name, fiscal_year) VALUES (6, 106, '2023-08-10', 4, 'Very consistent.', 'Alice', 2023);
INSERT INTO employee_performance (perf_id, emp_id, review_date, rating, comments, reviewer_name, fiscal_year) VALUES (7, 107, '2023-09-15', 3, 'Improving.', 'Bob', 2023);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, role, allocation_percentage) VALUES (6, 106, 'Security Update', '2023-11-01', '2024-01-31', 'Developer', 80);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, role, allocation_percentage) VALUES (7, 107, 'Ad Campaign', '2023-12-01', '2024-04-30', 'Designer', 60);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, status) VALUES (108, 'Chris', 'Taylor', 'ctaylor@example.com', 85000, 5, 'Active');
INSERT INTO employee_performance (perf_id, emp_id, review_date, rating, comments, reviewer_name, fiscal_year) VALUES (8, 108, '2023-10-05', 5, 'Outstanding.', 'Charlie', 2023);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, role, allocation_percentage) VALUES (8, 108, 'Warehouse Automation', '2024-01-15', '2024-08-30', 'Lead', 100);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, status) VALUES (109, 'Laura', 'Thomas', 'lthomas@example.com', 62000, 3, 'Active');
INSERT INTO employee_performance (perf_id, emp_id, review_date, rating, comments, reviewer_name, fiscal_year) VALUES (9, 109, '2023-11-12', 4, 'Reliable.', 'Alice', 2023);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, role, allocation_percentage) VALUES (9, 109, 'Employee Survey', '2024-02-01', '2024-05-31', 'Assistant', 40);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, status) VALUES (110, 'Brian', 'White', 'bwhite@example.com', 98000, 4, 'Active');
INSERT INTO employee_performance (perf_id, emp_id, review_date, rating, comments, reviewer_name, fiscal_year) VALUES (10, 110, '2023-12-05', 5, 'Top performer.', 'Bob', 2023);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, role, allocation_percentage) VALUES (10, 110, 'Client Acquisition', '2024-03-01', '2024-12-31', 'Director', 100)