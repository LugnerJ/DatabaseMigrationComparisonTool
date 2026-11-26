DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS analyst_user;
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    department_code VARCHAR(10)
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_details (
    detail_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    address TEXT,
    phone_number VARCHAR(20),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20),
    birth_date DATE,
    years_of_experience INTEGER
);
CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    resource_name VARCHAR(255),
    resource_type VARCHAR(50),
    quantity INTEGER,
    acquisition_date DATE
);
CREATE TABLE employee_tasks (
    task_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    priority VARCHAR(20),
    status VARCHAR(20),
    start_date DATE,
    due_date DATE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(255),
    role_in_project VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE,
    estimated_hours INTEGER
);
INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 85000, 'Developer');
INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('Bob', 'Johnson', 'bob@company.com', 95000, 'Manager');
INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Human Resources', 'Chicago', 200000.00);
INSERT INTO employee_details (employee_id, address, phone_number, years_of_experience) VALUES (1, '123 Pine St', '555-0101', 5);
INSERT INTO employee_details (employee_id, address, phone_number, years_of_experience) VALUES (2, '456 Oak Ave', '555-0102', 10);
INSERT INTO department_resources (dept_id, resource_name, resource_type, quantity) VALUES (1, 'Server Rack', 'Hardware', 2);
INSERT INTO department_resources (dept_id, resource_name, resource_type, quantity) VALUES (1, 'Laptop', 'Hardware', 50);
INSERT INTO employee_tasks (employee_id, task_description, priority, status) VALUES (1, 'Database Migration', 'High', 'In Progress');
INSERT INTO project_assignments (employee_id, project_name, role_in_project, estimated_hours) VALUES (1, 'Cloud Migration', 'Lead', 120);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN country VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN building_number VARCHAR(10);
GRANT SELECT, INSERT, UPDATE ON employees TO admin_user;
GRANT SELECT, INSERT, UPDATE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE ON employee_details TO admin_user;
GRANT SELECT, INSERT, UPDATE ON department_resources TO admin_user;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO admin_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO admin_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_details TO analyst_user;
GRANT SELECT ON department_resources TO analyst_user;
GRANT SELECT ON employee_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 60000, 'Intern');
INSERT INTO departments (dept_name, location, budget) VALUES ('Sales', 'Austin', 300000.00);
INSERT INTO employee_details (employee_id, address, phone_number, years_of_experience) VALUES (3, '789 Maple St', '555-0103', 1);
INSERT INTO department_resources (dept_id, resource_name, resource_type, quantity) VALUES (3, 'Monitor', 'Hardware', 10);
INSERT INTO employee_tasks (employee_id, task_description, priority, status) VALUES (3, 'Market Analysis', 'Medium', 'Pending');
INSERT INTO project_assignments (employee_id, project_name, role_in_project, estimated_hours) VALUES (3, 'Campaign 2024', 'Support', 40);
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_details TO analyst_user;
GRANT SELECT ON department_resources TO analyst_user;
GRANT SELECT ON employee_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
COMMIT;