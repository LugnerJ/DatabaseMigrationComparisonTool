DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS inventory CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS inventory_manager;
DROP USER IF EXISTS report_analyst;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER inventory_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    sku VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0.00),
    weight_grams INT CHECK (weight_grams > 0),
    is_active BOOLEAN DEFAULT TRUE,
    metadata JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products(product_id),
    warehouse_code VARCHAR(20) NOT NULL,
    stock_quantity INT NOT NULL CHECK (stock_quantity >= 0),
    reorder_threshold INT NOT NULL CHECK (reorder_threshold >= 0),
    last_restock_date TIMESTAMP WITH TIME ZONE,
    CONSTRAINT unique_product_warehouse UNIQUE (product_id, warehouse_code)
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(30),
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    preferences JSON
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    manager_id INT REFERENCES employees(employee_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    department VARCHAR(50) NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) CHECK (salary > 0.00)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    order_status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    total_amount NUMERIC(14, 2) NOT NULL CHECK (total_amount >= 0.00),
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    placed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0.00),
    discount_applied NUMERIC(5, 2) DEFAULT 0.00 CHECK (discount_applied >= 0.00)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INT NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    additional_info JSON
);

GRANT CONNECT ON DATABASE postgres TO migration_admin;
GRANT CONNECT ON DATABASE postgres TO inventory_manager;
GRANT CONNECT ON DATABASE postgres TO report_analyst;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT, INSERT, UPDATE ON inventory, products TO inventory_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO inventory_manager;

GRANT SELECT ON categories, products, inventory, customers, orders, order_items TO report_analyst;

REVOKE INSERT, UPDATE, DELETE ON customers FROM report_analyst;
REVOKE INSERT, UPDATE, DELETE ON orders FROM report_analyst;
REVOKE INSERT, UPDATE, DELETE ON order_items FROM report_analyst;

INSERT INTO categories (category_name, description) VALUES 
('Electronics', 'Devices, gadgets, and electronic components for everyday use and industrial application.'),
('Apparel', 'Clothing, footwear, and accessories ranging from casual wear to formal attire.'),
('Home & Garden', 'Furniture, tools, and decorative items to improve residential living spaces.');

INSERT INTO products (category_id, sku, product_name, unit_price, weight_grams, metadata) VALUES 
(1, 'ELEC-WIFI-001', 'Wireless Enterprise Router', 149.99, 450, '{"voltage": 12, "ports": 4}'),
(1, 'ELEC-CBL-002', 'High-Speed HDMI Cable 2m', 19.99, 120, '{"version": "2.1", "gold_plated": true}'),
(2, 'APPR-JCKT-101', 'Waterproof Mountain Jacket', 89.50, 750, '{"sizes": ["S", "M", "L", "XL"], "waterproof_rating": "10000mm"}'),
(3, 'HOME-LAMP-501', 'LED Desk Lamp with USB Port', 34.95, 600, '{"lumens": 800, "dimmable": true}');

INSERT INTO inventory (product_id, warehouse_code, stock_quantity, reorder_threshold, last_restock_date) VALUES 
(1, 'WH-NORTH', 150, 20, CURRENT_TIMESTAMP),
(2, 'WH-NORTH', 500, 50, CURRENT_TIMESTAMP),
(3, 'WH-SOUTH', 85, 15, CURRENT_TIMESTAMP),
(4, 'WH-EAST', 200, 30, CURRENT_TIMESTAMP);

INSERT INTO customers (first_name, last_name, email, phone_number, preferences) VALUES 
('Alice', 'Smith', 'alice.smith@example.com', '+1-555-0101', '{"newsletter": true, "theme": "dark"}'),
('Bob', 'Johnson', 'bob.johnson@example.com', '+1-555-0202', '{"newsletter": false, "theme": "light"}'),
('Charlie', 'Brown', 'charlie.brown@example.com', '+1-555-0303', '{"newsletter": true, "theme": "auto"}');

INSERT INTO employees (manager_id, first_name, last_name, department, hire_date, salary) VALUES 
(NULL, 'Diana', 'Prince', 'Executive', '2018-03-15', 125000.00),
(1, 'Evan', 'Wright', 'Sales', '2020-07-01', 75000.00),
(1, 'Fiona', 'Gallagher', 'Logistics', '2021-01-10', 68000.00);

INSERT INTO orders (customer_id, employee_id, order_status, total_amount, shipping_address, billing_address, fulfilled_at) VALUES 
(1, 2, 'COMPLETED', 169.98, '123 Maple St, Springfield, IL', '123 Maple St, Springfield, IL', CURRENT_TIMESTAMP),
(2, 2, 'PROCESSING', 89.50, '456 Oak Ave, Shelbyville, IL', '456 Oak Ave, Shelbyville, IL', NULL),
(3, 3, 'PENDING', 34.95, '789 Pine Rd, Capital City, IL', '789 Pine Rd, Capital City, IL', NULL);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied) VALUES 
(1, 1, 1, 149.99, 0.00),
(1, 2, 1, 19.99, 0.00),
(2, 3, 1, 89.50, 0.00),
(3, 4, 1, 34.95, 0.00);

INSERT INTO audit_logs (table_name, operation_type, record_id, additional_info) VALUES 
('categories', 'INSERT', 1, '{"status": "success"}'),
('products', 'INSERT', 1, '{"status": "success"}'),
('orders', 'INSERT', 1, '{"status": "success"}');