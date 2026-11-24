DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS department_contacts;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    office_location VARCHAR(200),
    budget_allocated NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    performance_score INTEGER,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    resource_name VARCHAR(100),
    quantity INTEGER,
    acquisition_date DATE
);

CREATE TABLE department_contacts (
    contact_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    phone_number VARCHAR(20),
    emergency_contact VARCHAR(100),
    fax_number VARCHAR(20)
);

CREATE TABLE employee_details (
    detail_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20),
    emergency_name VARCHAR(100)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_code VARCHAR(20),
    start_date DATE,
    estimated_hours INTEGER,
    status VARCHAR(50)
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_resources TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_contacts TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_details TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

INSERT INTO departments (name, office_location, budget_allocated) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget_allocated) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO departments (name, office_location, budget_allocated) VALUES ('Marketing', 'Building C', 250000.00);

INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000.00, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 92000.00, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 75000.00, 2);

INSERT INTO department_resources (department_id, resource_name, quantity, acquisition_date) VALUES (1, 'Server Rack', 5, '2023-01-10');
INSERT INTO department_resources (department_id, resource_name, quantity, acquisition_date) VALUES (1, 'Development Laptop', 20, '2023-02-15');
INSERT INTO department_resources (department_id, resource_name, quantity, acquisition_date) VALUES (2, 'Office Chair', 10, '2023-03-01');

INSERT INTO department_contacts (department_id, phone_number, emergency_contact) VALUES (1, '555-0101', 'Support Desk');
INSERT INTO department_contacts (department_id, phone_number, emergency_contact) VALUES (2, '555-0102', 'HR Manager');

INSERT INTO employee_details (employee_id, address_line1, city, zip_code) VALUES (1, '123 Tech Lane', 'San Francisco', '94105');
INSERT INTO employee_details (employee_id, address_line1, city, zip_code) VALUES (2, '456 Innovation Way', 'San Francisco', '94105');
INSERT INTO employee_details (employee_id, address_line1, city, zip_code) VALUES (3, '789 People St', 'Oakland', '94601');

INSERT INTO project_assignments (employee_id, project_code, start_date, estimated_hours, status) VALUES (1, 'PRJ-001', '2023-05-01', 120, 'Active');
INSERT INTO project_assignments (employee_id, project_code, start_date, estimated_hours, status) VALUES (2, 'PRJ-001', '2023-05-01', 120, 'Active');
INSERT INTO project_assignments (employee_id, project_code, start_date, estimated_hours, status) VALUES (1, 'PRJ-002', '2023-06-01', 80, 'Pending');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER;
ALTER TABLE department_resources ADD COLUMN supplier_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN date_of_birth DATE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE project_assignments ADD COLUMN completion_date DATE;
ALTER TABLE department_contacts ADD COLUMN extension VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN personal_email VARCHAR(100);

UPDATE departments SET internal_code = 'ENG-01' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'HR-01' WHERE name = 'Human Resources';
UPDATE departments SET internal_code = 'MKT-01' WHERE name = 'Marketing';
UPDATE employees SET middle_name = 'Middle' WHERE employee_id > 0;
UPDATE project_assignments SET priority_level = 1 WHERE status = 'Active';
UPDATE project_assignments SET priority_level = 2 WHERE status = 'Pending';
UPDATE department_resources SET supplier_name = 'TechSupplies Inc' WHERE resource_id > 0;
UPDATE employee_details SET date_of_birth = '1990-01-01' WHERE detail_id > 0;
UPDATE departments SET region = 'North' WHERE department_id > 0;
UPDATE department_contacts SET extension = '101' WHERE contact_id > 0;

ALTER TABLE employees ALTER COLUMN performance_score SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE department_resources ALTER COLUMN quantity SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE employee_details ALTER COLUMN zip_code SET DEFAULT '00000'