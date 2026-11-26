DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employee_skills;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE NOT NULL,
    base_salary NUMERIC(12, 2),
    active_status BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);
CREATE TABLE employee_skills (
    skill_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    skill_name VARCHAR(100),
    proficiency_level INTEGER,
    last_certified DATE
);
CREATE TABLE employee_performance (
    perf_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT,
    reviewer_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    allocation_percent INTEGER
);
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON employee_skills TO analyst_user;
GRANT SELECT ON employee_performance TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_skills TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN client_billing_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN project_lead_id INTEGER;
INSERT INTO departments (dept_name, dept_code, location, budget) VALUES ('Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (dept_name, dept_code, location, budget) VALUES ('Human Resources', 'HR', 'Building B', 150000.00);
INSERT INTO departments (dept_name, dept_code, location, budget) VALUES ('Marketing', 'MKT', 'Building C', 250000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, base_salary, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000.00, 'Software Engineer');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, base_salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2, '2019-05-22', 72000.00, 'HR Manager');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, base_salary, job_title) VALUES ('Robert', 'Brown', 'robert.brown@corp.com', 3, '2021-03-10', 68000.00, 'Designer');
INSERT INTO employee_skills (emp_id, skill_name, proficiency_level) VALUES (1, 'SQL', 5);
INSERT INTO employee_skills (emp_id, skill_name, proficiency_level) VALUES (1, 'Python', 4);
INSERT INTO employee_skills (emp_id, skill_name, proficiency_level) VALUES (2, 'Conflict Resolution', 5);
INSERT INTO employee_skills (emp_id, skill_name, proficiency_level) VALUES (3, 'Adobe Suite', 5);
INSERT INTO employee_performance (emp_id, review_date, rating, comments) VALUES (1, '2023-12-01', 5, 'Exceptional code quality.');
INSERT INTO employee_performance (emp_id, review_date, rating, comments) VALUES (2, '2023-12-01', 4, 'Great leadership skills.');
INSERT INTO project_assignments (emp_id, project_name, start_date, allocation_percent) VALUES (1, 'Cloud Migration', '2024-01-01', 100);
INSERT INTO project_assignments (emp_id, project_name, start_date, allocation_percent) VALUES (2, 'Recruitment Drive', '2024-02-01', 50);
INSERT INTO project_assignments (emp_id, project_name, start_date, allocation_percent) VALUES (3, 'Brand Refresh', '2024-01-15', 100);