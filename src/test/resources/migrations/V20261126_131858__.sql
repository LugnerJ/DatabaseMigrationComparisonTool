DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS product_categories;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS db_admin_user;
DROP USER IF EXISTS db_readonly_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(200),
    established_date DATE,
    manager_name VARCHAR(100)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    department_id INT REFERENCES departments(department_id),
    salary INT,
    job_title VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    contract_type VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INT,
    status VARCHAR(20),
    department_id INT REFERENCES departments(department_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(150),
    assigned_employee_id INT REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description TEXT,
    assignment_date DATE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    performed_by VARCHAR(100),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    table_affected VARCHAR(50),
    query_details TEXT
);

CREATE TABLE product_categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    parent_category_id INT
);

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    company_name VARCHAR(100),
    contact_person VARCHAR(100),
    phone_number VARCHAR(20),
    country VARCHAR(50)
);

CREATE TABLE inventory (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(150),
    category_id INT REFERENCES product_categories(category_id),
    supplier_id INT REFERENCES suppliers(supplier_id),
    stock_quantity INT,
    unit_price INT,
    reorder_level INT,
    last_updated TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    full_name VARCHAR(150),
    email VARCHAR(100),
    registration_date DATE,
    loyalty_points INT,
    credit_limit INT
);

CREATE USER db_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER db_readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO db_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO db_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO db_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO db_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO db_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO db_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_categories TO db_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON suppliers TO db_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory TO db_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO db_admin_user;

GRANT SELECT ON departments TO db_readonly_user;
GRANT SELECT ON employees TO db_readonly_user;
GRANT SELECT ON projects TO db_readonly_user;
GRANT SELECT ON project_tasks TO db_readonly_user;
GRANT SELECT ON project_assignments TO db_readonly_user;
GRANT SELECT ON audit_logs TO db_readonly_user;
GRANT SELECT ON product_categories TO db_readonly_user;
GRANT SELECT ON suppliers TO db_readonly_user;
GRANT SELECT ON inventory TO db_readonly_user;
GRANT SELECT ON customers TO db_readonly_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate INT;
ALTER TABLE projects ADD COLUMN objective VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_id INT;
ALTER TABLE customers ADD COLUMN address_line1 VARCHAR(200);
ALTER TABLE customers ADD COLUMN address_line2 VARCHAR(200);
ALTER TABLE customers ADD COLUMN city VARCHAR(100);
ALTER TABLE customers ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE customers ADD COLUMN country_code VARCHAR(10);
ALTER TABLE inventory ADD COLUMN warehouse_location VARCHAR(100);
ALTER TABLE inventory ADD COLUMN storage_temp INT;
ALTER TABLE inventory ADD COLUMN batch_number VARCHAR(50);
ALTER TABLE inventory ADD COLUMN is_hazardous BOOLEAN DEFAULT FALSE;
ALTER TABLE inventory ADD COLUMN expiration_date DATE;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN module_name VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN error_code INT;