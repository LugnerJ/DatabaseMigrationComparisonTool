DROP USER IF EXISTS migration_admin;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
DROP USER IF EXISTS data_analyst;
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    loyalty_points INTEGER DEFAULT 0,
    account_status VARCHAR(20) DEFAULT 'ACTIVE',
    metadata JSON
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    product_name VARCHAR(150) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    is_discontinued BOOLEAN DEFAULT FALSE,
    specs JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id) ON DELETE CASCADE,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    order_status VARCHAR(30) DEFAULT 'PENDING',
    total_amount NUMERIC(14, 2) NOT NULL,
    discount_applied NUMERIC(10, 2) DEFAULT 0.00,
    tax_amount NUMERIC(10, 2) DEFAULT 0.00,
    carrier_info JSON
);
CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount NUMERIC(10, 2) DEFAULT 0.00
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(20) NOT NULL,
    record_id INTEGER NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values JSON,
    new_values JSON
);
INSERT INTO categories (category_name, description, created_at, updated_at) 
VALUES 
('Electronics', 'Devices, gadgets, and electronic components for everyday use and industry.', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('Apparel', 'Clothing, footwear, and fashion accessories for all seasons.', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('Home & Garden', 'Furniture, tools, and decorative items to enhance living spaces.', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO customers (first_name, last_name, email, phone_number, registration_date, loyalty_points, account_status, metadata)
VALUES
('Alice', 'Smith', 'alice.smith@example.com', '555-0101', CURRENT_TIMESTAMP, 150, 'ACTIVE', '{"tier": "gold", "preferences": {"newsletter": true}}'),
('Bob', 'Johnson', 'bob.johnson@example.com', '555-0102', CURRENT_TIMESTAMP, 45, 'ACTIVE', '{"tier": "silver", "preferences": {"newsletter": false}}'),
('Charlie', 'Brown', 'charlie.brown@example.com', '555-0103', CURRENT_TIMESTAMP, 300, 'VIP', '{"tier": "platinum", "preferences": {"newsletter": true}}');
INSERT INTO products (category_id, product_name, sku, unit_price, stock_quantity, is_discontinued, specs, created_at)
VALUES
(1, 'Wireless Ergonomic Mouse', 'ELE-MOU-001', 49.99, 150, FALSE, '{"color": "black", "dpi": 4000, "wireless": true}', CURRENT_TIMESTAMP),
(1, 'Mechanical Gaming Keyboard', 'ELE-KEY-002', 129.99, 85, FALSE, '{"switches": "brown", "backlit": "RGB", "layout": "TKL"}', CURRENT_TIMESTAMP),
(2, 'Classic Cotton T-Shirt', 'APP-TSH-001', 19.99, 500, FALSE, '{"sizes": ["S", "M", "L", "XL"], "material": "100% cotton"}', CURRENT_TIMESTAMP),
(3, 'Stainless Steel Water Bottle', 'HOM-BOT-001', 24.99, 200, FALSE, '{"capacity_ml": 750, "insulated": true}', CURRENT_TIMESTAMP);
INSERT INTO orders (customer_id, order_date, shipping_address, billing_address, order_status, total_amount, discount_applied, tax_amount, carrier_info)
VALUES
(1, CURRENT_TIMESTAMP, '123 Maple Street, Cityville', '123 Maple Street, Cityville', 'COMPLETED', 179.98, 10.00, 12.59, '{"carrier": "FedEx", "tracking": "FX123456789"}'),
(2, CURRENT_TIMESTAMP, '456 Oak Avenue, Townsburg', '456 Oak Avenue, Townsburg', 'PROCESSING', 44.98, 0.00, 3.15, '{"carrier": "UPS", "tracking": "UP987654321"}'),
(3, CURRENT_TIMESTAMP, '789 Pine Road, Villager', '789 Pine Road, Villager', 'SHIPPED', 129.99, 15.00, 8.05, '{"carrier": "DHL", "tracking": "DH555444333"}');
INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount)
VALUES
(1, 1, 1, 49.99, 0.00),
(1, 2, 1, 129.99, 10.00),
(2, 3, 1, 19.99, 0.00),
(2, 4, 1, 24.99, 0.00),
(3, 2, 1, 129.99, 15.00);
INSERT INTO audit_logs (table_name, operation, record_id, performed_by, old_values, new_values)
VALUES
('customers', 'INSERT', 1, 'migration_admin', NULL, '{"customer_id": 1, "email": "alice.smith@example.com"}'),
('customers', 'INSERT', 2, 'migration_admin', NULL, '{"customer_id": 2, "email": "bob.johnson@example.com"}'),
('products', 'INSERT', 1, 'migration_admin', NULL, '{"product_id": 1, "sku": "ELE-MOU-001"}');
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM PUBLIC;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;
ALTER TABLE customers ADD COLUMN internal_notes TEXT;
ALTER TABLE products ADD COLUMN weight_grams NUMERIC(8, 2) DEFAULT 0.00;
ALTER TABLE orders ADD COLUMN fulfillment_center VARCHAR(50) DEFAULT 'PRIMARY_WH';
UPDATE customers SET internal_notes = 'High priority client with great engagement.' WHERE customer_id = 1;
UPDATE customers SET internal_notes = 'Standard retail client.' WHERE customer_id = 2;
UPDATE customers SET internal_notes = 'Frequent bulk buyer.' WHERE customer_id = 3;
UPDATE products SET weight_grams = 125.50 WHERE product_id = 1;
UPDATE products SET weight_grams = 950.00 WHERE product_id = 2;
UPDATE products SET weight_grams = 180.00 WHERE product_id = 3;
UPDATE products SET weight_grams = 350.25 WHERE product_id = 4;
SELECT c.category_name, COUNT(p.product_id) AS total_products, AVG(p.unit_price) AS average_price 
FROM categories c 
LEFT JOIN products p ON c.category_id = p.category_id 
GROUP BY c.category_name;
SELECT cu.first_name, cu.last_name, SUM(o.total_amount) AS total_spent 
FROM customers cu 
JOIN orders o ON cu.customer_id = o.customer_id 
GROUP BY cu.first_name, cu.last_name 
ORDER BY total_spent DESC