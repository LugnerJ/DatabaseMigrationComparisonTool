DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS data_analyst;
DROP USER IF EXISTS app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS shipment_items;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    credit_limit NUMERIC(12, 2) DEFAULT 1000.00,
    is_active BOOLEAN DEFAULT TRUE,
    loyalty_tier VARCHAR(20) DEFAULT 'BRONZE',
    notes TEXT
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    manager_id INTEGER REFERENCES employees(employee_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    department VARCHAR(50) NOT NULL,
    is_manager BOOLEAN DEFAULT FALSE,
    performance_rating INTEGER DEFAULT 3
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INTEGER REFERENCES categories(category_id),
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    is_featured BOOLEAN DEFAULT FALSE,
    display_order INTEGER DEFAULT 0
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    product_code VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(150) NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    units_in_stock INTEGER DEFAULT 0,
    reorder_level INTEGER DEFAULT 10,
    discontinued BOOLEAN DEFAULT FALSE,
    weight_kg NUMERIC(8, 3),
    dimensions VARCHAR(50)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP,
    shipped_date TIMESTAMP,
    status VARCHAR(30) DEFAULT 'PENDING',
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    freight_charge NUMERIC(10, 2) DEFAULT 0.00,
    tax_amount NUMERIC(10, 2) DEFAULT 0.00,
    discount_total NUMERIC(10, 2) DEFAULT 0.00
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    unit_price NUMERIC(12, 2) NOT NULL,
    quantity INTEGER NOT NULL,
    discount_percentage NUMERIC(5, 2) DEFAULT 0.00,
    line_total NUMERIC(12, 2) NOT NULL
);

CREATE TABLE shipments (
    shipment_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    carrier_name VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100) UNIQUE,
    dispatched_date TIMESTAMP,
    estimated_delivery TIMESTAMP,
    actual_delivery TIMESTAMP,
    shipping_status VARCHAR(30) DEFAULT 'PREPARING'
);

CREATE TABLE shipment_items (
    shipment_item_id SERIAL PRIMARY KEY,
    shipment_id INTEGER REFERENCES shipments(shipment_id),
    order_item_id INTEGER REFERENCES order_items(order_item_id),
    quantity_shipped INTEGER NOT NULL
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INTEGER NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);

GRANT USAGE ON SCHEMA public TO data_analyst;
GRANT USAGE ON SCHEMA public TO app_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

GRANT SELECT, INSERT, UPDATE ON TABLE customers, orders, order_items, shipments, shipment_items TO app_user;
GRANT SELECT ON TABLE products, categories, employees TO app_user;

REVOKE INSERT, UPDATE, DELETE ON TABLE audit_logs FROM app_user;
REVOKE INSERT, UPDATE, DELETE ON TABLE audit_logs FROM data_analyst;

INSERT INTO categories (category_name, description, is_featured, display_order) 
VALUES ('Electronics', 'Gadgets, devices, and electronic components', TRUE, 1);

INSERT INTO categories (category_name, description, is_featured, display_order) 
VALUES ('Computers', 'Laptops, desktops, and computer peripherals', TRUE, 2);

INSERT INTO products (category_id, product_code, product_name, unit_price, units_in_stock, weight_kg)
VALUES (1, 'ELEC-001', 'Wireless Noise-Canceling Headphones', 199.99, 150, 0.350);

INSERT INTO products (category_id, product_code, product_name, unit_price, units_in_stock, weight_kg)
VALUES (2, 'COMP-001', 'Mechanical Gaming Keyboard', 89.99, 200, 1.100);

INSERT INTO customers (first_name, last_name, email, phone_number, credit_limit, loyalty_tier)
VALUES ('John', 'Doe', 'john.doe@example.com', '555-0192', 2500.00, 'SILVER');

INSERT INTO customers (first_name, last_name, email, phone_number, credit_limit, loyalty_tier)
VALUES ('Jane', 'Smith', 'jane.smith@example.com', '555-0183', 5000.00, 'GOLD');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department, is_manager)
VALUES ('Alice', 'Johnson', 'alice.johnson@example.com', '2021-06-15', 75000.00, 'Sales', TRUE);

INSERT INTO orders (customer_id, employee_id, shipping_address, billing_address, freight_charge, tax_amount)
VALUES (1, 1, '123 Main St, Cityville', '123 Main St, Cityville', 15.00, 14.00);

INSERT INTO order_items (order_id, product_id, unit_price, quantity, line_total)
VALUES (1, 1, 199.99, 1, 199.99);

INSERT INTO shipments (order_id, carrier_name, tracking_number, shipping_status)
VALUES (1, 'FastShip Logistics', 'TRK9988776655', 'DISPATCHED');

INSERT INTO shipment_items (shipment_id, order_item_id, quantity_shipped)
VALUES (1, 1, 1);

INSERT INTO audit_logs (table_name, operation_type, record_id, old_data, new_data)
VALUES ('customers', 'INSERT', 1, NULL, 'Created customer John Doe with ID 1');

INSERT INTO audit_logs (table_name, operation_type, record_id, old_data, new_data)
VALUES ('products', 'INSERT', 1, NULL, 'Created product Wireless Noise-Canceling Headphones');

SELECT COUNT(*) FROM customers;
SELECT COUNT(*) FROM products;
SELECT COUNT(*) FROM orders;
SELECT COUNT(*) FROM audit_logs