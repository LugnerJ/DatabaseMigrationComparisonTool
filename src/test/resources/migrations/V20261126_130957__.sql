DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS service_user;
CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance DECIMAL(12, 2) DEFAULT 0.00,
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20)
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE,
    product_name VARCHAR(200),
    description TEXT,
    price DECIMAL(12, 2),
    stock_quantity INT DEFAULT 0,
    category VARCHAR(50),
    supplier_name VARCHAR(100),
    reorder_level INT DEFAULT 10
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50),
    total_amount DECIMAL(12, 2),
    shipping_method VARCHAR(50),
    tracking_number VARCHAR(100),
    payment_status VARCHAR(50)
);
CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT,
    unit_price DECIMAL(12, 2),
    discount DECIMAL(5, 2)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    record_id INT,
    operation_type VARCHAR(20),
    performed_by VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
INSERT INTO customers (first_name, last_name, email, address_line_1, city, zip_code) VALUES ('John', 'Doe', 'john.doe@example.com', '123 Maple St', 'New York', '10001');
INSERT INTO customers (first_name, last_name, email, address_line_1, city, zip_code) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '456 Oak Ave', 'Los Angeles', '90001');
INSERT INTO products (sku, product_name, price, stock_quantity, category) VALUES ('APP-001', 'Smartphone', 699.99, 50, 'Electronics');
INSERT INTO products (sku, product_name, price, stock_quantity, category) VALUES ('APP-002', 'Laptop', 1299.99, 20, 'Electronics');
INSERT INTO products (sku, product_name, price, stock_quantity, category) VALUES ('OFF-001', 'Office Chair', 150.00, 100, 'Furniture');
INSERT INTO orders (customer_id, status, total_amount, shipping_method, payment_status) VALUES (1, 'PENDING', 699.99, 'Standard', 'PAID');
INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount) VALUES (1, 1, 1, 699.99, 0.00);
GRANT SELECT, INSERT, UPDATE ON customers TO service_user;
GRANT SELECT, INSERT, UPDATE ON products TO service_user;
GRANT SELECT, INSERT, UPDATE ON orders TO service_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO service_user;
GRANT SELECT ON audit_logs TO service_user;
ALTER TABLE customers ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE products ADD COLUMN brand VARCHAR(100);
ALTER TABLE orders ADD COLUMN delivery_date TIMESTAMP;
ALTER TABLE orders ADD COLUMN tax_amount DECIMAL(10, 2);
ALTER TABLE order_items ADD COLUMN return_status VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE customers ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE customers ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE products ALTER COLUMN product_name SET NOT NULL;
ALTER TABLE orders ALTER COLUMN status SET NOT NULL;
ALTER TABLE order_items ALTER COLUMN quantity SET NOT NULL;
ALTER TABLE order_items ALTER COLUMN unit_price SET NOT NULL;
INSERT INTO audit_logs (table_name, record_id, operation_type, performed_by, details) VALUES ('customers', 1, 'INSERT', 'admin', 'Created new customer John Doe');
INSERT INTO audit_logs (table_name, record_id, operation_type, performed_by, details) VALUES ('products', 1, 'INSERT', 'admin', 'Added Smartphone to inventory');
INSERT INTO audit_logs (table_name, record_id, operation_type, performed_by, details) VALUES ('orders', 1, 'INSERT', 'admin', 'Processed order for Smartphone');
INSERT INTO audit_logs (table_name, record_id, operation_type, performed_by, details) VALUES ('order_items', 1, 'INSERT', 'admin', 'Added item to order');
UPDATE products SET price = 649.99 WHERE sku = 'APP-001';
UPDATE customers SET is_active = FALSE WHERE email = 'jane.smith@example.com';
UPDATE orders SET status = 'SHIPPED' WHERE order_id = 1;
INSERT INTO audit_logs (table_name, record_id, operation_type, performed_by, details) VALUES ('products', 1, 'UPDATE', 'system', 'Discount applied to Smartphone');
INSERT INTO audit_logs (table_name, record_id, operation_type, performed_by, details) VALUES ('customers', 2, 'UPDATE', 'system', 'Deactivated account for Jane Smith');
INSERT INTO audit_logs (table_name, record_id, operation_type, performed_by, details) VALUES ('orders', 1, 'UPDATE', 'system', 'Order status changed to SHIPPED');
INSERT INTO products (sku, product_name, price, stock_quantity, category) VALUES ('APP-003', 'Headphones', 99.99, 200, 'Electronics');
INSERT INTO products (sku, product_name, price, stock_quantity, category) VALUES ('APP-004', 'Charger', 25.00, 500, 'Accessories');
INSERT INTO products (sku, product_name, price, stock_quantity, category) VALUES ('OFF-002', 'Desk Lamp', 45.00, 75, 'Furniture');
INSERT INTO products (sku, product_name, price, stock_quantity, category) VALUES ('OFF-003', 'Keyboard', 55.00, 150, 'Electronics');
INSERT INTO products (sku, product_name, price, stock_quantity, category) VALUES ('OFF-004', 'Mouse', 30.00, 300, 'Electronics');
INSERT INTO products (sku, product_name, price, stock_quantity, category) VALUES ('OFF-005', 'Monitor', 200.00, 40, 'Electronics');
INSERT INTO products (sku, product_name, price, stock_quantity, category) VALUES ('OFF-006', 'Webcam', 75.00, 60, 'Electronics');
INSERT INTO products (sku, product_name, price, stock_quantity, category) VALUES ('OFF-007', 'Printer', 180.00, 25, 'Electronics');
INSERT INTO products (sku, product_name, price, stock_quantity, category) VALUES ('OFF-008', 'Paper', 5.00, 1000, 'Office');
INSERT INTO products (sku, product_name, price, stock_quantity, category) VALUES ('OFF-009', 'Stapler', 12.00, 200, 'Office');
INSERT INTO products (sku, product_name, price, stock_quantity, category) VALUES ('OFF-010', 'Pens', 8.00, 500, 'Office');
UPDATE products SET brand = 'Generic' WHERE brand IS NULL;
UPDATE orders SET total_amount = total_amount * 1.05 WHERE status = 'PENDING';
UPDATE order_items SET unit_price = unit_price * 0.9 WHERE discount > 0;
ALTER TABLE customers RENAME COLUMN address_line_1 TO address_street;
ALTER TABLE products RENAME COLUMN supplier_name TO manufacturer;
ALTER TABLE orders RENAME COLUMN order_date TO purchase_timestamp;
ALTER TABLE order_items RENAME COLUMN unit_price TO price_per_unit;
ALTER TABLE audit_logs RENAME COLUMN timestamp TO log_timestamp;