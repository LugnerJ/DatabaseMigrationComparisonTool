DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    loyalty_points INTEGER DEFAULT 0,
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    unit_price NUMERIC(12, 2) DEFAULT 0.00,
    stock_quantity INTEGER DEFAULT 0,
    category_id INTEGER,
    description TEXT,
    is_discontinued BOOLEAN DEFAULT FALSE,
    reorder_level INTEGER DEFAULT 10
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'pending',
    total_amount NUMERIC(12, 2) DEFAULT 0.00,
    shipping_address TEXT,
    tracking_number VARCHAR(100)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    price_at_purchase NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00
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

INSERT INTO customers (first_name, last_name, email, loyalty_points) VALUES ('John', 'Doe', 'john.doe@example.com', 100);
INSERT INTO customers (first_name, last_name, email, loyalty_points) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 250);
INSERT INTO products (product_name, sku, unit_price, stock_quantity) VALUES ('Laptop', 'LAP-001', 999.99, 50);
INSERT INTO products (product_name, sku, unit_price, stock_quantity) VALUES ('Mouse', 'MSE-001', 25.50, 200);

ALTER TABLE customers ADD COLUMN IF NOT EXISTS middle_name VARCHAR(100);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS date_of_birth DATE;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS payment_method VARCHAR(50);
ALTER TABLE products ADD COLUMN IF NOT EXISTS manufacturer VARCHAR(100);

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_products_sku ON products(sku);

COMMENT ON TABLE customers IS 'Table storing customer information';
COMMENT ON TABLE products IS 'Table storing product catalog';
COMMENT ON TABLE orders IS 'Table storing order headers';
COMMENT ON TABLE order_items IS 'Table storing order details';

INSERT INTO orders (customer_id, status, total_amount) VALUES (1, 'completed', 1025.49);
INSERT INTO order_items (order_id, product_id, quantity, price_at_purchase) VALUES (1, 1, 1, 999.99);
INSERT INTO order_items (order_id, product_id, quantity, price_at_purchase) VALUES (1, 2, 1, 25.50);

ALTER TABLE products ALTER COLUMN product_name SET DEFAULT 'Unknown Product';
ALTER TABLE orders ALTER COLUMN status SET DEFAULT 'new';

INSERT INTO customers (first_name, last_name, email, loyalty_points) VALUES ('Alice', 'Brown', 'alice.brown@example.com', 50);
INSERT INTO customers (first_name, last_name, email, loyalty_points) VALUES ('Bob', 'White', 'bob.white@example.com', 75);
INSERT INTO customers (first_name, last_name, email, loyalty_points) VALUES ('Charlie', 'Green', 'charlie.green@example.com', 30);
INSERT INTO customers (first_name, last_name, email, loyalty_points) VALUES ('Diana', 'Black', 'diana.black@example.com', 120);

INSERT INTO products (product_name, sku, unit_price, stock_quantity) VALUES ('Keyboard', 'KEY-001', 45.00, 100);
INSERT INTO products (product_name, sku, unit_price, stock_quantity) VALUES ('Monitor', 'MON-001', 150.00, 30);
INSERT INTO products (product_name, sku, unit_price, stock_quantity) VALUES ('Headphones', 'HDP-001', 80.00, 60);

UPDATE customers SET loyalty_points = loyalty_points + 10 WHERE is_active = TRUE;
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE stock_quantity > 0;

ALTER TABLE customers ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE products ALTER COLUMN is_discontinued SET DEFAULT FALSE;

ALTER TABLE orders ADD COLUMN IF NOT EXISTS notes TEXT;
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS tax_rate NUMERIC(5, 4) DEFAULT 0.0000;

INSERT INTO orders (customer_id, status, total_amount) VALUES (2, 'processing', 150.00);
INSERT INTO order_items (order_id, product_id, quantity, price_at_purchase) VALUES (2, 4, 1, 150.00);

SELECT count(*) FROM customers;
SELECT count(*) FROM products;
SELECT count(*) FROM orders;
SELECT count(*) FROM order_items;

ALTER TABLE customers ADD COLUMN IF NOT EXISTS last_login TIMESTAMP;
ALTER TABLE products ADD COLUMN IF NOT EXISTS weight_kg NUMERIC(8, 2);

INSERT INTO customers (first_name, last_name, email) VALUES ('Eve', 'Yellow', 'eve.yellow@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Frank', 'Blue', 'frank.blue@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Grace', 'Purple', 'grace.purple@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Hank', 'Cyan', 'hank.cyan@example.com');

UPDATE products SET weight_kg = 1.2 WHERE sku = 'LAP-001';
UPDATE products SET weight_kg = 0.2 WHERE sku = 'MSE-001';
UPDATE products SET weight_kg = 0.5 WHERE sku = 'KEY-001';
UPDATE products SET weight_kg = 4.5 WHERE sku = 'MON-001';
UPDATE products SET weight_kg = 0.3 WHERE sku = 'HDP-001';

ALTER TABLE orders ADD COLUMN IF NOT EXISTS delivery_date DATE;
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS warehouse_id INTEGER;

INSERT INTO orders (customer_id, status, total_amount) VALUES (3, 'shipped', 80.00);
INSERT INTO order_items (order_id, product_id, quantity, price_at_purchase) VALUES (3, 5, 1, 80.00);

VACUUM ANALYZE customers;
VACUUM ANALYZE products;
VACUUM ANALYZE orders;
VACUUM ANALYZE order_items