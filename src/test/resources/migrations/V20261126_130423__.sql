DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS company_employees;
DROP TABLE IF EXISTS company_projects;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS reporting_user;
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    head_count INTEGER DEFAULT 0,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE company_employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES company_departments(department_id),
    job_title VARCHAR(50),
    is_manager BOOLEAN DEFAULT FALSE
);
CREATE TABLE company_projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    assigned_dept_id INTEGER REFERENCES company_departments(department_id)
);
CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES company_employees(employee_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT,
    reviewer_id INTEGER REFERENCES company_employees(employee_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES company_projects(project_id),
    employee_id INTEGER REFERENCES company_employees(employee_id),
    role_description VARCHAR(200),
    hours_allocated INTEGER
);
CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES company_departments(department_id),
    resource_name VARCHAR(100),
    quantity INTEGER,
    status VARCHAR(50)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
INSERT INTO company_departments (dept_name, dept_code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO company_departments (dept_name, dept_code, budget) VALUES ('Human Resources', 'HR', 150000.00);
INSERT INTO company_departments (dept_name, dept_code, budget) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO company_employees (first_name, last_name, email, hire_date, department_id, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1, 'Software Engineer');
INSERT INTO company_employees (first_name, last_name, email, hire_date, department_id, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2019-03-22', 1, 'Senior Engineer');
INSERT INTO company_employees (first_name, last_name, email, hire_date, department_id, job_title) VALUES ('Alice', 'Brown', 'alice.b@corp.com', '2021-06-10', 2, 'HR Manager');
INSERT INTO company_projects (project_name, start_date, priority_level, assigned_dept_id) VALUES ('Alpha System', '2023-01-01', 1, 1);
INSERT INTO company_projects (project_name, start_date, priority_level, assigned_dept_id) VALUES ('Beta Migration', '2023-05-01', 2, 1);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 1, 'Backend Dev', 160);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 2, 'Lead Dev', 120);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (2, 2, 'Consultant', 40);
INSERT INTO employee_performance (employee_id, review_date, rating, reviewer_id) VALUES (1, '2023-12-01', 5, 2);
INSERT INTO department_resources (department_id, resource_name, quantity, status) VALUES (1, 'Server Rack', 5, 'Operational');
INSERT INTO department_resources (department_id, resource_name, quantity, status) VALUES (1, 'Laptop', 50, 'In Use');
INSERT INTO department_resources (department_id, resource_name, quantity, status) VALUES (2, 'Printer', 2, 'Faulty');
ALTER TABLE company_employees ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE company_employees ADD COLUMN IF NOT EXISTS address TEXT;
ALTER TABLE company_projects ADD COLUMN IF NOT EXISTS is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE company_projects ADD COLUMN IF NOT EXISTS budget_allocated NUMERIC(15, 2);
ALTER TABLE employee_performance ADD COLUMN IF NOT EXISTS self_evaluation TEXT;
ALTER TABLE employee_performance ADD COLUMN IF NOT EXISTS goal_alignment_score INTEGER;
ALTER TABLE company_departments ADD COLUMN IF NOT EXISTS location VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN IF NOT EXISTS floor_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS start_time TIMESTAMP;
ALTER TABLE department_resources ADD COLUMN IF NOT EXISTS maintenance_due_date DATE;
ALTER TABLE department_resources ADD COLUMN IF NOT EXISTS purchase_date DATE;
ALTER TABLE company_employees ALTER COLUMN job_title SET DEFAULT 'Junior Staff';
ALTER TABLE company_projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE employee_performance ALTER COLUMN rating SET DEFAULT 3;
ALTER TABLE project_assignments ALTER COLUMN hours_allocated SET DEFAULT 0;
ALTER TABLE department_resources ALTER COLUMN quantity SET DEFAULT 1;
ALTER TABLE company_departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE company_employees ALTER COLUMN hire_date SET NOT NULL;
ALTER TABLE company_projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE employee_performance ALTER COLUMN employee_id SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE department_resources ALTER COLUMN department_id SET NOT NULL;