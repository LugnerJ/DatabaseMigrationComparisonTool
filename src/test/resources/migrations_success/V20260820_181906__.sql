DROP USER IF EXISTS migration_admin;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
DROP USER IF EXISTS data_analyst;
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
DROP USER IF EXISTS app_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS inventory CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100) NOT NULL,
    budget NUMERIC(12, 2) CHECK (budget >= 0.00),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(10, 2) CHECK (salary > 0.00),
    is_active BOOLEAN DEFAULT TRUE,
    metadata JSON DEFAULT '{}'::json
);
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    parent_category_id INT REFERENCES categories(category_id)
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    sku VARCHAR(64) UNIQUE NOT NULL,
    name VARCHAR(150) NOT NULL,
    price NUMERIC(10, 2) CHECK (price >= 0.00),
    weight_kg NUMERIC(6, 2),
    is_discontinued BOOLEAN DEFAULT FALSE,
    attributes JSON DEFAULT '{}'::json
);
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(150),
    contact_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone VARCHAR(30),
    address_line VARCHAR(200),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100) NOT NULL,
    registration_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITHOUT TIME ZONE,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    status VARCHAR(50) DEFAULT 'Pending',
    total_amount NUMERIC(12, 2) DEFAULT 0.00
);
CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INT CHECK (quantity > 0),
    discount NUMERIC(4, 2) DEFAULT 0.00
);
CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products(product_id),
    warehouse_code VARCHAR(20) NOT NULL,
    stock_level INT NOT NULL CHECK (stock_level >= 0),
    reorder_threshold INT NOT NULL,
    last_restocked TIMESTAMP WITHOUT TIME ZONE
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INT NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values JSON DEFAULT '{}'::json,
    new_values JSON DEFAULT '{}'::json
);
INSERT INTO departments (name, location, budget) VALUES 
('Executive', 'New York', 2500000.00),
('Engineering', 'San Francisco', 5000000.00),
('Sales', 'Chicago', 3000000.00),
('Human Resources', 'New York', 1000000.00),
('Marketing', 'Austin', 1500000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, metadata) VALUES 
(1, 'Alice', 'Smith', 'alice.smith@enterprise.com', '2015-06-01', 150000.00, '{"level": "executive", "remote": false}'::json),
(2, 'Bob', 'Johnson', 'bob.johnson@enterprise.com', '2017-03-15', 120000.00, '{"level": "senior", "remote": true}'::json),
(3, 'Charlie', 'Brown', 'charlie.brown@enterprise.com', '2019-08-20', 95000.00, '{"level": "mid", "remote": false}'::json),
(4, 'Diana', 'Prince', 'diana.prince@enterprise.com', '2020-01-10', 90000.00, '{"level": "mid", "remote": true}'::json),
(5, 'Ethan', 'Hunt', 'ethan.hunt@enterprise.com', '2021-11-05', 110000.00, '{"level": "senior", "remote": false}'::json);
INSERT INTO categories (name, description, parent_category_id) VALUES 
('Electronics', 'Devices, gadgets, and components', NULL),
('Computers', 'Laptops, desktops, and servers', 1),
('Peripherals', 'Keyboards, mice, and monitors', 1),
('Office Supplies', 'Paper, pens, and desk organization', NULL),
('Furniture', 'Desks, chairs, and storage', NULL);
INSERT INTO products (category_id, sku, name, price, weight_kg, attributes) VALUES 
(2, 'SKU-COMP-001', 'Enterprise Blade Server 64GB', 3500.00, 14.50, '{"brand": "Dell", "warranty_years": 3}'::json),
(2, 'SKU-COMP-002', 'Developer Workstation 32GB', 1800.00, 8.20, '{"brand": "Apple", "warranty_years": 1}'::json),
(3, 'SKU-PER-001', 'Ergonomic Wireless Keyboard', 120.00, 0.95, '{"brand": "Logitech", "wireless": true}'::json),
(4, 'SKU-OFF-001', 'A4 Premium Copy Paper 500 sheets', 8.50, 2.50, '{"recycled": true, "gsm": 80}'::json),
(5, 'SKU-FUR-001', 'Adjustable Standing Desk', 650.00, 32.00, '{"material": "bamboo", "electric": true}'::json);
INSERT INTO customers (company_name, contact_name, email, phone, address_line, city, postal_code, country) VALUES 
('Acme Corp', 'John Doe', 'john.doe@acmecorp.com', '+1-555-0199', '123 Industrial Way', 'Metropolis', '10001', 'USA'),
('Globex Corporation', 'Jane Roe', 'jroe@globex.net', '+1-555-0142', '456 Tech Park', 'Silicon Valley', '94025', 'USA'),
('Initech', 'Peter Gibbons', 'pgibbons@initech.com', '+1-555-0177', '786 Meadow View', 'Austin', '78701', 'USA'),
('Umbrella Corp', 'Albert Wesker', 'awesker@umbrella.org', '+1-555-0113', '10 Raccoon City Lane', 'Raccoon City', '60601', 'USA'),
('Stark Industries', 'Pepper Potts', 'ppotts@stark.com', '+1-555-0188', '10880 Malibu Point', 'Malibu', '90265', 'USA');
INSERT INTO orders (customer_id, employee_id, required_date, status, total_amount) VALUES 
(1, 3, '2023-12-31', 'Completed', 3620.00),
(2, 3, '2024-01-15', 'Processing', 1800.00),
(3, 3, '2024-02-01', 'Pending', 658.50),
(4, 3, '2024-02-10', 'Shipped', 3500.00),
(5, 3, '2024-02-28', 'Pending', 650.00);
INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount) VALUES 
(1, 1, 3500.00, 1, 0.00),
(1, 3, 120.00, 1, 0.00),
(2, 2, 1800.00, 1, 0.00),
(3, 3, 120.00, 1, 0.00),
(3, 4, 8.50, 2, 0.00),
(4, 1, 3500.00, 1, 0.00),
(5, 5, 650.00, 1, 0.00);
INSERT INTO inventory (product_id, warehouse_code, stock_level, reorder_threshold, last_restocked) VALUES 
(1, 'WH-EAST', 15, 5, '2023-11-01 10:00:00'),
(2, 'WH-WEST', 40, 10, '2023-11-05 14:30:00'),
(3, 'WH-EAST', 150, 30, '2023-10-15 09:15:00'),
(4, 'WH-CENTRAL', 1000, 200, '2023-12-01 08:00:00'),
(5, 'WH-WEST', 8, 3, '2023-09-20 11:45:00');
INSERT INTO audit_logs (table_name, operation_type, record_id, old_values, new_values) VALUES 
('products', 'INSERT', 1, '{}'::json, '{"sku": "SKU-COMP-001", "name": "Enterprise Blade Server 64GB"}'::json),
('products', 'INSERT', 2, '{}'::json, '{"sku": "SKU-COMP-002", "name": "Developer Workstation 32GB"}'::json),
('orders', 'INSERT', 1, '{}'::json, '{"order_id": 1, "status": "Completed"}'::json),
('orders', 'INSERT', 2, '{}'::json, '{"order_id": 2, "status": "Processing"}'::json);
GRANT USAGE ON SCHEMA public TO data_analyst;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
SELECT 1