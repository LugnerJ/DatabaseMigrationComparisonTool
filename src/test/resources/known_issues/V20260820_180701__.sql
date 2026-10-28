DROP TABLE IF EXISTS audit_logs_archive CASCADE;
DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

DROP USER IF EXISTS db_admin;
DROP USER IF EXISTS report_viewer;
DROP USER IF EXISTS data_entry;

CREATE USER db_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_entry WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(100) NOT NULL,
    budget NUMERIC(12, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    metadata JSON DEFAULT '{}'::json
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(10, 2),
    commission_pct NUMERIC(3, 2) DEFAULT 0.00,
    department_id INTEGER REFERENCES departments(department_id),
    manager_id INTEGER REFERENCES employees(employee_id),
    job_title VARCHAR(50) NOT NULL,
    performance_score INTEGER,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_code VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(150) NOT NULL,
    description TEXT,
    unit_price NUMERIC(10, 2) NOT NULL,
    units_in_stock INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 10,
    discontinued BOOLEAN DEFAULT FALSE,
    supplier_info JSON DEFAULT '{"supplier": "Unknown", "rating": 3}'::json,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    customer_email VARCHAR(100) NOT NULL,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP WITH TIME ZONE,
    order_status VARCHAR(30) DEFAULT 'PENDING',
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    employee_id INTEGER REFERENCES employees(employee_id),
    total_amount NUMERIC(12, 2) DEFAULT 0.00,
    tax_amount NUMERIC(10, 2) DEFAULT 0.00,
    discount_amount NUMERIC(10, 2) DEFAULT 0.00,
    internal_notes TEXT
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    line_total NUMERIC(12, 2),
    discount_applied NUMERIC(5, 2) DEFAULT 0.00
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    operation_type VARCHAR(10) NOT NULL,
    record_id INTEGER NOT NULL,
    performed_by VARCHAR(50) DEFAULT CURRENT_USER,
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_data JSON DEFAULT NULL::json,
    new_data JSON DEFAULT NULL::json,
    ip_address VARCHAR(45) DEFAULT '127.0.0.1'
);

INSERT INTO departments (department_name, location, budget, metadata) 
VALUES 
('Executive', 'New York', 5000000.00, '{"floor": 10, "wing": "A"}'::json),
('Research and Development', 'Boston', 3000000.00, '{"floor": 8, "wing": "B"}'::json),
('Sales and Marketing', 'Chicago', 2000000.00, '{"floor": 5, "wing": "C"}'::json),
('Human Resources', 'San Francisco', 1000000.00, '{"floor": 3, "wing": "D"}'::json);

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, salary, department_id, job_title, performance_score) 
VALUES 
('Alice', 'Smith', 'alice.smith@example.com', '555-0101', '2015-06-01', 150000.00, 1, 'Chief Executive Officer', 5),
('Bob', 'Johnson', 'bob.johnson@example.com', '555-0102', '2017-03-15', 110000.00, 2, 'R&D Director', 4),
('Charlie', 'Brown', 'charlie.brown@example.com', '555-0103', '2019-08-20', 85000.00, 3, 'Sales Manager', 4),
('Diana', 'Prince', 'diana.prince@example.com', '555-0104', '2021-01-10', 75000.00, 4, 'HR Specialist', 3);

INSERT INTO products (product_code, product_name, description, unit_price, units_in_stock, supplier_info) 
VALUES 
('PRD-001', 'Enterprise Server X1', 'High performance server with 64GB RAM', 2499.99, 15, '{"supplier": "Dell", "rating": 5}'::json),
('PRD-002', 'UltraBook Pro 15', 'Laptop with 16GB RAM and 512GB SSD', 1299.50, 40, '{"supplier": "Lenovo", "rating": 4}'::json),
('PRD-003', 'Wireless Ergonomic Mouse', 'Bluetooth mouse with comfortable grip', 49.99, 200, '{"supplier": "Logitech", "rating": 4}'::json),
('PRD-004', 'UltraWide Monitor 34', 'Curved 34-inch IPS monitor', 599.00, 25, '{"supplier": "LG", "rating": 5}'::json);

INSERT INTO orders (customer_name, customer_email, shipping_address, billing_address, employee_id, total_amount, tax_amount, order_status) 
VALUES 
('Acme Corp', 'purchasing@acmecorp.com', '123 Industrial Way, Chicago, IL', '123 Industrial Way, Chicago, IL', 3, 3099.47, 247.96, 'SHIPPED'),
('Globex Corporation', 'orders@globex.com', '456 Innovation Dr, Boston, MA', '456 Innovation Dr, Boston, MA', 3, 1349.49, 107.96, 'PROCESSING'),
('Initech', 'billing@initech.com', '789 Software Rd, Austin, TX', '789 Software Rd, Austin, TX', 3, 599.00, 47.92, 'PENDING');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, line_total) 
VALUES 
(1, 1, 1, 2499.99, 0.00, 2499.99),
(1, 3, 2, 49.99, 5.00, 99.98),
(2, 2, 1, 1299.50, 0.00, 1299.50),
(2, 3, 1, 49.99, 0.00, 49.99),
(3, 4, 1, 599.00, 0.00, 599.00);

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO db_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO db_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;

GRANT SELECT, INSERT, UPDATE ON departments, employees, products, orders, order_items TO data_entry;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO data_entry;

CREATE TABLE audit_logs_archive (
    archive_id SERIAL PRIMARY KEY,
    original_log_id INTEGER,
    table_name VARCHAR(50),
    operation_type VARCHAR(10),
    archived_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_logs_archive (original_log_id, table_name, operation_type)
SELECT log_id, table_name, operation_type 
FROM audit_logs 
WHERE 1 = 0;

GRANT SELECT ON audit_logs_archive TO report_viewer;
GRANT ALL PRIVILEGES ON audit_logs_archive TO db_admin