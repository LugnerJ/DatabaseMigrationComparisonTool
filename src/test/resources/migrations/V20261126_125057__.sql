DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance DECIMAL(15, 2) DEFAULT 0.00,
    loyalty_points INTEGER DEFAULT 0,
    preferences_data TEXT,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    parent_category_id INTEGER REFERENCES categories(id),
    is_internal BOOLEAN DEFAULT FALSE,
    display_order INTEGER DEFAULT 0
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(id),
    sku VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price DECIMAL(15, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    cost_price DECIMAL(15, 2),
    weight_grams INTEGER,
    manufacturer VARCHAR(200),
    is_discontinued BOOLEAN DEFAULT FALSE
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'PENDING',
    total_amount DECIMAL(15, 2) DEFAULT 0.00,
    shipping_address TEXT,
    billing_address TEXT,
    tracking_number VARCHAR(100),
    payment_method VARCHAR(50),
    notes TEXT,
    is_processed BOOLEAN DEFAULT FALSE
);

CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(id),
    product_id INTEGER REFERENCES products(id),
    quantity INTEGER NOT NULL,
    unit_price DECIMAL(15, 2) NOT NULL,
    discount_amount DECIMAL(15, 2) DEFAULT 0.00,
    tax_amount DECIMAL(15, 2) DEFAULT 0.00,
    total_line_price DECIMAL(15, 2) NOT NULL
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    user_identifier VARCHAR(100),
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    record_id INTEGER,
    previous_value TEXT,
    new_value TEXT,
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45)
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO application_user;
GRANT INSERT ON audit_logs TO application_user;

GRANT SELECT ON customers TO reporting_user;
GRANT SELECT ON products TO reporting_user;
GRANT SELECT ON orders TO reporting_user;
GRANT SELECT ON order_items TO reporting_user;
GRANT SELECT ON categories TO reporting_user;
GRANT SELECT ON audit_logs TO reporting_user;

ALTER TABLE customers ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE customers ADD COLUMN alternate_email VARCHAR(255);
ALTER TABLE customers ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE customers ADD COLUMN birth_date DATE;
ALTER TABLE customers ADD COLUMN membership_level VARCHAR(20);

ALTER TABLE products ADD COLUMN brand VARCHAR(100);
ALTER TABLE products ADD COLUMN dimension_x INTEGER;
ALTER TABLE products ADD COLUMN dimension_y INTEGER;
ALTER TABLE products ADD COLUMN dimension_z INTEGER;
ALTER TABLE products ADD COLUMN color VARCHAR(50);

ALTER TABLE orders ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE orders ADD COLUMN discount_code VARCHAR(50);
ALTER TABLE orders ADD COLUMN express_shipping BOOLEAN;
ALTER TABLE orders ADD COLUMN expected_delivery_date DATE;
ALTER TABLE orders ADD COLUMN shipment_provider VARCHAR(50);

INSERT INTO categories (name, description) VALUES ('Electronics', 'Electronic goods and gadgets');
INSERT INTO categories (name, description) VALUES ('Books', 'Print and digital media');
INSERT INTO categories (name, description) VALUES ('Home', 'Household items');
INSERT INTO products (sku, name, price, stock_quantity) VALUES ('E001', 'Smartphone', 699.99, 100);
INSERT INTO products (sku, name, price, stock_quantity) VALUES ('B001', 'Fiction Novel', 19.99, 500);
INSERT INTO products (sku, name, price, stock_quantity) VALUES ('H001', 'Coffee Maker', 89.99, 30);
INSERT INTO customers (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Jane', 'Smith', 'jane.smith@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Bob', 'Johnson', 'bob.johnson@example.com');
INSERT INTO orders (customer_id, total_amount, status) VALUES (1, 719.98, 'SHIPPED');
INSERT INTO order_items (order_id, product_id, quantity, unit_price, total_line_price) VALUES (1, 1, 1, 699.99, 699.99);
INSERT INTO order_items (order_id, product_id, quantity, unit_price, total_line_price) VALUES (1, 2, 1, 19.99, 19.99);
INSERT INTO audit_logs (user_identifier, action_type, table_name, record_id) VALUES ('admin', 'CREATE', 'customers', 1);
INSERT INTO audit_logs (user_identifier, action_type, table_name, record_id) VALUES ('admin', 'CREATE', 'customers', 2);
INSERT INTO audit_logs (user_identifier, action_type, table_name, record_id) VALUES ('admin', 'CREATE', 'customers', 3);
INSERT INTO audit_logs (user_identifier, action_type, table_name, record_id) VALUES ('system', 'INSERT', 'orders', 1);
UPDATE customers SET is_active = TRUE WHERE id = 1;
UPDATE products SET price = 649.99 WHERE sku = 'E001';
UPDATE orders SET status = 'DELIVERED' WHERE id = 1;
DELETE FROM audit_logs WHERE record_id < 0;
COMMIT;