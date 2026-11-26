DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS analyst_user;
DROP USER IF EXISTS manager_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(200),
    budget_allocated NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary_grade INT,
    status_code VARCHAR(10)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    deadline_date DATE,
    priority_level INT,
    manager_id INT REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role_description TEXT,
    hours_allocated INT
);

CREATE TABLE employee_performance (
    perf_id SERIAL PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    review_date DATE,
    rating INT,
    manager_comments TEXT
);

CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    resource_name VARCHAR(150),
    acquisition_cost NUMERIC(12, 2)
);

CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN region_id INT;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN audit_trail_id INT;
ALTER TABLE departments ADD COLUMN primary_contact VARCHAR(100);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN state_province VARCHAR(100);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);

ALTER TABLE projects ADD COLUMN project_budget NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN project_category VARCHAR(50);
ALTER TABLE projects ADD COLUMN status_update TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INT;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(150);

ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN equipment_issued BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INT;

ALTER TABLE employee_performance ADD COLUMN key_achievement TEXT;
ALTER TABLE employee_performance ADD COLUMN skill_gaps TEXT;
ALTER TABLE employee_performance ADD COLUMN training_needs TEXT;
ALTER TABLE employee_performance ADD COLUMN promotion_eligibility BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN tenure_points INT;

ALTER TABLE department_resources ADD COLUMN maintenance_date DATE;
ALTER TABLE department_resources ADD COLUMN depreciation_rate FLOAT;
ALTER TABLE department_resources ADD COLUMN supplier_contact VARCHAR(100);
ALTER TABLE department_resources ADD COLUMN physical_location VARCHAR(200);
ALTER TABLE department_resources ADD COLUMN inventory_id VARCHAR(50);

INSERT INTO departments (dept_name, office_location, budget_allocated) VALUES ('Engineering', 'Floor 1', 500000.00);
INSERT INTO departments (dept_name, office_location, budget_allocated) VALUES ('Human Resources', 'Floor 2', 200000.00);
INSERT INTO departments (dept_name, office_location, budget_allocated) VALUES ('Finance', 'Floor 3', 350000.00);
INSERT INTO departments (dept_name, office_location, budget_allocated) VALUES ('Sales', 'Floor 4', 400000.00);
INSERT INTO departments (dept_name, office_location, budget_allocated) VALUES ('Marketing', 'Floor 5', 250000.00);
INSERT INTO departments (dept_name, office_location, budget_allocated) VALUES ('R&D', 'Floor 6', 800000.00);
INSERT INTO departments (dept_name, office_location, budget_allocated) VALUES ('Legal', 'Floor 7', 150000.00);
INSERT INTO departments (dept_name, office_location, budget_allocated) VALUES ('Operations', 'Floor 8', 600000.00);
INSERT INTO departments (dept_name, office_location, budget_allocated) VALUES ('Customer Support', 'Floor 9', 300000.00);
INSERT INTO departments (dept_name, office_location, budget_allocated) VALUES ('IT Services', 'Floor 10', 450000.00);
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-01');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2020-02-15');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Alice', 'Johnson', 'alice.j@corp.com', '2021-03-10');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Bob', 'Brown', 'bob.b@corp.com', '2021-06-22');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Charlie', 'Davis', 'charlie.d@corp.com', '2022-01-05');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Diana', 'Evans', 'diana.e@corp.com', '2022-09-12');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Edward', 'Frank', 'edward.f@corp.com', '2023-02-14');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Fiona', 'Green', 'fiona.g@corp.com', '2023-05-30');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('George', 'Harris', 'george.h@corp.com', '2023-11-01');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Hannah', 'Ives', 'hannah.i@corp.com', '2024-01-15');