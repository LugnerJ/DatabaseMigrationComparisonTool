DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS data_analyst;
DROP USER IF EXISTS app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS shipments CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS categories CASCADE;

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    registration_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    loyalty_tier VARCHAR(20) DEFAULT 'Standard',
    is_active BOOLEAN DEFAULT TRUE,
    credit_limit NUMERIC(12, 2) DEFAULT 1000.00
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    product_name VARCHAR(150) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    units_in_stock INT DEFAULT 0,
    discontinued BOOLEAN DEFAULT FALSE,
    weight_kg NUMERIC(8, 3),
    dimensions VARCHAR(50)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITHOUT TIME ZONE,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    status VARCHAR(30) DEFAULT 'Pending',
    shipping_address TEXT NOT NULL,
    shipping_city VARCHAR(50) NOT NULL,
    shipping_country VARCHAR(50) NOT NULL,
    shipping_postal_code VARCHAR(20),
    freight_charge NUMERIC(10, 2) DEFAULT 0.00
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INT NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00,
    line_total NUMERIC(12, 2)
);

CREATE TABLE shipments (
    shipment_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    carrier_name VARCHAR(50) NOT NULL,
    tracking_number VARCHAR(100) UNIQUE NOT NULL,
    dispatched_at TIMESTAMP WITHOUT TIME ZONE,
    estimated_delivery TIMESTAMP WITHOUT TIME ZONE,
    actual_delivery TIMESTAMP WITHOUT TIME ZONE,
    delivery_status VARCHAR(30) DEFAULT 'In Transit'
);

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    operation_type VARCHAR(10) NOT NULL,
    record_id INT NOT NULL,
    performed_by VARCHAR(50) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE shipments TO app_user;
GRANT SELECT, INSERT ON TABLE audit_log TO app_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

INSERT INTO categories (category_name, description) VALUES 
('Electronics', 'Devices, gadgets, and electronic components'),
('Books', 'Physical and educational literature'),
('Apparel', 'Clothing and fashion accessories'),
('Home & Garden', 'Furniture, tools, and gardening supplies'),
('Sports', 'Athletic gear and outdoor recreation equipment');

INSERT INTO customers (first_name, last_name, email, phone, loyalty_tier, credit_limit) VALUES 
('Alice', 'Smith', 'alice.smith@example.com', '555-0101', 'Gold', 5000.00),
('Bob', 'Johnson', 'bob.johnson@example.com', '555-0202', 'Silver', 2500.00),
('Charlie', 'Brown', 'charlie.brown@example.com', '555-0303', 'Standard', 1000.00),
('Diana', 'Prince', 'diana.prince@example.com', '555-0404', 'Platinum', 10000.00),
('Ethan', 'Hunt', 'ethan.hunt@example.com', '555-0505', 'Gold', 7500.00);

INSERT INTO products (category_id, product_name, sku, unit_price, units_in_stock, weight_kg, dimensions) VALUES 
(1, 'Smartphone X', 'ELEC-SPSX-001', 799.99, 150, 0.180, '15x7x0.8 cm'),
(1, 'Wireless Earbuds', 'ELEC-WEAR-002', 129.99, 300, 0.050, '5x5x3 cm'),
(2, 'PostgreSQL Database Internals', 'BOOK-PGDB-001', 59.99, 75, 0.850, '24x19x4 cm'),
(2, 'Advanced SQL Querying', 'BOOK-ASQL-002', 49.99, 120, 0.650, '23x17x3 cm'),
(3, 'Running Shoes Pro', 'APPR-RUNS-001', 119.99, 200, 0.900, '30x20x12 cm'),
(4, 'Ergonomic Office Chair', 'HOME-CHAI-001', 249.99, 45, 14.500, '70x70x110 cm'),
(5, 'Mountain Bike 29er', 'SPRT-MTBK-001', 899.99, 15, 14.200, '140x80x20 cm');

INSERT INTO orders (customer_id, shipping_address, shipping_city, shipping_country, shipping_postal_code, freight_charge) VALUES 
(1, '123 Maple Street', 'Metropolis', 'USA', '10001', 15.00),
(2, '456 Oak Avenue', 'Gotham', 'USA', '20002', 22.50),
(3, '789 Pine Road', 'Star City', 'USA', '30003', 10.00),
(4, '321 Elm Boulevard', 'Central City', 'USA', '40004', 35.00),
(5, '654 Cedar Lane', 'Coast City', 'USA', '50005', 18.00);

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount, line_total) VALUES 
(1, 1, 799.99, 1, 0.05, (799.99 * 1) * (1.00 - 0.05)),
(1, 2, 129.99, 2, 0.00, (129.99 * 2) * (1.00 - 0.00)),
(2, 3, 59.99, 1, 0.10, (59.99 * 1) * (1.00 - 0.10)),
(2, 4, 49.99, 2, 0.00, (49.99 * 2) * (1.00 - 0.00)),
(3, 5, 119.99, 1, 0.00, (119.99 * 1) * (1.00 - 0.00)),
(4, 6, 249.99, 1, 0.15, (249.99 * 1) * (1.00 - 0.15)),
(5, 7, 899.99, 1, 0.05, (899.99 * 1) * (1.00 - 0.05));

INSERT INTO shipments (order_id, carrier_name, tracking_number, dispatched_at, estimated_delivery, delivery_status) VALUES 
(1, 'FastShip Logistics', 'TRK-99887766-1', CURRENT_TIMESTAMP - INTERVAL '2 days', CURRENT_TIMESTAMP + INTERVAL '1 days', 'In Transit'),
(2, 'Global Cargo', 'TRK-99887766-2', CURRENT_TIMESTAMP - INTERVAL '3 days', CURRENT_TIMESTAMP, 'Delivered'),
(3, 'Speedy Courier', 'TRK-99887766-3', CURRENT_TIMESTAMP - INTERVAL '1 days', CURRENT_TIMESTAMP + INTERVAL '3 days', 'Processing'),
(4, 'FastShip Logistics', 'TRK-99887766-4', CURRENT_TIMESTAMP - INTERVAL '4 days', CURRENT_TIMESTAMP - INTERVAL '1 days', 'Delivered'),
(5, 'Global Cargo', 'TRK-99887766-5', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP + INTERVAL '4 days', 'Processing');

INSERT INTO audit_log (table_name, operation_type, record_id, details) VALUES 
('categories', 'INSERT', 1, 'Initial seed data for categories'),
('customers', 'INSERT', 1, 'Initial seed data for customers'),
('products', 'INSERT', 1, 'Initial seed data for products'),
('orders', 'INSERT', 1, 'Initial seed data for orders'),
('shipments', 'INSERT', 1, 'Initial seed data for shipments');

SELECT c.customer_id, c.first_name, c.last_name, COUNT(o.order_id) AS total_orders
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name