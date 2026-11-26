DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE office_locations (
    location_id INTEGER PRIMARY KEY,
    city VARCHAR(100),
    country VARCHAR(100),
    zip_code VARCHAR(20),
    floor_count INTEGER,
    has_cafeteria BOOLEAN
);
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100),
    head_of_dept VARCHAR(100),
    budget NUMERIC(15, 2),
    location_id INTEGER,
    created_at TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    dept_id INTEGER,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN
);
CREATE TABLE employee_performance (
    review_id INTEGER PRIMARY KEY,
    emp_id INTEGER,
    review_date DATE,
    rating INTEGER,
    comments TEXT,
    reviewed_by VARCHAR(50)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    operation VARCHAR(10),
    performed_by VARCHAR(50),
    change_time TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    hours_allocated INTEGER
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON office_locations TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT, INSERT ON audit_logs TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT manager_role TO analyst_user;
INSERT INTO office_locations (location_id, city, country, zip_code, floor_count, has_cafeteria) VALUES (1, 'New York', 'USA', '10001', 50, true);
INSERT INTO office_locations (location_id, city, country, zip_code, floor_count, has_cafeteria) VALUES (2, 'Berlin', 'Germany', '10115', 10, true);
INSERT INTO office_locations (location_id, city, country, zip_code, floor_count, has_cafeteria) VALUES (3, 'Tokyo', 'Japan', '100-0001', 30, false);
INSERT INTO departments (dept_id, dept_name, head_of_dept, budget, location_id, created_at) VALUES (10, 'Engineering', 'Alice Smith', 5000000.00, 1, '2020-01-01 09:00:00');
INSERT INTO departments (dept_id, dept_name, head_of_dept, budget, location_id, created_at) VALUES (20, 'Sales', 'Bob Jones', 2000000.00, 2, '2020-02-01 10:00:00');
INSERT INTO departments (dept_id, dept_name, head_of_dept, budget, location_id, created_at) VALUES (30, 'HR', 'Charlie Brown', 1000000.00, 3, '2020-03-01 11:00:00');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, is_active) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 10, '2021-01-15', 85000.00, true);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, is_active) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 10, '2021-02-20', 92000.00, true);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, is_active) VALUES (103, 'Mike', 'Wilson', 'mike.wilson@corp.com', 20, '2021-03-10', 75000.00, true);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, is_active) VALUES (104, 'Emily', 'Davis', 'emily.davis@corp.com', 30, '2021-04-05', 68000.00, true);
INSERT INTO employee_performance (review_id, emp_id, review_date, rating, comments, reviewed_by) VALUES (1, 101, '2022-01-10', 5, 'Excellent performance', 'Admin');
INSERT INTO employee_performance (review_id, emp_id, review_date, rating, comments, reviewed_by) VALUES (2, 102, '2022-01-10', 4, 'Very good work', 'Admin');
INSERT INTO employee_performance (review_id, emp_id, review_date, rating, comments, reviewed_by) VALUES (3, 103, '2022-01-10', 3, 'Steady progress', 'Admin');
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, hours_allocated) VALUES (1, 101, 'Apollo', '2023-01-01', '2023-12-31', 1600);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, hours_allocated) VALUES (2, 102, 'Zeus', '2023-02-01', '2023-11-30', 1200);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, hours_allocated) VALUES (3, 103, 'Hermes', '2023-03-01', '2023-09-30', 800);
INSERT INTO audit_logs (table_name, operation, performed_by, change_time) VALUES ('employees', 'INSERT', 'System', CURRENT_TIMESTAMP);
INSERT INTO audit_logs (table_name, operation, performed_by, change_time) VALUES ('employees', 'INSERT', 'System', CURRENT_TIMESTAMP);
INSERT INTO audit_logs (table_name, operation, performed_by, change_time) VALUES ('employees', 'INSERT', 'System', CURRENT_TIMESTAMP);
INSERT INTO audit_logs (table_name, operation, performed_by, change_time) VALUES ('employees', 'INSERT', 'System', CURRENT_TIMESTAMP);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN cost_center INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT true;
ALTER TABLE office_locations ADD COLUMN building_name VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN security_level INTEGER;
ALTER TABLE office_locations ADD COLUMN parking_spaces INTEGER;
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20);