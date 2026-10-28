DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS report_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    department VARCHAR(50) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL,
    contact_name VARCHAR(100) NOT NULL,
    contact_title VARCHAR(50),
    address VARCHAR(255) NOT NULL,
    city VARCHAR(50) NOT NULL,
    region VARCHAR(50),
    postal_code VARCHAR(20),
    country VARCHAR(50) NOT NULL,
    phone VARCHAR(30) NOT NULL,
    fax VARCHAR(30),
    credit_limit NUMERIC(12, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(50) UNIQUE NOT NULL,
    description TEXT,
    picture BYTEA
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category_id INT REFERENCES categories(category_id),
    supplier_id INT,
    unit_price NUMERIC(10, 2) NOT NULL,
    units_in_stock INT NOT NULL DEFAULT 0,
    units_on_order INT NOT NULL DEFAULT 0,
    reorder_level INT NOT NULL DEFAULT 0,
    discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    sku VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITH TIME ZONE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    ship_via INT,
    freight NUMERIC(10, 2) DEFAULT 0.00,
    ship_name VARCHAR(100),
    ship_address VARCHAR(255),
    ship_city VARCHAR(50),
    ship_region VARCHAR(50),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(50),
    order_status VARCHAR(20) DEFAULT 'PENDING'
);

CREATE TABLE order_items (
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INT NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00,
    PRIMARY KEY (order_id, product_id)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    operation_type VARCHAR(10) NOT NULL,
    record_id INT NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    log_details TEXT
);

GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO report_user;
GRANT USAGE ON SCHEMA public TO migration_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

INSERT INTO employees (first_name, last_name, email, salary, department) VALUES 
('John', 'Doe', 'john.doe@enterprise.com', 75000.00, 'Sales'),
('Jane', 'Smith', 'jane.smith@enterprise.com', 82000.00, 'Marketing'),
('Alice', 'Johnson', 'alice.johnson@enterprise.com', 95000.00, 'Engineering'),
('Bob', 'Brown', 'bob.brown@enterprise.com', 60000.00, 'Support'),
('Charlie', 'Davis', 'charlie.davis@enterprise.com', 110000.00, 'Management');

INSERT INTO customers (company_name, contact_name, contact_title, address, city, country, phone, credit_limit) VALUES 
('Acme Corp', 'Road Runner', 'Purchasing Agent', '123 Desert Way', 'Phoenix', 'USA', '555-0100', 50000.00),
('Globex Corporation', 'Hank Scorpio', 'CEO', '789 Volcanic Lair', 'Cypress', 'USA', '555-0200', 100000.00),
('Stark Industries', 'Pepper Potts', 'Operations Director', '10880 Malibu Point', 'Malibu', 'USA', '555-0300', 250000.00),
('Wayne Enterprises', 'Lucius Fox', 'R&D Head', '1000 Mountain Drive', 'Gotham', 'USA', '555-0400', 300000.00),
('Initech', 'Bill Lumbergh', 'Vice President', '4120 Freemont Ave', 'Austin', 'USA', '555-0500', 20000.00);

INSERT INTO categories (category_name, description) VALUES 
('Electronics', 'Devices, gadgets, and electronic components'),
('Hardware', 'Tools, fasteners, and industrial hardware'),
('Software', 'Licenses, applications, and digital services'),
('Office Supplies', 'Paper, pens, desks, and chairs'),
('Safety Equipment', 'PPE, helmets, harnesses, and alarms');

INSERT INTO products (product_name, category_id, supplier_id, unit_price, units_in_stock, units_on_order, reorder_level, sku) VALUES 
('Quantum Laptop', 1, 101, 1200.50, 45, 10, 5, 'EL-LAP-001'),
('Industrial Drill', 2, 102, 350.00, 120, 25, 15, 'HW-DRL-002'),
('Enterprise OS License', 3, 103, 500.00, 500, 0, 50, 'SW-OS-003'),
('Ergonomic Chair', 4, 104, 220.75, 30, 5, 8, 'OF-CHR-004'),
('Kevlar Safety Vest', 5, 105, 150.00, 85, 15, 10, 'SF-VST-005');

INSERT INTO orders (customer_id, employee_id, freight, ship_name, ship_address, ship_city, ship_country, order_status) VALUES 
(1, 1, 45.50, 'Acme Corp', '123 Desert Way', 'Phoenix', 'USA', 'COMPLETED'),
(2, 2, 120.00, 'Globex Corporation', '789 Volcanic Lair', 'Cypress', 'USA', 'PROCESSING'),
(3, 3, 15.25, 'Stark Industries', '10880 Malibu Point', 'Malibu', 'USA', 'SHIPPED'),
(4, 4, 200.00, 'Wayne Enterprises', '1000 Mountain Drive', 'Gotham', 'USA', 'PENDING'),
(5, 5, 10.00, 'Initech', '4120 Freemont Ave', 'Austin', 'USA', 'CANCELLED');

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount) VALUES 
(1, 1, 1200.50, 2, 0.05),
(1, 2, 350.00, 1, 0.00),
(2, 3, 500.00, 10, 0.10),
(3, 4, 220.75, 4, 0.00),
(4, 5, 150.00, 5, 0.15),
(5, 1, 1200.50, 1, 0.00);

INSERT INTO audit_logs (table_name, operation_type, record_id, log_details) VALUES 
('employees', 'INSERT', 1, 'Initial seed of employee John Doe'),
('employees', 'INSERT', 2, 'Initial seed of employee Jane Smith'),
('customers', 'INSERT', 1, 'Initial seed of customer Acme Corp'),
('products', 'INSERT', 1, 'Initial seed of product Quantum Laptop'),
('orders', 'INSERT', 1, 'Initial seed of order 1')