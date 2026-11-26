DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS suppliers;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS data_entry_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE suppliers (
    id SERIAL PRIMARY KEY,
    supplier_name VARCHAR(255) NOT NULL,
    contact_email VARCHAR(255),
    rating INTEGER
);

CREATE TABLE inventory (
    id SERIAL PRIMARY KEY,
    supplier_id INTEGER REFERENCES suppliers(id),
    item_code VARCHAR(50) UNIQUE NOT NULL,
    quantity INTEGER DEFAULT 0,
    unit_price INTEGER,
    location_code VARCHAR(20)
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_name VARCHAR(255),
    hours_allocated INTEGER,
    start_date DATE
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    entity_id INTEGER,
    user_name VARCHAR(100),
    log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_entry_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON inventory TO reporting_user;
GRANT SELECT ON orders TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;

GRANT INSERT, UPDATE, SELECT ON inventory TO data_entry_user;
GRANT INSERT, UPDATE, SELECT ON orders TO data_entry_user;
GRANT INSERT, SELECT ON audit_logs TO data_entry_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000);
INSERT INTO departments (name, budget) VALUES ('Sales', 250000);
INSERT INTO departments (name, budget) VALUES ('HR', 100000);
INSERT INTO departments (name, budget) VALUES ('Finance', 150000);
INSERT INTO departments (name, budget) VALUES ('Marketing', 200000);

INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@company.com', 85000, 'Developer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Jane', 'Smith', 'jane.smith@company.com', 90000, 'Senior Developer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (2, 'Bob', 'Brown', 'bob.brown@company.com', 60000, 'Sales Rep');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (3, 'Alice', 'White', 'alice.white@company.com', 55000, 'HR Coordinator');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (4, 'Charlie', 'Green', 'charlie.green@company.com', 75000, 'Analyst');

INSERT INTO suppliers (supplier_name, contact_email, rating) VALUES ('Tech Corp', 'sales@techcorp.com', 5);
INSERT INTO suppliers (supplier_name, contact_email, rating) VALUES ('Office Supplies Inc', 'orders@officesupplies.com', 4);
INSERT INTO suppliers (supplier_name, contact_email, rating) VALUES ('Global Logistics', 'support@globallog.com', 3);

INSERT INTO inventory (supplier_id, item_code, quantity, unit_price, location_code) VALUES (1, 'HW-001', 50, 1000, 'WH-A1');
INSERT INTO inventory (supplier_id, item_code, quantity, unit_price, location_code) VALUES (1, 'HW-002', 20, 500, 'WH-A2');
INSERT INTO inventory (supplier_id, item_code, quantity, unit_price, location_code) VALUES (2, 'ST-001', 1000, 5, 'WH-B1');

INSERT INTO orders (employee_id, total_amount, status) VALUES (1, 2000, 'COMPLETED');
INSERT INTO orders (employee_id, total_amount, status) VALUES (2, 5000, 'PENDING');
INSERT INTO orders (employee_id, total_amount, status) VALUES (3, 150, 'COMPLETED');

INSERT INTO project_assignments (employee_id, project_name, hours_allocated, start_date) VALUES (1, 'Cloud Migration', 160, '2023-01-01');
INSERT INTO project_assignments (employee_id, project_name, hours_allocated, start_date) VALUES (2, 'Security Audit', 80, '2023-02-01');
INSERT INTO project_assignments (employee_id, project_name, hours_allocated, start_date) VALUES (5, 'Q1 Reporting', 40, '2023-03-01');

INSERT INTO audit_logs (event_type, entity_id, user_name, details) VALUES ('INSERT', 1, 'admin', 'Created department Engineering');
INSERT INTO audit_logs (event_type, entity_id, user_name, details) VALUES ('UPDATE', 1, 'admin', 'Updated employee salary');
INSERT INTO audit_logs (event_type, entity_id, user_name, details) VALUES ('DELETE', 99, 'admin', 'Removed old record');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE inventory ADD COLUMN min_stock_level INTEGER;
ALTER TABLE orders ADD COLUMN shipping_address TEXT;
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER;
ALTER TABLE suppliers ADD COLUMN region VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE inventory ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE orders ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE suppliers ADD COLUMN active_status BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN request_id UUID;
ALTER TABLE employees ALTER COLUMN job_title TYPE VARCHAR(150);
ALTER TABLE inventory ALTER COLUMN unit_price TYPE NUMERIC(12,2);
ALTER TABLE orders ALTER COLUMN total_amount TYPE NUMERIC(15,2);
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE suppliers ALTER COLUMN rating SET DEFAULT 0;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN hours_allocated SET DEFAULT 0;
ALTER TABLE inventory ALTER COLUMN quantity SET DEFAULT 0;
ALTER TABLE audit_logs ALTER COLUMN details TYPE VARCHAR(1000);
ALTER TABLE orders ALTER COLUMN status SET DEFAULT 'NEW';
ALTER TABLE departments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE project_assignments ALTER COLUMN start_date SET DEFAULT CURRENT_DATE;
ALTER TABLE suppliers ALTER COLUMN contact_email TYPE VARCHAR(300);
ALTER TABLE inventory ALTER COLUMN location_code TYPE VARCHAR(50);
ALTER TABLE employees ALTER COLUMN email TYPE VARCHAR(300);
ALTER TABLE orders ALTER COLUMN payment_method SET DEFAULT 'CREDIT_CARD';
ALTER TABLE departments ALTER COLUMN internal_code TYPE VARCHAR(20);
ALTER TABLE audit_logs ALTER COLUMN user_name SET DEFAULT 'system';
ALTER TABLE suppliers ALTER COLUMN active_status SET DEFAULT TRUE;
ALTER TABLE project_assignments ALTER COLUMN priority_level SET DEFAULT 1;
ALTER TABLE inventory ALTER COLUMN min_stock_level SET DEFAULT 10;
ALTER TABLE employees ALTER COLUMN phone_number TYPE VARCHAR(30);
ALTER TABLE orders ALTER COLUMN shipping_address TYPE TEXT;
ALTER TABLE audit_logs ALTER COLUMN event_type TYPE VARCHAR(100)