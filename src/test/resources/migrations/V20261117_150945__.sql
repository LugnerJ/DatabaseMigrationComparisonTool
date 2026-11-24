DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE categories (
    category_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    version INTEGER DEFAULT 1
);

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    address TEXT,
    city VARCHAR(100),
    zip_code VARCHAR(20),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    sku VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    is_available BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(12, 2) DEFAULT 0,
    status VARCHAR(50) DEFAULT 'PENDING',
    shipping_address TEXT,
    tracking_number VARCHAR(100)
);

CREATE TABLE order_items (
    order_item_id INTEGER PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    subtotal NUMERIC(12, 2) NOT NULL
);

CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    event_type VARCHAR(50) NOT NULL,
    table_name VARCHAR(50) NOT NULL,
    record_id INTEGER NOT NULL,
    old_value TEXT,
    new_value TEXT,
    performed_by VARCHAR(100),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON categories TO app_user_read;
GRANT SELECT ON customers TO app_user_read;
GRANT SELECT ON products TO app_user_read;
GRANT SELECT ON orders TO app_user_read;
GRANT SELECT ON order_items TO app_user_read;
GRANT SELECT ON audit_logs TO app_user_read;

GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_user_write;

ALTER TABLE products ADD COLUMN discount_percent INTEGER DEFAULT 0;
ALTER TABLE customers ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE orders ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE categories ADD COLUMN display_order INTEGER DEFAULT 0;
ALTER TABLE order_items ADD COLUMN tax_amount NUMERIC(12, 2) DEFAULT 0;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE products ADD COLUMN min_stock_level INTEGER DEFAULT 5;
ALTER TABLE customers ADD COLUMN last_login TIMESTAMP;
ALTER TABLE orders ADD COLUMN notes TEXT;
ALTER TABLE categories ADD COLUMN icon_url VARCHAR(500);

INSERT INTO categories (category_id, name, description) VALUES (1, 'Electronics', 'Gadgets and devices');
INSERT INTO categories (category_id, name, description) VALUES (2, 'Books', 'Hardcover and softcover books');
INSERT INTO categories (category_id, name, description) VALUES (3, 'Home', 'Appliances and decor');

INSERT INTO products (product_id, category_id, sku, name, price, stock_quantity) VALUES (101, 1, 'LAP-001', 'Laptop', 1200.00, 50);
INSERT INTO products (product_id, category_id, sku, name, price, stock_quantity) VALUES (102, 1, 'MOU-001', 'Mouse', 25.00, 200);
INSERT INTO products (product_id, category_id, sku, name, price, stock_quantity) VALUES (103, 2, 'BOO-999', 'Learning SQL', 45.00, 100);

INSERT INTO customers (customer_id, first_name, last_name, email) VALUES (1, 'John', 'Doe', 'john.doe@example.com');
INSERT INTO customers (customer_id, first_name, last_name, email) VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com');

INSERT INTO orders (order_id, customer_id, total_amount, status) VALUES (10001, 1, 1225.00, 'SHIPPED');
INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price, subtotal) VALUES (1, 10001, 101, 1, 1200.00, 1200.00);
INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price, subtotal) VALUES (2, 10001, 102, 1, 25.00, 25.00);

UPDATE products SET price = price * 0.9 WHERE category_id = 1;
UPDATE customers SET is_active = FALSE WHERE email = 'old@example.com';
DELETE FROM audit_logs WHERE performed_at < CURRENT_DATE - INTERVAL '30 days';

ALTER TABLE customers ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE products ALTER COLUMN name SET DATA TYPE VARCHAR(500);
ALTER TABLE orders ALTER COLUMN status SET DEFAULT 'PROCESSING';
ALTER TABLE audit_logs ALTER COLUMN event_type SET DATA TYPE VARCHAR(100);
ALTER TABLE categories ALTER COLUMN name SET DATA TYPE VARCHAR(300);
ALTER TABLE order_items ALTER COLUMN quantity SET DEFAULT 1;
ALTER TABLE products ALTER COLUMN sku SET DATA TYPE VARCHAR(100);
ALTER TABLE customers ALTER COLUMN phone SET DATA TYPE VARCHAR(60);
ALTER TABLE orders ALTER COLUMN shipping_address SET DATA TYPE TEXT;
ALTER TABLE audit_logs ALTER COLUMN table_name SET DATA TYPE VARCHAR(100)