DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS app_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance DECIMAL(15, 2) DEFAULT 0.00
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(255),
    sku VARCHAR(50) UNIQUE,
    price DECIMAL(15, 2),
    stock_quantity INTEGER DEFAULT 0,
    category VARCHAR(100),
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(15, 2),
    status VARCHAR(50),
    shipping_address TEXT,
    billing_address TEXT
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER,
    unit_price DECIMAL(15, 2),
    line_total DECIMAL(15, 2)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(20),
    changed_by VARCHAR(100),
    change_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);

GRANT SELECT, INSERT, UPDATE ON customers TO app_user;
GRANT SELECT, INSERT, UPDATE ON products TO app_user;
GRANT SELECT, INSERT, UPDATE ON orders TO app_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_user;
GRANT SELECT, INSERT ON audit_logs TO app_user;

GRANT SELECT ON customers TO report_user;
GRANT SELECT ON products TO report_user;
GRANT SELECT ON orders TO report_user;
GRANT SELECT ON order_items TO report_user;

ALTER TABLE customers ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE products ADD COLUMN description TEXT;
ALTER TABLE products ADD COLUMN weight DECIMAL(10, 2);
ALTER TABLE orders ADD COLUMN tracking_number VARCHAR(100);
ALTER TABLE orders ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE order_items ADD COLUMN discount_amount DECIMAL(15, 2) DEFAULT 0.00;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);

INSERT INTO customers (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO products (product_name, sku, price, stock_quantity) VALUES ('Laptop', 'LAP-001', 1200.00, 50);
INSERT INTO products (product_name, sku, price, stock_quantity) VALUES ('Mouse', 'MOU-001', 25.00, 200);
INSERT INTO orders (customer_id, total_amount, status) VALUES (1, 1225.00, 'PENDING');
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 1200.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 2, 1, 25.00);

UPDATE customers SET loyalty_points = 100 WHERE first_name = 'John';
UPDATE products SET description = 'High performance laptop' WHERE sku = 'LAP-001';
UPDATE products SET description = 'Wireless ergonomic mouse' WHERE sku = 'MOU-001';

INSERT INTO audit_logs (table_name, operation, changed_by, details) VALUES ('customers', 'INSERT', 'admin', 'Created initial user');
INSERT INTO audit_logs (table_name, operation, changed_by, details) VALUES ('products', 'INSERT', 'admin', 'Added initial products');
INSERT INTO audit_logs (table_name, operation, changed_by, details) VALUES ('orders', 'INSERT', 'admin', 'Created sample order');

COMMENT ON TABLE customers IS 'Stores customer profile information';
COMMENT ON TABLE products IS 'Inventory of items available for sale';
COMMENT ON TABLE orders IS 'Primary transaction table';
COMMENT ON TABLE order_items IS 'Detailed lines for every order';
COMMENT ON TABLE audit_logs IS 'System activity records';

ANALYZE customers;
ANALYZE products;
ANALYZE orders;
ANALYZE order_items;
ANALYZE audit_logs;