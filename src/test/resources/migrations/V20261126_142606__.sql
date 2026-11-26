DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS db_user_test;
CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE USER db_user_test WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2)
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);
CREATE TABLE office_locations (
    loc_id INTEGER PRIMARY KEY,
    city VARCHAR(50),
    country VARCHAR(50),
    floor_count INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE department_resources (
    resource_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    resource_name VARCHAR(100),
    acquisition_date DATE,
    depreciation_rate REAL
);
CREATE TABLE employee_performance (
    perf_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT,
    is_reviewed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);
INSERT INTO departments (dept_id, dept_name, dept_code, budget) VALUES (1, 'Engineering', 'ENG', 500000.00);
INSERT INTO departments (dept_id, dept_name, dept_code, budget) VALUES (2, 'HR', 'HR', 150000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (101, 'John', 'Doe', 'john.doe@company.com', 85000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (102, 'Jane', 'Smith', 'jane.smith@company.com', 92000, 1);
INSERT INTO office_locations (loc_id, city, country, floor_count) VALUES (1, 'New York', 'USA', 10);
INSERT INTO office_locations (loc_id, city, country, floor_count) VALUES (2, 'London', 'UK', 5);
INSERT INTO department_resources (resource_id, dept_id, resource_name, depreciation_rate) VALUES (501, 1, 'Server Cluster A', 0.15);
INSERT INTO department_resources (resource_id, dept_id, resource_name, depreciation_rate) VALUES (502, 1, 'Development Workstation', 0.20);
INSERT INTO employee_performance (perf_id, emp_id, review_date, rating, comments) VALUES (1, 101, '2023-01-15', 5, 'Excellent');
INSERT INTO employee_performance (perf_id, emp_id, review_date, rating, comments) VALUES (2, 102, '2023-01-16', 4, 'Very Good');
INSERT INTO project_assignments (assignment_id, emp_id, project_name, status) VALUES (1001, 101, 'Cloud Migration', 'Active');
INSERT INTO project_assignments (assignment_id, emp_id, project_name, status) VALUES (1002, 102, 'Legacy Refactor', 'Completed');
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT ON department_resources TO analyst_role;
GRANT SELECT ON employee_performance TO analyst_role;
GRANT manager_role TO db_user_test;
GRANT analyst_role TO db_user_test;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN office_id INTEGER;
ALTER TABLE departments ADD COLUMN primary_language VARCHAR(20) DEFAULT 'English';
ALTER TABLE departments ADD COLUMN is_international BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER DEFAULT 1;
ALTER TABLE office_locations ADD COLUMN square_footage INTEGER;
ALTER TABLE office_locations ADD COLUMN has_parking BOOLEAN DEFAULT FALSE;
ALTER TABLE office_locations ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE office_locations ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE department_resources ADD COLUMN supplier_name VARCHAR(100);
ALTER TABLE department_resources ADD COLUMN warranty_expiry DATE;
ALTER TABLE department_resources ADD COLUMN current_value NUMERIC(12, 2);
ALTER TABLE department_resources ADD COLUMN is_shared BOOLEAN DEFAULT TRUE;
ALTER TABLE department_resources ADD COLUMN asset_tag VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN self_assessment_text TEXT;
ALTER TABLE employee_performance ADD COLUMN growth_plan_link VARCHAR(255);
ALTER TABLE employee_performance ADD COLUMN peer_feedback_count INTEGER DEFAULT 0;
ALTER TABLE employee_performance ADD COLUMN bonus_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE project_assignments ADD COLUMN budget_allocation NUMERIC(12, 2);
ALTER TABLE project_assignments ADD COLUMN milestone_date DATE;
ALTER TABLE project_assignments ADD COLUMN project_lead_emp_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN documentation_url VARCHAR(255);