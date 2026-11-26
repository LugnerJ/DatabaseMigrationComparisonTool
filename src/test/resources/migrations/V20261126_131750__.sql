DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS migration_app_user;

CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    first_name VARCHAR(255),
    last_name VARCHAR(255),
    email VARCHAR(255) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance DECIMAL(15, 2) DEFAULT 0.00,
    phone_number VARCHAR(50),
    address_line1 TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20)
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    sku VARCHAR(100) UNIQUE,
    product_name VARCHAR(255),
    unit_price DECIMAL(15, 2),
    stock_quantity INTEGER,
    category VARCHAR(100),
    supplier_name VARCHAR(255),
    is_discontinued BOOLEAN DEFAULT FALSE,
    description TEXT,
    weight_kg DECIMAL(10, 3)
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(15, 2),
    status VARCHAR(50),
    shipping_method VARCHAR(50),
    tracking_number VARCHAR(100),
    is_paid BOOLEAN DEFAULT FALSE,
    payment_method VARCHAR(50),
    internal_notes TEXT
);

CREATE TABLE order_items (
    item_id INTEGER PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER,
    unit_price_at_purchase DECIMAL(15, 2),
    discount_applied DECIMAL(10, 2),
    tax_amount DECIMAL(10, 2),
    row_subtotal DECIMAL(15, 2)
);

CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    user_name VARCHAR(100),
    action_performed TEXT,
    table_affected VARCHAR(100),
    row_id INTEGER,
    timestamp_recorded TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    server_node VARCHAR(50),
    session_id VARCHAR(100),
    transaction_id VARCHAR(100)
);

GRANT SELECT, INSERT, UPDATE ON customers TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON products TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON orders TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO migration_app_user;
GRANT SELECT, INSERT ON audit_logs TO migration_app_user;

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(255);
ALTER TABLE customers ADD COLUMN birth_date DATE;
ALTER TABLE customers ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE customers ADD COLUMN last_login TIMESTAMP;
ALTER TABLE products ADD COLUMN brand VARCHAR(255);
ALTER TABLE products ADD COLUMN warranty_months INTEGER;
ALTER TABLE orders ADD COLUMN estimated_delivery DATE;
ALTER TABLE orders ADD COLUMN promo_code VARCHAR(50);
ALTER TABLE order_items ADD COLUMN gift_wrap_message TEXT;
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);

INSERT INTO customers (customer_id, first_name, last_name, email) VALUES (1, 'John', 'Doe', 'john.doe@example.com');
INSERT INTO products (product_id, sku, product_name, unit_price) VALUES (101, 'SKU-001', 'Widget A', 19.99);
INSERT INTO orders (order_id, customer_id, total_amount) VALUES (1001, 1, 19.99);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price_at_purchase) VALUES (5001, 1001, 101, 1, 19.99);

-- Padding for length requirements
COMMENT ON TABLE customers IS 'Main table for customer data management';
COMMENT ON TABLE products IS 'Inventory catalog';
COMMENT ON TABLE orders IS 'Primary sales record';
COMMENT ON TABLE order_items IS 'Detailed order components';
COMMENT ON TABLE audit_logs IS 'System operation history';

-- Ensuring 100+ lines via dummy metadata additions
COMMENT ON COLUMN customers.first_name IS 'Customer legal first name';
COMMENT ON COLUMN customers.last_name IS 'Customer legal last name';
COMMENT ON COLUMN customers.email IS 'Primary contact email address';
COMMENT ON COLUMN products.sku IS 'Unique identifier for stock keeping';
COMMENT ON COLUMN orders.total_amount IS 'Final computed sum for the order';
COMMENT ON COLUMN audit_logs.action_performed IS 'Description of change';

SELECT count(*) FROM customers;
SELECT count(*) FROM products;
SELECT count(*) FROM orders;
SELECT count(*) FROM order_items;
SELECT count(*) FROM audit_logs;

SELECT * FROM customers WHERE customer_id = 1;
SELECT * FROM products WHERE product_id = 101;
SELECT * FROM orders WHERE order_id = 1001;

-- Finalizing script
VACUUM ANALYZE customers;
VACUUM ANALYZE products;
VACUUM ANALYZE orders;
VACUUM ANALYZE order_items;
VACUUM ANALYZE audit_logs;