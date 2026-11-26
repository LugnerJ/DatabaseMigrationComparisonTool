DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS admin_user;
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary DECIMAL(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100),
    budget DECIMAL(15, 2),
    head_of_department_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_details (
    detail_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(50)
);
CREATE TABLE department_resources (
    resource_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    resource_name VARCHAR(100),
    acquisition_date DATE,
    maintenance_interval_days INTEGER
);
CREATE TABLE employee_tasks (
    task_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    priority_level INTEGER,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(200),
    role_name VARCHAR(100),
    allocation_percentage DECIMAL(5, 2),
    start_date DATE
);
GRANT SELECT ON employees TO report_user;
GRANT SELECT ON departments TO report_user;
GRANT SELECT ON employee_tasks TO report_user;
GRANT ALL PRIVILEGES ON TABLE employees TO admin_user;
GRANT ALL PRIVILEGES ON TABLE departments TO admin_user;
GRANT ALL PRIVILEGES ON TABLE employee_details TO admin_user;
GRANT ALL PRIVILEGES ON TABLE department_resources TO admin_user;
GRANT ALL PRIVILEGES ON TABLE employee_tasks TO admin_user;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO admin_user;
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@company.com', '2020-01-15', 75000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Jane', 'Smith', 'jane.smith@company.com', '2021-03-22', 82000.50);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'Bob', 'Johnson', 'bob.johnson@company.com', '2019-11-05', 68000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (4, 'Alice', 'Williams', 'alice.williams@company.com', '2022-06-10', 95000.75);
INSERT INTO departments (department_id, department_name, location_city, budget) VALUES (10, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (department_id, department_name, location_city, budget) VALUES (20, 'Marketing', 'San Francisco', 300000.00);
INSERT INTO employee_tasks (task_id, employee_id, task_description, priority_level, status) VALUES (100, 1, 'Database optimization', 1, 'In Progress');
INSERT INTO employee_tasks (task_id, employee_id, task_description, priority_level, status) VALUES (101, 2, 'Campaign design', 2, 'Pending');
INSERT INTO employee_tasks (task_id, employee_id, task_description, priority_level, status) VALUES (102, 3, 'Unit testing', 1, 'Completed');
INSERT INTO employee_tasks (task_id, employee_id, task_description, priority_level, status) VALUES (103, 4, 'Cloud migration', 1, 'In Progress');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN opening_hours VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN deadline DATE;
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(200);
ALTER TABLE project_assignments ADD COLUMN contract_value DECIMAL(15, 2);
ALTER TABLE project_assignments ADD COLUMN is_urgent BOOLEAN;