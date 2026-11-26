DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app_user;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(10)
);
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE employee_details (
    emp_id INT PRIMARY KEY,
    birth_date DATE,
    ssn_hash VARCHAR(64),
    emergency_contact_phone VARCHAR(20),
    CONSTRAINT fk_employee FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    emp_id INT,
    project_code VARCHAR(50),
    start_date DATE,
    end_date DATE,
    allocation_percentage NUMERIC(5, 2),
    is_active BOOLEAN DEFAULT TRUE,
    CONSTRAINT fk_emp_assignment FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (1, 'Engineering', 'US-NY-01');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (2, 'Marketing', 'US-CA-02');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (3, 'Human Resources', 'US-TX-03');
INSERT INTO employees (emp_id, first_name, last_name, email) VALUES (101, 'Alice', 'Smith', 'alice.smith@example.com');
INSERT INTO employees (emp_id, first_name, last_name, email) VALUES (102, 'Bob', 'Jones', 'bob.jones@example.com');
INSERT INTO employees (emp_id, first_name, last_name, email) VALUES (103, 'Charlie', 'Brown', 'charlie.brown@example.com');
INSERT INTO employee_details (emp_id, birth_date, ssn_hash, emergency_contact_phone) VALUES (101, '1990-01-01', 'a1b2c3d4e5f6', '555-0101');
INSERT INTO employee_details (emp_id, birth_date, ssn_hash, emergency_contact_phone) VALUES (102, '1985-05-15', 'f6e5d4c3b2a1', '555-0102');
INSERT INTO project_assignments (assignment_id, emp_id, project_code, start_date, allocation_percentage) VALUES (1, 101, 'PRJ-ALPHA', '2023-01-01', 100.00);
INSERT INTO project_assignments (assignment_id, emp_id, project_code, start_date, allocation_percentage) VALUES (2, 102, 'PRJ-BETA', '2023-02-01', 50.50);
GRANT SELECT ON departments TO service_app_user;
GRANT SELECT ON employees TO service_app_user;
GRANT SELECT ON employee_details TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_app_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN salary_band INT;
ALTER TABLE employees ADD COLUMN citizenship_country VARCHAR(50);
ALTER TABLE employees ADD COLUMN primary_language VARCHAR(30);
ALTER TABLE employees ADD COLUMN office_building_id INT;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN years_of_experience INT;
ALTER TABLE employees ADD COLUMN current_manager_id INT;
ALTER TABLE employees ADD COLUMN employee_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN budget_annual NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN head_of_dept_id INT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN region_id INT;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN security_level INT;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN priority_level INT;
ALTER TABLE project_assignments ADD COLUMN project_manager_id INT;
ALTER TABLE project_assignments ADD COLUMN estimated_hours INT;
ALTER TABLE project_assignments ADD COLUMN actual_hours INT;
ALTER TABLE project_assignments ADD COLUMN dependency_project_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE project_assignments ADD COLUMN vendor_id INT;
ALTER TABLE project_assignments ADD COLUMN internal_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN quality_score INT;
ALTER TABLE employee_details ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employee_details ADD COLUMN medical_condition_notes TEXT;
ALTER TABLE employee_details ADD COLUMN next_of_kin_name VARCHAR(200);
ALTER TABLE employee_details ADD COLUMN next_of_kin_relation VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN home_address_line1 VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN home_address_line2 VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN home_city VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN home_postal_code VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN home_country VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN marital_status VARCHAR(20);
UPDATE employees SET salary_band = 1 WHERE emp_id = 101;
UPDATE employees SET salary_band = 2 WHERE emp_id = 102;
UPDATE employees SET salary_band = 3 WHERE emp_id = 103;
UPDATE departments SET budget_annual = 500000.00 WHERE dept_id = 1;
UPDATE departments SET budget_annual = 250000.00 WHERE dept_id = 2;
UPDATE departments SET budget_annual = 150000.00 WHERE dept_id = 3;
UPDATE project_assignments SET priority_level = 1 WHERE assignment_id = 1;
UPDATE project_assignments SET priority_level = 2 WHERE assignment_id = 2;
UPDATE employee_details SET home_city = 'New York' WHERE emp_id = 101;
UPDATE employee_details SET home_city = 'San Francisco' WHERE emp_id = 102;
INSERT INTO employees (emp_id, first_name, last_name, email, salary_band) VALUES (104, 'David', 'Miller', 'david.miller@example.com', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, salary_band) VALUES (105, 'Eve', 'Davis', 'eve.davis@example.com', 2);
INSERT INTO employees (emp_id, first_name, last_name, email, salary_band) VALUES (106, 'Frank', 'Wilson', 'frank.wilson@example.com', 3);
INSERT INTO employees (emp_id, first_name, last_name, email, salary_band) VALUES (107, 'Grace', 'Moore', 'grace.moore@example.com', 4);
INSERT INTO employees (emp_id, first_name, last_name, email, salary_band) VALUES (108, 'Hank', 'Taylor', 'hank.taylor@example.com', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, salary_band) VALUES (109, 'Ivy', 'Anderson', 'ivy.anderson@example.com', 2);
INSERT INTO employees (emp_id, first_name, last_name, email, salary_band) VALUES (110, 'Jack', 'Thomas', 'jack.thomas@example.com', 3);
INSERT INTO employees (emp_id, first_name, last_name, email, salary_band) VALUES (111, 'Kara', 'Jackson', 'kara.jackson@example.com', 4);
INSERT INTO employees (emp_id, first_name, last_name, email, salary_band) VALUES (112, 'Leo', 'White', 'leo.white@example.com', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, salary_band) VALUES (113, 'Mia', 'Harris', 'mia.harris@example.com', 2);
INSERT INTO employees (emp_id, first_name, last_name, email, salary_band) VALUES (114, 'Noah', 'Clark', 'noah.clark@example.com', 3);
INSERT INTO employees (emp_id, first_name, last_name, email, salary_band) VALUES (115, 'Olivia', 'Lewis', 'olivia.lewis@example.com', 4);
UPDATE project_assignments SET billing_rate = 150.00 WHERE assignment_id = 1;
UPDATE project_assignments SET billing_rate = 200.00 WHERE assignment_id = 2;
UPDATE departments SET internal_code = 'ENG-001' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-001' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR-001' WHERE dept_id = 3;
UPDATE employees SET employee_status = 'Active' WHERE emp_id > 100;
UPDATE departments SET is_active = TRUE WHERE dept_id > 0;
UPDATE project_assignments SET is_active = TRUE WHERE assignment_id > 0;
UPDATE employee_details SET marital_status = 'Single' WHERE emp_id > 100;
GRANT USAGE ON SCHEMA public TO service_app_user;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app_user;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN project_code SET NOT NULL;
ALTER TABLE employee_details ALTER COLUMN emp_id SET NOT NULL;
ALTER TABLE employees RENAME COLUMN email TO email_address;
ALTER TABLE project_assignments RENAME COLUMN assignment_id TO id;
ALTER TABLE employees RENAME COLUMN hire_date TO date_of_hire;
ALTER TABLE employee_details RENAME COLUMN birth_date TO date_of_birth;
ALTER TABLE departments RENAME COLUMN location_code TO location_identifier;
ALTER TABLE project_assignments RENAME COLUMN project_code TO project_id;
ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE staff_members RENAME TO employees;