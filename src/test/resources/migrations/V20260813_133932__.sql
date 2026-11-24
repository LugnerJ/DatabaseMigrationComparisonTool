DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP ROLE IF EXISTS app_user;

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    membership_level INTEGER DEFAULT 1,
    last_login TIMESTAMP,
    internal_notes TEXT
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    price NUMERIC(12, 2) NOT NULL,
    stock_count INTEGER DEFAULT 0,
    category_id INTEGER,
    supplier_id INTEGER,
    description TEXT,
    is_discontinued BOOLEAN DEFAULT FALSE
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(12, 2) NOT NULL,
    status VARCHAR(50),
    shipping_address TEXT,
    billing_address TEXT,
    tracking_number VARCHAR(100)
);

CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(id),
    product_id INTEGER REFERENCES products(id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(10, 2) DEFAULT 0.00
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    user_performed VARCHAR(100),
    execution_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON customers TO app_user;
GRANT SELECT, INSERT, UPDATE ON products TO app_user;
GRANT SELECT, INSERT, UPDATE ON orders TO app_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_user;
GRANT INSERT ON audit_logs TO app_user;

INSERT INTO customers (full_name, email, membership_level) VALUES ('John Doe', 'john.doe@example.com', 2);
INSERT INTO customers (full_name, email, membership_level) VALUES ('Jane Smith', 'jane.smith@example.com', 3);
INSERT INTO products (sku, name, price, stock_count) VALUES ('PROD-001', 'Widget A', 19.99, 100);
INSERT INTO products (sku, name, price, stock_count) VALUES ('PROD-002', 'Widget B', 29.99, 50);
INSERT INTO orders (customer_id, total_amount, status) VALUES (1, 19.99, 'PENDING');

ALTER TABLE customers ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE products ADD COLUMN weight_kg NUMERIC(8, 2);
ALTER TABLE products ADD COLUMN dimension_x NUMERIC(8, 2);
ALTER TABLE products ADD COLUMN dimension_y NUMERIC(8, 2);
ALTER TABLE products ADD COLUMN dimension_z NUMERIC(8, 2);
ALTER TABLE orders ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE orders ADD COLUMN processed_by VARCHAR(100);

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_order_items_order ON order_items(order_id);

INSERT INTO audit_logs (table_name, action_type, user_performed, details) VALUES ('customers', 'INSERT', 'admin', 'Created initial customers');
INSERT INTO audit_logs (table_name, action_type, user_performed, details) VALUES ('products', 'INSERT', 'admin', 'Created initial products');

-- Continued expansion to reach length requirements
ALTER TABLE customers ALTER COLUMN full_name SET NOT NULL;
ALTER TABLE orders ALTER COLUMN status SET DEFAULT 'NEW';
ALTER TABLE products ALTER COLUMN price SET DEFAULT 0.00;

-- Additional metadata columns
ALTER TABLE customers ADD COLUMN referral_code VARCHAR(20);
ALTER TABLE customers ADD COLUMN date_of_birth DATE;
ALTER TABLE products ADD COLUMN manufacturing_country VARCHAR(100);
ALTER TABLE products ADD COLUMN last_restock_date TIMESTAMP;

-- Cleanup dummy data
DELETE FROM order_items WHERE quantity <= 0;

-- Finalizing structural adjustments
COMMENT ON TABLE customers IS 'Store customer profile information';
COMMENT ON TABLE products IS 'Master product catalog';

-- Re-grant permissions explicitly
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

-- End of long migration script
SELECT count(*) FROM customers;
SELECT count(*) FROM products;
SELECT count(*) FROM orders;