DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_salaries;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    performance_rating INTEGER
);
CREATE TABLE employee_salaries (
    salary_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    base_salary NUMERIC(15, 2),
    bonus NUMERIC(15, 2),
    effective_date DATE,
    adjustment_reason VARCHAR(500)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    role_description TEXT,
    allocated_hours INTEGER
);
CREATE ROLE analyst_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT analyst_role TO analyst_user;
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON employee_salaries TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;
INSERT INTO departments (dept_id, dept_name, dept_location, budget) VALUES (1, 'Engineering', 'Building A', 5000000.00);
INSERT INTO departments (dept_id, dept_name, dept_location, budget) VALUES (2, 'Marketing', 'Building B', 2000000.00);
INSERT INTO departments (dept_id, dept_name, dept_location, budget) VALUES (3, 'Human Resources', 'Building C', 1000000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, performance_rating) VALUES (101, 1, 'Alice', 'Smith', 'alice.smith@company.com', '2020-01-15', 5);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, performance_rating) VALUES (102, 1, 'Bob', 'Jones', 'bob.jones@company.com', '2021-03-22', 4);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, performance_rating) VALUES (103, 2, 'Charlie', 'Brown', 'charlie.brown@company.com', '2019-11-05', 3);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, performance_rating) VALUES (104, 3, 'Diana', 'Prince', 'diana.prince@company.com', '2022-07-19', 5);
INSERT INTO employee_salaries (emp_id, base_salary, bonus, effective_date, adjustment_reason) VALUES (101, 120000.00, 10000.00, '2023-01-01', 'Annual Review');
INSERT INTO employee_salaries (emp_id, base_salary, bonus, effective_date, adjustment_reason) VALUES (102, 110000.00, 5000.00, '2023-01-01', 'Annual Review');
INSERT INTO employee_salaries (emp_id, base_salary, bonus, effective_date, adjustment_reason) VALUES (103, 90000.00, 2000.00, '2023-01-01', 'Annual Review');
INSERT INTO employee_salaries (emp_id, base_salary, bonus, effective_date, adjustment_reason) VALUES (104, 95000.00, 3000.00, '2023-01-01', 'Annual Review');
INSERT INTO project_assignments (emp_id, project_name, start_date, role_description, allocated_hours) VALUES (101, 'Cloud Migration', '2023-02-01', 'Lead Architect', 40);
INSERT INTO project_assignments (emp_id, project_name, start_date, role_description, allocated_hours) VALUES (102, 'Cloud Migration', '2023-02-01', 'Backend Developer', 40);
INSERT INTO project_assignments (emp_id, project_name, start_date, role_description, allocated_hours) VALUES (103, 'Brand Refresh', '2023-03-01', 'Designer', 20);
INSERT INTO project_assignments (emp_id, project_name, start_date, role_description, allocated_hours) VALUES (104, 'Payroll Update', '2023-04-01', 'Project Manager', 15);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN priority_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(50);
UPDATE employees SET middle_name = 'J.' WHERE emp_id = 101;
UPDATE employees SET office_phone = '555-0101' WHERE emp_id = 101;
UPDATE employees SET emergency_contact_name = 'Jane Smith' WHERE emp_id = 101;
UPDATE employees SET emergency_contact_phone = '555-9999' WHERE emp_id = 101;
UPDATE employees SET middle_name = 'K.' WHERE emp_id = 102;
UPDATE employees SET office_phone = '555-0102' WHERE emp_id = 102;
UPDATE employees SET emergency_contact_name = 'John Jones' WHERE emp_id = 102;
UPDATE employees SET emergency_contact_phone = '555-8888' WHERE emp_id = 102;
UPDATE employees SET middle_name = 'L.' WHERE emp_id = 103;
UPDATE employees SET office_phone = '555-0103' WHERE emp_id = 103;
UPDATE employees SET emergency_contact_name = 'Susan Brown' WHERE emp_id = 103;
UPDATE employees SET emergency_contact_phone = '555-7777' WHERE emp_id = 103;
UPDATE employees SET middle_name = 'M.' WHERE emp_id = 104;
UPDATE employees SET office_phone = '555-0104' WHERE emp_id = 104;
UPDATE employees SET emergency_contact_name = 'Steve Prince' WHERE emp_id = 104;
UPDATE employees SET emergency_contact_phone = '555-6666' WHERE emp_id = 104;
UPDATE departments SET contact_email = 'eng.dept@company.com', region = 'North' WHERE dept_id = 1;
UPDATE departments SET contact_email = 'mkt.dept@company.com', region = 'South' WHERE dept_id = 2;
UPDATE departments SET contact_email = 'hr.dept@company.com', region = 'North' WHERE dept_id = 3;
UPDATE project_assignments SET priority_level = 'High', status = 'In Progress' WHERE assignment_id = 1;
UPDATE project_assignments SET priority_level = 'Medium', status = 'In Progress' WHERE assignment_id = 2;
UPDATE project_assignments SET priority_level = 'High', status = 'Planned' WHERE assignment_id = 3;
UPDATE project_assignments SET priority_level = 'Low', status = 'Completed' WHERE assignment_id = 4;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE employee_salaries ALTER COLUMN base_salary SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN start_date SET NOT NULL;
ALTER TABLE employees ALTER COLUMN hire_date SET NOT NULL;
ALTER TABLE departments ALTER COLUMN budget SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN allocated_hours SET NOT NULL;
ALTER TABLE employee_salaries ALTER COLUMN effective_date SET NOT NULL;
ALTER TABLE departments RENAME COLUMN dept_location TO building_code;
ALTER TABLE employees RENAME COLUMN performance_rating TO review_score;
ALTER TABLE project_assignments RENAME COLUMN role_description TO task_description;
ALTER TABLE departments ALTER COLUMN building_code TYPE VARCHAR(50);
ALTER TABLE employees ALTER COLUMN office_phone TYPE VARCHAR(25);
ALTER TABLE employees ALTER COLUMN emergency_contact_phone TYPE VARCHAR(25);
ALTER TABLE departments ALTER COLUMN contact_email TYPE VARCHAR(300);
ALTER TABLE project_assignments ALTER COLUMN project_name TYPE VARCHAR(300);
ALTER TABLE project_assignments ALTER COLUMN status TYPE VARCHAR(100);
ALTER TABLE project_assignments ALTER COLUMN priority_level TYPE VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(15);
ALTER TABLE employees ADD COLUMN home_address VARCHAR(500);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
UPDATE employees SET social_security_number = '000-00-0001', home_address = '123 Maple St', date_of_birth = '1990-05-20', nationality = 'USA' WHERE emp_id = 101;
UPDATE employees SET social_security_number = '000-00-0002', home_address = '456 Oak Ave', date_of_birth = '1992-08-15', nationality = 'Canada' WHERE emp_id = 102;
UPDATE employees SET social_security_number = '000-00-0003', home_address = '789 Pine Rd', date_of_birth = '1988-12-01', nationality = 'UK' WHERE emp_id = 103;
UPDATE employees SET social_security_number = '000-00-0004', home_address = '321 Elm Ln', date_of_birth = '1995-02-28', nationality = 'France' WHERE emp_id = 104;