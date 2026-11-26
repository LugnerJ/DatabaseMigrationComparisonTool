DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS db_user_01;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    resource_name VARCHAR(255),
    quantity INTEGER,
    location_code VARCHAR(50)
);
CREATE TABLE employee_performance (
    review_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT,
    reviewer_name VARCHAR(255)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE ROLE analyst_role;
CREATE ROLE manager_role;
CREATE USER db_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT manager_role TO db_user_01;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN street_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN state VARCHAR(100);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN building_number INTEGER;
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE departments ADD COLUMN office_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN budget_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(255);
ALTER TABLE employee_performance ADD COLUMN self_assessment_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN peer_feedback_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN training_recommendation TEXT;
ALTER TABLE employee_performance ADD COLUMN promotion_eligibility BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN salary_adjustment_percentage NUMERIC(5, 2);
ALTER TABLE departments RENAME COLUMN name TO department_name;
ALTER TABLE employees RENAME COLUMN email TO contact_email;
ALTER TABLE employees RENAME COLUMN salary TO base_annual_salary;
ALTER TABLE department_resources RENAME COLUMN quantity TO stock_count;
ALTER TABLE project_assignments RENAME COLUMN project_name TO task_description;
INSERT INTO departments (department_name, budget, internal_code) VALUES ('Engineering', 500000.00, 'ENG-01');
INSERT INTO departments (department_name, budget, internal_code) VALUES ('Human Resources', 250000.00, 'HR-01');
INSERT INTO departments (department_name, budget, internal_code) VALUES ('Marketing', 300000.00, 'MKT-01');
INSERT INTO employees (first_name, last_name, contact_email, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 1);
INSERT INTO employees (first_name, last_name, contact_email, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2);
INSERT INTO employees (first_name, last_name, contact_email, department_id) VALUES ('Bob', 'Brown', 'bob.brown@corp.com', 3);
INSERT INTO project_assignments (employee_id, task_description, status) VALUES (1, 'Develop Microservice', 'In Progress');
INSERT INTO project_assignments (employee_id, task_description, status) VALUES (2, 'Draft Newsletter', 'Completed');
INSERT INTO project_assignments (employee_id, task_description, status) VALUES (3, 'Conduct Market Research', 'Pending');
INSERT INTO employee_performance (employee_id, rating, comments) VALUES (1, 5, 'Excellent');
INSERT INTO employee_performance (employee_id, rating, comments) VALUES (2, 4, 'Very Good');
INSERT INTO employee_performance (employee_id, rating, comments) VALUES (3, 3, 'Average');
INSERT INTO department_resources (department_id, resource_name, stock_count) VALUES (1, 'Server Rack', 10);
INSERT INTO department_resources (department_id, resource_name, stock_count) VALUES (2, 'Office Chairs', 50);
INSERT INTO department_resources (department_id, resource_name, stock_count) VALUES (3, 'Display Monitors', 20);