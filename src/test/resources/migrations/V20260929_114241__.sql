DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP ROLE IF EXISTS migration_readonly_user;
DROP ROLE IF EXISTS migration_readwrite_user;
DROP ROLE IF EXISTS migration_admin_user;

CREATE ROLE migration_readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_readwrite_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL UNIQUE,
    budget NUMERIC(15,2) NOT NULL DEFAULT 50000.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    description TEXT DEFAULT 'Default department description assigned during migration initialization phase'
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    salary NUMERIC(12,2) NOT NULL DEFAULT 30000.00,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    performance_score NUMERIC(3,2) DEFAULT 3.00,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    metadata JSONB DEFAULT '{}'::jsonb
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(200) NOT NULL,
    contact_first_name VARCHAR(100) NOT NULL,
    contact_last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(50) NOT NULL,
    loyalty_points INTEGER NOT NULL DEFAULT 0,
    account_balance NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    parent_category_id INT REFERENCES categories(category_id),
    description TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    product_name VARCHAR(200) NOT NULL,
    sku VARCHAR(100) NOT NULL UNIQUE,
    price NUMERIC(12,2) NOT NULL DEFAULT 9.99,
    cost_price NUMERIC(12,2) NOT NULL DEFAULT 5.00,
    reorder_level INTEGER NOT NULL DEFAULT 10,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    attributes JSONB DEFAULT '{}'::jsonb
);

CREATE TABLE warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    warehouse_name VARCHAR(150) NOT NULL UNIQUE,
    location_address VARCHAR(255) NOT NULL,
    capacity_cubic_meters NUMERIC(10,2) NOT NULL DEFAULT 1000.00,
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INT NOT NULL REFERENCES products(product_id),
    warehouse_id INT NOT NULL REFERENCES warehouses(warehouse_id),
    quantity_on_hand INTEGER NOT NULL DEFAULT 0,
    quantity_reserved INTEGER NOT NULL DEFAULT 0,
    last_stock_take TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT unique_product_warehouse UNIQUE (product_id, warehouse_id)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(customer_id),
    emp_id INT REFERENCES employees(emp_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITH TIME ZONE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    shipping_fee NUMERIC(10,2) NOT NULL DEFAULT 0.00,
    shipping_address VARCHAR(255) NOT NULL,
    order_status VARCHAR(50) NOT NULL DEFAULT 'Pending',
    payment_status VARCHAR(50) NOT NULL DEFAULT 'Unpaid',
    total_amount NUMERIC(15,2) NOT NULL DEFAULT 0.00
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL REFERENCES orders(order_id),
    product_id INT NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price NUMERIC(12,2) NOT NULL,
    discount_percentage NUMERIC(5,2) NOT NULL DEFAULT 0.00,
    CONSTRAINT unique_order_product UNIQUE (order_id, product_id)
);

ALTER TABLE customers ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100) DEFAULT '';
ALTER TABLE orders ADD COLUMN tracking_number VARCHAR(100);

INSERT INTO departments (dept_name, budget, description) VALUES
('Administration', 150000.00, 'Central administration and executive decisions unit'),
('Human Resources', 80000.00, 'Employee management, recruitment, and organizational culture'),
('Sales', 250000.00, 'Direct and indirect business-to-business and business-to-consumer sales team'),
('Logistics', 180000.00, 'Warehouse, inventory management, and transport solutions'),
('Procurement', 120000.00, 'Supplier management, stock acquisition, and price negotiations');

INSERT INTO employees (dept_id, first_name, last_name, email, salary, performance_score) VALUES
((SELECT dept_id FROM departments WHERE dept_name = 'Administration'), 'Alice', 'Smith', 'alice.smith@enterprise.com', 95000.00, 4.85),
((SELECT dept_id FROM departments WHERE dept_name = 'Sales'), 'Bob', 'Jones', 'bob.jones@enterprise.com', 55000.00, 4.20),
((SELECT dept_id FROM departments WHERE dept_name = 'Logistics'), 'Charlie', 'Brown', 'charlie.brown@enterprise.com', 48000.00, 3.90),
((SELECT dept_id FROM departments WHERE dept_name = 'Procurement'), 'Diana', 'Prince', 'diana.prince@enterprise.com', 62000.00, 4.50);

INSERT INTO customers (company_name, contact_first_name, contact_last_name, email, phone, loyalty_points, account_balance) VALUES
('Acme Corporation', 'John', 'Doe', 'john.doe@acme.com', '+1-555-0199', 150, 0.00),
('Global Industries', 'Jane', 'Miller', 'jane.miller@globalind.com', '+1-555-0122', 420, -1500.50),
('Local Retailers LLC', 'Robert', 'Taylor', 'robert.t@localretail.com', '+1-555-0145', 50, 250.00);

INSERT INTO categories (category_name, description) VALUES
('Electronics', 'Devices, gadgets, hardware, and electronic accessories'),
('Office Supplies', 'Paper, pens, organizational files, and daily office use materials'),
('Furniture', 'Desks, chairs, filing cabinets, and ergonomic workplace setup items');

INSERT INTO categories (category_name, parent_category_id, description) VALUES
('Laptops & Computers', (SELECT category_id FROM categories WHERE category_name = 'Electronics'), 'Portable and desktop personal computer systems'),
('Keyboards & Mice', (SELECT category_id FROM categories WHERE category_name = 'Electronics'), 'Input peripherals and ergonomic pointing devices');

INSERT INTO products (category_id, product_name, sku, price, cost_price, reorder_level, attributes) VALUES
((SELECT category_id FROM categories WHERE category_name = 'Laptops & Computers'), 'ProBook Elite 15', 'LAP-PB-E15', 1299.99, 850.00, 5, '{"ram": "16GB", "storage": "512GB SSD", "os": "Windows 11 Pro"}'::jsonb),
((SELECT category_id FROM categories WHERE category_name = 'Keyboards & Mice'), 'ErgoMulti Wireless Keyboard', 'KEY-EM-WL', 89.99, 45.00, 15, '{"connection": "Bluetooth & USB", "backlight": "RGB"}'::jsonb),
((SELECT category_id FROM categories WHERE category_name = 'Office Supplies'), 'Heavy Duty Stapler', 'STP-HD-01', 19.99, 8.50, 30, '{"capacity": "50 sheets"}'::jsonb),
((SELECT category_id FROM categories WHERE category_name = 'Furniture'), 'Ergonomic Mesh Task Chair', 'CHR-ER-MS', 249.99, 130.00, 8, '{"max_weight": "150kg", "lumbar_support": true}'::jsonb);

INSERT INTO warehouses (warehouse_name, location_address, capacity_cubic_meters) VALUES
('Central Distribution Center', '100 Logistics Blvd, Industrial Zone', 50000.00),
('East Coast Fulfillment', '450 Atlantic Ave, Port City', 25000.00);

INSERT INTO inventory (product_id, warehouse_id, quantity_on_hand, quantity_reserved) VALUES
((SELECT product_id FROM products WHERE sku = 'LAP-PB-E15'), (SELECT warehouse_id FROM warehouses WHERE warehouse_name = 'Central Distribution Center'), 50, 5),
((SELECT product_id FROM products WHERE sku = 'LAP-PB-E15'), (SELECT warehouse_id FROM warehouses WHERE warehouse_name = 'East Coast Fulfillment'), 20, 2),
((SELECT product_id FROM products WHERE sku = 'KEY-EM-WL'), (SELECT warehouse_id FROM warehouses WHERE warehouse_name = 'Central Distribution Center'), 120, 10),
((SELECT product_id FROM products WHERE sku = 'STP-HD-01'), (SELECT warehouse_id FROM warehouses WHERE warehouse_name = 'Central Distribution Center'), 300, 0),
((SELECT product_id FROM products WHERE sku = 'CHR-ER-MS'), (SELECT warehouse_id FROM warehouses WHERE warehouse_name = 'East Coast Fulfillment'), 45, 12);

INSERT INTO orders (customer_id, emp_id, shipping_fee, shipping_address, order_status, payment_status) VALUES
((SELECT customer_id FROM customers WHERE company_name = 'Acme Corporation'), (SELECT emp_id FROM employees WHERE last_name = 'Jones'), 15.00, '123 Tech Lane, Silicon Valley', 'Processing', 'Paid');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_percentage) VALUES
((SELECT order_id FROM orders WHERE customer_id = (SELECT customer_id FROM customers WHERE company_name = 'Acme Corporation') LIMIT 1), (SELECT product_id FROM products WHERE sku = 'LAP-PB-E15'), 2, 1299.99, 5.00),
((SELECT order_id FROM orders WHERE customer_id = (SELECT customer_id FROM customers WHERE company_name = 'Acme Corporation') LIMIT 1), (SELECT product_id FROM products WHERE sku = 'KEY-EM-WL'), 2, 89.99, 0.00);

UPDATE orders o
SET total_amount = COALESCE(
    (
        SELECT SUM((oi.quantity * oi.unit_price) * (1.00 - (oi.discount_percentage / 100.00)))
        FROM order_items oi
        WHERE oi.order_id = o.order_id
    ), 0.00) + o.shipping_fee
WHERE o.total_amount = 0.00;

GRANT USAGE ON SCHEMA public TO migration_readonly_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_readonly_user;

GRANT USAGE ON SCHEMA public TO migration_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_readwrite_user;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_readwrite_user;

GRANT ALL PRIVILEGES ON SCHEMA public TO migration_admin_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin_user;