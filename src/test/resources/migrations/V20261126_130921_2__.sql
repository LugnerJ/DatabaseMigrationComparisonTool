DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance_logs;
DROP TABLE IF EXISTS salary_records;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS auditor_user;

CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    office_name VARCHAR(100) NOT NULL,
    floor_number INTEGER NOT NULL,
    capacity INTEGER NOT NULL,
    building_code VARCHAR(20) NOT NULL
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget_allocation DECIMAL(15, 2) NOT NULL,
    manager_id INTEGER,
    headquarters_location_id INTEGER REFERENCES office_locations(location_id)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    date_of_birth DATE NOT NULL,
    joining_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE salary_records (
    record_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    base_salary DECIMAL(15, 2) NOT NULL,
    bonus_amount DECIMAL(15, 2) DEFAULT 0.00,
    effective_date DATE NOT NULL,
    tax_withheld DECIMAL(15, 2) DEFAULT 0.00
);

CREATE TABLE employee_performance_logs (
    log_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE NOT NULL,
    score INTEGER NOT NULL,
    comments TEXT,
    reviewer_name VARCHAR(100)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    allocation_percentage INTEGER NOT NULL
);

CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON salary_records TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO hr_manager;
GRANT SELECT ON employees TO auditor_user;
GRANT SELECT ON salary_records TO auditor_user;
GRANT SELECT ON employee_performance_logs TO auditor_user;
GRANT SELECT ON departments TO auditor_user;

INSERT INTO office_locations (office_name, floor_number, capacity, building_code) VALUES ('Headquarters North', 1, 50, 'HQ-N');
INSERT INTO office_locations (office_name, floor_number, capacity, building_code) VALUES ('Innovation Lab', 2, 20, 'IL-01');
INSERT INTO departments (dept_name, budget_allocation, headquarters_location_id) VALUES ('Engineering', 500000.00, 1);
INSERT INTO departments (dept_name, budget_allocation, headquarters_location_id) VALUES ('Human Resources', 150000.00, 2);
INSERT INTO employees (first_name, last_name, email, date_of_birth, joining_date, dept_id, job_title) VALUES ('Alice', 'Smith', 'alice.smith@corp.com', '1990-05-15', '2020-01-10', 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, date_of_birth, joining_date, dept_id, job_title) VALUES ('Bob', 'Johnson', 'bob.johnson@corp.com', '1985-08-22', '2019-03-15', 2, 'HR Lead');
INSERT INTO salary_records (emp_id, base_salary, bonus_amount, effective_date, tax_withheld) VALUES (1, 95000.00, 5000.00, '2023-01-01', 25000.00);
INSERT INTO salary_records (emp_id, base_salary, bonus_amount, effective_date, tax_withheld) VALUES (2, 80000.00, 2000.00, '2023-01-01', 20000.00);
INSERT INTO employee_performance_logs (emp_id, review_date, score, comments, reviewer_name) VALUES (1, '2023-12-01', 9, 'Excellent contribution to core infrastructure.', 'Manager A');
INSERT INTO employee_performance_logs (emp_id, review_date, score, comments, reviewer_name) VALUES (2, '2023-12-05', 8, 'Strong organizational skills.', 'Manager B');
INSERT INTO project_assignments (emp_id, project_name, start_date, allocation_percentage) VALUES (1, 'Cloud Migration', '2023-02-01', 100);
INSERT INTO project_assignments (emp_id, project_name, start_date, allocation_percentage) VALUES (2, 'Recruitment Drive 2024', '2023-11-01', 50);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE office_locations ADD COLUMN street_address VARCHAR(200);
ALTER TABLE salary_records ADD COLUMN pay_frequency VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN phase VARCHAR(50);
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT FALSE;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE salary_records ALTER COLUMN bonus_amount SET DEFAULT 0.00;
ALTER TABLE employee_performance_logs ALTER COLUMN reviewer_name SET NOT NULL;
ALTER TABLE office_locations ALTER COLUMN office_name SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN allocation_percentage SET DEFAULT 0;