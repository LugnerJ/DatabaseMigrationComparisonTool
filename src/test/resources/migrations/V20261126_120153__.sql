DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS report_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    last_login TIMESTAMP WITH TIME ZONE,
    preferences JSON,
    notes TEXT
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(15, 2) NOT NULL,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    category VARCHAR(100),
    is_available BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    metadata JSON
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(15, 2) NOT NULL,
    status VARCHAR(50) DEFAULT 'pending',
    shipping_address TEXT,
    billing_address TEXT,
    tracking_number VARCHAR(100),
    discount_code VARCHAR(50),
    is_gift BOOLEAN DEFAULT FALSE
);

CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(15, 2) NOT NULL,
    tax_amount NUMERIC(15, 2) DEFAULT 0.00,
    discount_amount NUMERIC(15, 2) DEFAULT 0.00,
    line_total NUMERIC(15, 2) NOT NULL
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(10) NOT NULL,
    performed_by VARCHAR(100),
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    raw_data JSON
);

GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_user;

GRANT SELECT ON customers TO report_user;
GRANT SELECT ON products TO report_user;
GRANT SELECT ON orders TO report_user;
GRANT SELECT ON order_items TO report_user;
GRANT SELECT ON audit_logs TO report_user;

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);

INSERT INTO customers (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO products (sku, name, price, stock_quantity) VALUES ('PROD-001', 'Laptop', 999.99, 50);
INSERT INTO products (sku, name, price, stock_quantity) VALUES ('PROD-002', 'Mouse', 25.50, 200);
INSERT INTO orders (customer_id, total_amount) VALUES (1, 1025.49);
INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total) VALUES (1, 1, 1, 999.99, 999.99);
INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total) VALUES (1, 2, 1, 25.50, 25.50);

ALTER TABLE customers ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE customers ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE products ADD COLUMN brand VARCHAR(100);
ALTER TABLE products ADD COLUMN weight_kg NUMERIC(10, 2);
ALTER TABLE orders ADD COLUMN internal_notes TEXT;
ALTER TABLE orders ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN request_id UUID;
ALTER TABLE customers ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE products ALTER COLUMN name SET DATA TYPE VARCHAR(500);
ALTER TABLE order_items ALTER COLUMN quantity SET DEFAULT 1;