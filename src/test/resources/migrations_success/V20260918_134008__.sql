DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    membership_level INTEGER DEFAULT 1,
    phone_number VARCHAR(50),
    address_line_1 VARCHAR(255),
    address_line_2 VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    zip_code VARCHAR(20),
    country VARCHAR(100)
);
CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    category_id INTEGER,
    supplier_id INTEGER,
    is_discontinued BOOLEAN DEFAULT FALSE,
    weight_kg NUMERIC(8, 3),
    dimensions_cm VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(12, 2) NOT NULL,
    status VARCHAR(50),
    payment_method VARCHAR(50),
    shipping_address TEXT,
    billing_address TEXT,
    tracking_number VARCHAR(100),
    tax_amount NUMERIC(12, 2),
    discount_amount NUMERIC(12, 2),
    notes TEXT,
    is_gift BOOLEAN DEFAULT FALSE,
    currency VARCHAR(3) DEFAULT 'USD'
);
CREATE TABLE order_items (
    order_item_id INTEGER PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    line_total NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(12, 2) DEFAULT 0,
    return_status VARCHAR(50)
);
GRANT SELECT, INSERT, UPDATE ON customers TO application_user;
GRANT SELECT, INSERT, UPDATE ON products TO application_user;
GRANT SELECT, INSERT, UPDATE ON orders TO application_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO application_user;
ALTER TABLE customers ADD COLUMN last_login TIMESTAMP;
ALTER TABLE customers ADD COLUMN marketing_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE customers ADD COLUMN notes_internal TEXT;
ALTER TABLE products ADD COLUMN brand VARCHAR(255);
ALTER TABLE products ADD COLUMN reorder_level INTEGER DEFAULT 10;
ALTER TABLE products ADD COLUMN warehouse_location VARCHAR(50);
ALTER TABLE orders ADD COLUMN processed_by_staff_id INTEGER;
ALTER TABLE orders ADD COLUMN express_shipping BOOLEAN DEFAULT FALSE;
ALTER TABLE order_items ADD COLUMN tax_rate_applied NUMERIC(5, 4);
INSERT INTO customers (customer_id, first_name, last_name, email) VALUES (1, 'John', 'Doe', 'john.doe@example.com');
INSERT INTO products (product_id, sku, name, price) VALUES (1, 'SKU-001', 'Widget A', 19.99);
INSERT INTO orders (order_id, customer_id, total_amount) VALUES (1, 1, 19.99);
INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price, line_total) VALUES (1, 1, 1, 1, 19.99, 19.99);
UPDATE customers SET is_active = TRUE WHERE customer_id = 1;
UPDATE products SET stock_quantity = 100 WHERE product_id = 1;
UPDATE orders SET status = 'COMPLETED' WHERE order_id = 1;
UPDATE order_items SET return_status = 'NONE' WHERE order_item_id = 1;
CREATE INDEX idx_customer_email ON customers(email);
CREATE INDEX idx_order_customer ON orders(customer_id);
CREATE INDEX idx_product_sku ON products(sku);
CREATE INDEX idx_order_items_order ON order_items(order_id);
INSERT INTO customers (customer_id, first_name, last_name, email) VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com');
INSERT INTO products (product_id, sku, name, price) VALUES (2, 'SKU-002', 'Gadget B', 49.99);
INSERT INTO orders (order_id, customer_id, total_amount) VALUES (2, 2, 99.98);
INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price, line_total) VALUES (2, 2, 2, 2, 49.99, 99.98);
UPDATE customers SET membership_level = 2 WHERE customer_id = 2;
UPDATE products SET stock_quantity = 50 WHERE product_id = 2;
UPDATE orders SET status = 'PENDING' WHERE order_id = 2;
UPDATE order_items SET return_status = 'NONE' WHERE order_item_id = 2;
SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_items;