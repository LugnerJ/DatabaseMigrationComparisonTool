DROP DATABASE IF EXISTS enterprise_db;

CREATE DATABASE enterprise_db;

DROP ROLE IF EXISTS db_admin_user;

CREATE ROLE db_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_user;

CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS readonly_user;

CREATE ROLE readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;

DROP TABLE IF EXISTS inventory CASCADE;

DROP TABLE IF EXISTS order_items CASCADE;

DROP TABLE IF EXISTS orders CASCADE;

DROP TABLE IF EXISTS products CASCADE;

DROP TABLE IF EXISTS customers CASCADE;

DROP TABLE IF EXISTS employees CASCADE;

DROP TABLE IF EXISTS departments CASCADE;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(10, 2) NOT NULL,
    manager_id INT REFERENCES employees(employee_id),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(150),
    contact_name VARCHAR(100) NOT NULL,
    contact_email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(30),
    credit_limit NUMERIC(10, 2) DEFAULT 1000.00,
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    weight_kg NUMERIC(6, 2),
    is_discontinued BOOLEAN DEFAULT FALSE,
    description TEXT
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITH TIME ZONE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(30) DEFAULT 'Pending',
    shipping_address TEXT NOT NULL,
    total_amount NUMERIC(12, 2) DEFAULT 0.00
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products(product_id) UNIQUE,
    quantity_on_hand INT NOT NULL DEFAULT 0,
    reorder_level INT NOT NULL DEFAULT 10,
    warehouse_location VARCHAR(50) NOT NULL
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    operation VARCHAR(20) NOT NULL,
    record_id INT NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

INSERT INTO departments (department_name, location, budget) VALUES
('Executive', 'New York', 5000000.00),
('Sales', 'Chicago', 2000000.00),
('Engineering', 'San Francisco', 8000000.00),
('Human Resources', 'New York', 1000000.00),
('Logistics', 'Chicago', 1500000.00);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, manager_id) VALUES
(1, 'Alice', 'Smith', 'alice.smith@enterprise.com', '2015-06-01', 150000.00, NULL),
(2, 'Bob', 'Johnson', 'bob.johnson@enterprise.com', '2017-03-15', 85000.00, 1),
(3, 'Charlie', 'Brown', 'charlie.brown@enterprise.com', '2018-09-10', 120000.00, 1),
(4, 'Diana', 'Prince', 'diana.prince@enterprise.com', '2019-01-20', 75000.00, 1),
(5, 'Evan', 'Wright', 'evan.wright@enterprise.com', '2020-05-11', 65000.00, 2);

INSERT INTO customers (company_name, contact_name, contact_email, phone, credit_limit) VALUES
('Acme Corp', 'Road Runner', 'runner@acme.com', '555-0100', 5000.00),
('Globex Inc', 'Hank Scorpio', 'hank@globex.com', '555-0200', 10000.00),
('Initech', 'Bill Lumbergh', 'bill@initech.com', '555-0300', 2500.00),
('Umbrella Corp', 'Albert Wesker', 'wesker@umbrella.com', '555-0400', 20000.00),
('Stark Industries', 'Pepper Potts', 'pepper@stark.com', '555-0500', 50000.00);

INSERT INTO products (product_name, sku, unit_price, weight_kg, description) VALUES
('Anvil', 'ANV-001', 99.99, 25.50, 'Heavy steel anvil'),
('Dehydrated Boulder', 'BOU-002', 19.99, 0.50, 'Just add water'),
('Rocket Launcher', 'RCK-003', 1250.00, 15.00, 'Handle with extreme care'),
('Laser Pointer', 'LSR-004', 49.99, 0.10, 'High power feline distraction'),
('Jet Propelled Skates', 'SKS-005', 299.99, 5.20, 'Fast commuting device');

INSERT INTO inventory (product_id, quantity_on_hand, reorder_level, warehouse_location) VALUES
(1, 45, 10, 'WH-A1'),
(2, 200, 50, 'WH-A2'),
(3, 5, 2, 'WH-B1'),
(4, 150, 30, 'WH-B2'),
(5, 12, 5, 'WH-C1');

INSERT INTO orders (customer_id, employee_id, shipping_address, status, total_amount) VALUES
(1, 2, '123 Desert Way, Nevada', 'Shipped', 1349.98),
(2, 2, '742 Evergreen Terrace, Springfield', 'Processing', 39.98),
(3, 4, '404 Error Lane, Austin', 'Pending', 1250.00),
(4, 5, '666 Hive Street, Raccoon City', 'Delivered', 299.99),
(5, 3, '10880 Malibu Point, Malibu', 'Shipped', 149.98);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount) VALUES
(1, 1, 1, 99.99, 0.00),
(1, 3, 1, 1250.00, 0.00),
(2, 2, 2, 19.99, 0.00),
(3, 3, 1, 1250.00, 0.05),
(4, 5, 1, 299.99, 0.10),
(5, 4, 3, 49.99, 0.00);

GRANT CONNECT ON DATABASE enterprise_db TO db_admin_user;

GRANT CONNECT ON DATABASE enterprise_db TO app_user;

GRANT CONNECT ON DATABASE enterprise_db TO readonly_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO db_admin_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO readonly_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO db_admin_user