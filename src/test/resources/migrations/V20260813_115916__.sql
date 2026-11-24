DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    loyalty_points INTEGER DEFAULT 0,
    preferred_language VARCHAR(10) DEFAULT 'en'
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(15, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    category VARCHAR(100),
    brand VARCHAR(100),
    weight_kg NUMERIC(8, 3),
    is_taxable BOOLEAN DEFAULT TRUE
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'pending',
    total_amount NUMERIC(15, 2) DEFAULT 0.00,
    shipping_address TEXT,
    billing_address TEXT,
    tracking_number VARCHAR(100),
    payment_method VARCHAR(50)
);

CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(id),
    product_id INTEGER REFERENCES products(id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(15, 2) NOT NULL,
    discount NUMERIC(15, 2) DEFAULT 0.00,
    subtotal NUMERIC(15, 2)
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    changed_by VARCHAR(100),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON customers TO app_user_read;
GRANT SELECT ON products TO app_user_read;
GRANT SELECT ON orders TO app_user_read;
GRANT SELECT ON order_items TO app_user_read;

GRANT SELECT, INSERT, UPDATE ON customers TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON products TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON orders TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_user_write;
GRANT SELECT, INSERT ON audit_logs TO app_user_write;

ALTER TABLE customers ADD COLUMN last_login TIMESTAMP;
ALTER TABLE customers ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE customers ADD COLUMN notes TEXT;
ALTER TABLE customers ADD COLUMN signup_ip VARCHAR(45);
ALTER TABLE customers ADD COLUMN subscription_type VARCHAR(50);

ALTER TABLE products ADD COLUMN supplier_id INTEGER;
ALTER TABLE products ADD COLUMN dimensions VARCHAR(50);
ALTER TABLE products ADD COLUMN color VARCHAR(50);
ALTER TABLE products ADD COLUMN material VARCHAR(100);
ALTER TABLE products ADD COLUMN warranty_months INTEGER;

ALTER TABLE orders ADD COLUMN internal_comments TEXT;
ALTER TABLE orders ADD COLUMN discount_code VARCHAR(50);
ALTER TABLE orders ADD COLUMN tax_amount NUMERIC(15, 2);
ALTER TABLE orders ADD COLUMN currency VARCHAR(3);
ALTER TABLE orders ADD COLUMN is_gift BOOLEAN DEFAULT FALSE;

ALTER TABLE order_items ADD COLUMN tax_rate NUMERIC(5, 2);
ALTER TABLE order_items ADD COLUMN promotion_id INTEGER;
ALTER TABLE order_items ADD COLUMN warehouse_id INTEGER;
ALTER TABLE order_items ADD COLUMN return_status VARCHAR(50);
ALTER TABLE order_items ADD COLUMN serial_number VARCHAR(100);

ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN request_id UUID;
ALTER TABLE audit_logs ADD COLUMN client_app_version VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);

INSERT INTO products (sku, name, price, stock_quantity) VALUES ('SKU-001', 'Standard Widget', 19.99, 100);
INSERT INTO products (sku, name, price, stock_quantity) VALUES ('SKU-002', 'Premium Widget', 49.99, 50);
INSERT INTO products (sku, name, price, stock_quantity) VALUES ('SKU-003', 'Deluxe Widget', 99.99, 20);
INSERT INTO products (sku, name, price, stock_quantity) VALUES ('SKU-004', 'Basic Gadget', 5.99, 500);
INSERT INTO products (sku, name, price, stock_quantity) VALUES ('SKU-005', 'Advanced Gadget', 25.99, 200);

INSERT INTO customers (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Jane', 'Smith', 'jane.smith@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Alice', 'Brown', 'alice.brown@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Bob', 'White', 'bob.white@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Charlie', 'Black', 'charlie.black@example.com');

UPDATE products SET category = 'Office' WHERE sku LIKE 'SKU-00%';
UPDATE customers SET is_active = TRUE WHERE email IS NOT NULL;
UPDATE orders SET status = 'completed' WHERE id < 0;