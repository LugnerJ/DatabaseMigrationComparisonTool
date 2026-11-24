DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporter_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporter_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    sku VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20),
    address TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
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
    unit_price NUMERIC(12, 2) NOT NULL,
    subtotal NUMERIC(12, 2) NOT NULL
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    record_id INTEGER,
    changed_by VARCHAR(100),
    change_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporter_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;

INSERT INTO categories (name, description) VALUES ('Electronics', 'Devices and gadgets');
INSERT INTO categories (name, description) VALUES ('Books', 'Paperback and hardcover');
INSERT INTO categories (name, description) VALUES ('Home Decor', 'Items for the house');

INSERT INTO products (category_id, sku, name, price, stock_quantity) VALUES (1, 'LAP-001', 'Laptop', 1200.00, 50);
INSERT INTO products (category_id, sku, name, price, stock_quantity) VALUES (1, 'PHN-002', 'Smartphone', 800.00, 100);
INSERT INTO products (category_id, sku, name, price, stock_quantity) VALUES (2, 'BOK-001', 'Database Design', 45.00, 200);

ALTER TABLE products ADD COLUMN discount_price NUMERIC(12, 2);
ALTER TABLE customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE orders ADD COLUMN payment_method VARCHAR(50);

INSERT INTO customers (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Jane', 'Smith', 'jane.smith@example.com');

INSERT INTO orders (customer_id, status, total_amount, payment_method) VALUES (1, 'completed', 1245.00, 'Credit Card');
INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal) VALUES (1, 1, 1, 1200.00, 1200.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal) VALUES (1, 3, 1, 45.00, 45.00);

INSERT INTO audit_logs (table_name, action_type, record_id, changed_by) VALUES ('products', 'INSERT', 1, 'admin');
INSERT INTO audit_logs (table_name, action_type, record_id, changed_by) VALUES ('products', 'INSERT', 2, 'admin');
INSERT INTO audit_logs (table_name, action_type, record_id, changed_by) VALUES ('orders', 'INSERT', 1, 'system');

UPDATE products SET stock_quantity = stock_quantity - 1 WHERE sku = 'LAP-001';
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE sku = 'BOK-001';
UPDATE customers SET loyalty_points = loyalty_points + 10 WHERE email = 'john.doe@example.com';

INSERT INTO audit_logs (table_name, action_type, record_id, changed_by) VALUES ('products', 'UPDATE', 1, 'system');
INSERT INTO audit_logs (table_name, action_type, record_id, changed_by) VALUES ('products', 'UPDATE', 3, 'system');
INSERT INTO audit_logs (table_name, action_type, record_id, changed_by) VALUES ('customers', 'UPDATE', 1, 'system');

INSERT INTO categories (name, description) VALUES ('Stationery', 'Pens and papers');
INSERT INTO categories (name, description) VALUES ('Kitchen', 'Cooking tools');
INSERT INTO categories (name, description) VALUES ('Fitness', 'Workout gear');
INSERT INTO categories (name, description) VALUES ('Clothing', 'Apparel');
INSERT INTO categories (name, description) VALUES ('Toys', 'Children items');

INSERT INTO products (category_id, sku, name, price, stock_quantity) VALUES (4, 'PEN-001', 'Ballpoint Pen', 1.50, 1000);
INSERT INTO products (category_id, sku, name, price, stock_quantity) VALUES (5, 'PAN-001', 'Frying Pan', 25.00, 150);
INSERT INTO products (category_id, sku, name, price, stock_quantity) VALUES (6, 'MAT-001', 'Yoga Mat', 30.00, 80);
INSERT INTO products (category_id, sku, name, price, stock_quantity) VALUES (7, 'SHI-001', 'T-Shirt', 20.00, 300);
INSERT INTO products (category_id, sku, name, price, stock_quantity) VALUES (8, 'TOY-001', 'Building Blocks', 50.00, 40);

INSERT INTO customers (first_name, last_name, email) VALUES ('Alice', 'Brown', 'alice@test.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Bob', 'White', 'bob@test.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Charlie', 'Green', 'charlie@test.com');

INSERT INTO orders (customer_id, status, total_amount, payment_method) VALUES (2, 'pending', 75.00, 'PayPal');
INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal) VALUES (2, 5, 3, 25.00, 75.00);

INSERT INTO audit_logs (table_name, action_type, record_id, changed_by) VALUES ('orders', 'INSERT', 2, 'user_2');
INSERT INTO audit_logs (table_name, action_type, record_id, changed_by) VALUES ('order_items', 'INSERT', 3, 'user_2');

ALTER TABLE categories ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE order_items ADD COLUMN discount_applied NUMERIC(12, 2) DEFAULT 0.00;
ALTER TABLE customers ADD COLUMN notes TEXT;

UPDATE categories SET active_status = TRUE WHERE name = 'Electronics';
UPDATE categories SET active_status = TRUE WHERE name = 'Books';
UPDATE categories SET active_status = TRUE WHERE name = 'Home Decor';
UPDATE categories SET active_status = TRUE WHERE name = 'Stationery';

COMMIT;