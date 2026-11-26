DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance_logs;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS company_projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS auditor_role;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget_code VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE company_projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    assigned_dept_id INTEGER REFERENCES departments(dept_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES company_projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    allocated_hours INTEGER
);
CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    resource_name VARCHAR(255),
    quantity INTEGER,
    last_maintenance DATE
);
CREATE TABLE employee_performance_logs (
    log_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date TIMESTAMP,
    rating INTEGER,
    comments TEXT,
    reviewer_id INTEGER REFERENCES employees(emp_id)
);
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON company_projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON department_resources TO auditor_role;
GRANT SELECT ON employee_performance_logs TO auditor_role;
INSERT INTO departments (name, location, budget_code) VALUES ('Engineering', 'Building A', 'ENG-001');
INSERT INTO departments (name, location, budget_code) VALUES ('Human Resources', 'Building B', 'HR-002');
INSERT INTO departments (name, location, budget_code) VALUES ('Marketing', 'Building C', 'MKT-003');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000.00, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 92000.00, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Alice', 'Johnson', 'alice.j@corp.com', '2019-11-05', 75000.00, 2);
INSERT INTO company_projects (project_name, start_date, end_date, priority_level, assigned_dept_id) VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 1, 1);
INSERT INTO company_projects (project_name, start_date, end_date, priority_level, assigned_dept_id) VALUES ('New Website', '2024-02-01', '2024-06-30', 2, 3);
INSERT INTO project_assignments (project_id, emp_id, role_description, allocated_hours) VALUES (1, 1, 'Lead Developer', 40);
INSERT INTO project_assignments (project_id, emp_id, role_description, allocated_hours) VALUES (1, 2, 'Cloud Architect', 35);
INSERT INTO department_resources (dept_id, resource_name, quantity, last_maintenance) VALUES (1, 'Server Rack', 5, '2023-10-01');
INSERT INTO department_resources (dept_id, resource_name, quantity, last_maintenance) VALUES (2, 'Printer', 10, '2024-01-10');
INSERT INTO employee_performance_logs (emp_id, review_date, rating, comments, reviewer_id) VALUES (1, '2023-12-01', 5, 'Excellent performance', 2);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE company_projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE department_resources ADD COLUMN asset_tag VARCHAR(50);
INSERT INTO departments (name, location, budget_code) VALUES ('Sales', 'Building D', 'SLS-004');
INSERT INTO departments (name, location, budget_code) VALUES ('Finance', 'Building E', 'FIN-005');
INSERT INTO departments (name, location, budget_code) VALUES ('Legal', 'Building F', 'LEG-006');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Bob', 'Brown', 'bob.b@corp.com', '2022-05-10', 65000.00, 4);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Charlie', 'Davis', 'charlie.d@corp.com', '2021-08-15', 95000.00, 5);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Diana', 'Evans', 'diana.e@corp.com', '2023-01-20', 88000.00, 6);
INSERT INTO company_projects (project_name, start_date, end_date, priority_level, assigned_dept_id) VALUES ('Quarterly Audit', '2024-04-01', '2024-04-30', 1, 5);
INSERT INTO company_projects (project_name, start_date, end_date, priority_level, assigned_dept_id) VALUES ('Policy Update', '2024-05-01', '2024-07-01', 3, 6);
INSERT INTO project_assignments (project_id, emp_id, role_description, allocated_hours) VALUES (3, 5, 'Financial Analyst', 20);
INSERT INTO project_assignments (project_id, emp_id, role_description, allocated_hours) VALUES (4, 6, 'Legal Counsel', 15);
INSERT INTO department_resources (dept_id, resource_name, quantity, last_maintenance) VALUES (4, 'Laptop', 20, '2024-02-01');
INSERT INTO department_resources (dept_id, resource_name, quantity, last_maintenance) VALUES (5, 'Calculator', 50, '2023-12-15');
INSERT INTO employee_performance_logs (emp_id, review_date, rating, comments, reviewer_id) VALUES (4, '2024-01-15', 4, 'Steady progress', 5);
INSERT INTO employee_performance_logs (emp_id, review_date, rating, comments, reviewer_id) VALUES (5, '2024-01-20', 5, 'Outstanding analyst', 5);
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Main Office';
ALTER TABLE company_projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE project_assignments ALTER COLUMN allocated_hours SET DEFAULT 0;
ALTER TABLE department_resources ALTER COLUMN quantity SET DEFAULT 1;
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Eve', 'Foster', 'eve.f@corp.com', '2023-09-01', 72000.00, 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Frank', 'Green', 'frank.g@corp.com', '2022-11-12', 68000.00, 4);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Grace', 'Harris', 'grace.h@corp.com', '2023-02-28', 77000.00, 2);
INSERT INTO employee_performance_logs (emp_id, review_date, rating, comments, reviewer_id) VALUES (2, '2024-02-10', 4, 'Consistent quality', 2);
INSERT INTO employee_performance_logs (emp_id, review_date, rating, comments, reviewer_id) VALUES (3, '2024-02-15', 3, 'Improving skills', 3);
INSERT INTO employee_performance_logs (emp_id, review_date, rating, comments, reviewer_id) VALUES (7, '2024-02-20', 4, 'Great teamwork', 1);
INSERT INTO employee_performance_logs (emp_id, review_date, rating, comments, reviewer_id) VALUES (8, '2024-02-25', 5, 'Exceeded sales targets', 4);
INSERT INTO employee_performance_logs (emp_id, review_date, rating, comments, reviewer_id) VALUES (9, '2024-03-01', 4, 'Very helpful', 3);
INSERT INTO project_assignments (project_id, emp_id, role_description, allocated_hours) VALUES (2, 7, 'Campaign Lead', 40);
INSERT INTO project_assignments (project_id, emp_id, role_description, allocated_hours) VALUES (2, 9, 'Marketing Specialist', 25);
INSERT INTO department_resources (dept_id, resource_name, quantity, last_maintenance) VALUES (3, 'Camera', 2, '2024-01-20');
INSERT INTO department_resources (dept_id, resource_name, quantity, last_maintenance) VALUES (6, 'Filing Cabinet', 15, '2023-11-30');
INSERT INTO departments (name, location, budget_code) VALUES ('Operations', 'Building G', 'OPS-007');
INSERT INTO departments (name, location, budget_code) VALUES ('IT', 'Building H', 'IT-008');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Henry', 'Irving', 'henry.i@corp.com', '2024-01-05', 82000.00, 7);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Ivy', 'Jones', 'ivy.j@corp.com', '2024-02-15', 89000.00, 8);
INSERT INTO company_projects (project_name, start_date, end_date, priority_level, assigned_dept_id) VALUES ('Hardware Refresh', '2024-06-01', '2024-12-31', 2, 8);
INSERT INTO project_assignments (project_id, emp_id, role_description, allocated_hours) VALUES (5, 11, 'Systems Engineer', 40);
INSERT INTO department_resources (dept_id, resource_name, quantity, last_maintenance) VALUES (7, 'Forklift', 2, '2024-03-01');
INSERT INTO department_resources (dept_id, resource_name, quantity, last_maintenance) VALUES (8, 'Monitor', 100, '2024-03-05');
INSERT INTO employee_performance_logs (emp_id, review_date, rating, comments, reviewer_id) VALUES (10, '2024-03-10', 4, 'Strong start', 10);
INSERT INTO employee_performance_logs (emp_id, review_date, rating, comments, reviewer_id) VALUES (11, '2024-03-15', 5, 'Highly technical', 11);
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO auditor_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO auditor_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_projects TO auditor_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO auditor_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_resources TO auditor_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_performance_logs TO auditor_role;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE company_projects ADD COLUMN budget NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN status_code VARCHAR(10);
ALTER TABLE department_resources ADD COLUMN room_number VARCHAR(10);
INSERT INTO departments (name, location, budget_code) VALUES ('Logistics', 'Building I', 'LOG-009');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Jack', 'King', 'jack.k@corp.com', '2024-03-01', 55000.00, 9);
INSERT INTO company_projects (project_name, start_date, end_date, priority_level, assigned_dept_id) VALUES ('Fleet Upgrade', '2024-07-01', '2024-09-01', 3, 9);
INSERT INTO project_assignments (project_id, emp_id, role_description, allocated_hours) VALUES (6, 12, 'Logistics Coord', 30);
INSERT INTO department_resources (dept_id, resource_name, quantity, last_maintenance) VALUES (9, 'Warehouse Trolley', 10, '2024-03-10');
INSERT INTO employee_performance_logs (emp_id, review_date, rating, comments, reviewer_id) VALUES (12, '2024-03-20', 3, 'Initial onboarding', 12);