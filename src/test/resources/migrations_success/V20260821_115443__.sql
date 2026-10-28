DROP DATABASE IF EXISTS corporate_operations_db;
CREATE DATABASE corporate_operations_db;

DROP ROLE IF EXISTS hr_admin_user;
CREATE ROLE hr_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_writer_user;
CREATE ROLE hr_writer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_readonly_user;
CREATE ROLE hr_readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS inventory_admin_user;
CREATE ROLE inventory_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    department_code VARCHAR(20) NOT NULL,
    location VARCHAR(200),
    budget NUMERIC(14,2) DEFAULT 0.00,
    established_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(120) NOT NULL,
    category_description TEXT,
    parent_category_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(80) NOT NULL,
    last_name VARCHAR(80) NOT NULL,
    email VARCHAR(180) NOT NULL,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(120),
    department_id INTEGER REFERENCES departments(department_id),
    manager_id INTEGER,
    employment_status VARCHAR(30) DEFAULT 'ACTIVE',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(160) NOT NULL,
    project_description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(14,2) DEFAULT 0.00,
    department_id INTEGER REFERENCES departments(department_id),
    project_status VARCHAR(30) DEFAULT 'PLANNED'
);

CREATE TABLE employee_projects (
    employee_project_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    role_in_project VARCHAR(100),
    hours_allocated NUMERIC(6,2) DEFAULT 0,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE salaries (
    salary_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    base_salary NUMERIC(12,2) NOT NULL,
    bonus NUMERIC(12,2) DEFAULT 0.00,
    currency_code VARCHAR(10) DEFAULT 'USD',
    effective_date DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date DATE
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(200) NOT NULL,
    product_sku VARCHAR(60) NOT NULL,
    category_id INTEGER REFERENCES categories(category_id),
    unit_price NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    stock_quantity INTEGER DEFAULT 0,
    reorder_level INTEGER DEFAULT 10,
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    order_status VARCHAR(30) DEFAULT 'PENDING',
    shipping_address VARCHAR(250),
    total_amount NUMERIC(14,2) DEFAULT 0.00,
    notes TEXT
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id),
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price NUMERIC(12,2) NOT NULL,
    line_total NUMERIC(14,2) DEFAULT 0.00
);

CREATE TABLE audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    changed_by VARCHAR(120),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);

ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(150);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(30);
ALTER TABLE products ADD COLUMN warehouse_location VARCHAR(100);
ALTER TABLE orders ADD COLUMN priority_level VARCHAR(20) DEFAULT 'NORMAL';

GRANT CONNECT ON DATABASE corporate_operations_db TO hr_admin_user;
GRANT CONNECT ON DATABASE corporate_operations_db TO hr_writer_user;
GRANT CONNECT ON DATABASE corporate_operations_db TO hr_readonly_user;
GRANT CONNECT ON DATABASE corporate_operations_db TO inventory_admin_user;

GRANT USAGE ON SCHEMA public TO hr_admin_user, hr_writer_user, hr_readonly_user, inventory_admin_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO hr_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO hr_admin_user;

GRANT SELECT, INSERT, UPDATE ON departments TO hr_writer_user;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_writer_user;
GRANT SELECT, INSERT, UPDATE ON projects TO hr_writer_user;
GRANT SELECT, INSERT, UPDATE ON employee_projects TO hr_writer_user;
GRANT SELECT, INSERT, UPDATE ON salaries TO hr_writer_user;
GRANT SELECT, INSERT ON audit_log TO hr_writer_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_writer_user;

GRANT SELECT ON departments TO hr_readonly_user;
GRANT SELECT ON employees TO hr_readonly_user;
GRANT SELECT ON projects TO hr_readonly_user;
GRANT SELECT ON employee_projects TO hr_readonly_user;
GRANT SELECT ON salaries TO hr_readonly_user;
GRANT SELECT ON audit_log TO hr_readonly_user;

GRANT ALL PRIVILEGES ON products TO inventory_admin_user;
GRANT ALL PRIVILEGES ON categories TO inventory_admin_user;
GRANT ALL PRIVILEGES ON orders TO inventory_admin_user;
GRANT ALL PRIVILEGES ON order_items TO inventory_admin_user;
GRANT SELECT ON employees TO inventory_admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO inventory_admin_user;

REVOKE INSERT, UPDATE, DELETE ON salaries FROM hr_readonly_user;
REVOKE ALL PRIVILEGES ON audit_log FROM hr_readonly_user;
GRANT SELECT ON audit_log TO hr_readonly_user;
REVOKE DELETE ON employees FROM hr_writer_user;
REVOKE DELETE ON projects FROM hr_writer_user;

INSERT INTO departments (department_name, department_code, location, budget)
VALUES
('Human Resources', 'HR001', 'Building A - Floor 2', 250000.00),
('Information Technology', 'IT002', 'Building B - Floor 4', 500000.00),
('Sales and Marketing', 'SM003', 'Building A - Floor 1', 350000.00),
('Warehouse Operations', 'WH004', 'Building C - Ground Floor', 180000.00);

INSERT INTO categories (category_name, category_description)
VALUES
('Electronics', 'Electronic devices and accessories'),
('Office Supplies', 'General office and stationery supplies'),
('Furniture', 'Office and warehouse furniture items');

INSERT INTO employees (first_name, last_name, email, hire_date, job_title, department_id)
VALUES
('Alice', 'Johnson', 'alice.johnson@corp.example.com', CURRENT_DATE, 'HR Manager', 1),
('Bob', 'Smith', 'bob.smith@corp.example.com', CURRENT_DATE, 'IT Director', 2),
('Carla', 'Nguyen', 'carla.nguyen@corp.example.com', CURRENT_DATE, 'Sales Lead', 3),
('David', 'Martinez', 'david.martinez@corp.example.com', CURRENT_DATE, 'Warehouse Supervisor', 4);