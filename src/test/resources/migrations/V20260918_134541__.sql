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
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'active'
);
CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    price NUMERIC(12, 2) NOT NULL,
    stock_count INTEGER DEFAULT 0,
    category VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    added_by VARCHAR(100),
    version_id INTEGER DEFAULT 1
);
CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    total_amount NUMERIC(14, 2) NOT NULL,
    shipping_address TEXT,
    billing_address TEXT,
    payment_method VARCHAR(50),
    tracking_number VARCHAR(100),
    status VARCHAR(50) DEFAULT 'pending',
    notes TEXT
);
CREATE TABLE order_items (
    item_id INTEGER PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    tax_rate NUMERIC(5, 4) DEFAULT 0.0000,
    line_total NUMERIC(14, 2)
);
ALTER TABLE customers ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE customers ADD COLUMN middle_name VARCHAR(255);
ALTER TABLE customers ADD COLUMN registration_ip VARCHAR(45);
ALTER TABLE customers ADD COLUMN last_login TIMESTAMP WITHOUT TIME ZONE;
ALTER TABLE products ADD COLUMN description TEXT;
ALTER TABLE products ADD COLUMN manufacturer VARCHAR(255);
ALTER TABLE products ADD COLUMN weight_kg NUMERIC(8, 3);
ALTER TABLE products ADD COLUMN dimensions_cm VARCHAR(50);
ALTER TABLE orders ADD COLUMN currency_code CHAR(3);
ALTER TABLE orders ADD COLUMN discount_code VARCHAR(50);
ALTER TABLE orders ADD COLUMN gift_message TEXT;
ALTER TABLE orders ADD COLUMN processed_by VARCHAR(100);
ALTER TABLE order_items ADD COLUMN return_status VARCHAR(50);
ALTER TABLE order_items ADD COLUMN warehouse_location VARCHAR(50);
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO application_user;
COMMENT ON TABLE customers IS 'Stores customer profile information';
COMMENT ON TABLE products IS 'Master product catalog';
COMMENT ON TABLE orders IS 'Primary transaction records';
COMMENT ON TABLE order_items IS 'Line item details for individual orders';
CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_orders_date ON orders(order_date);
CREATE INDEX idx_products_category ON products(category);
CREATE INDEX idx_customers_status ON customers(status);
CREATE INDEX idx_orders_status ON orders(status);
INSERT INTO customers (customer_id, first_name, last_name, email) VALUES (1, 'John', 'Doe', 'john.doe@example.com');
INSERT INTO products (product_id, product_name, sku, price) VALUES (101, 'Standard Widget', 'WDG-001', 19.99);
INSERT INTO orders (order_id, customer_id, order_date, total_amount) VALUES (1001, 1, CURRENT_TIMESTAMP, 19.99);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES (5001, 1001, 101, 1, 19.99);
UPDATE customers SET status = 'verified' WHERE customer_id = 1;
UPDATE products SET stock_count = 100 WHERE product_id = 101;
DELETE FROM order_items WHERE item_id = 5001;
DELETE FROM orders WHERE order_id = 1001;
DELETE FROM products WHERE product_id = 101;
DELETE FROM customers WHERE customer_id = 1;
ALTER TABLE customers ADD COLUMN temporary_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE products ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE orders ADD COLUMN signature_required BOOLEAN DEFAULT FALSE;
ALTER TABLE order_items ADD COLUMN batch_number VARCHAR(50);
ALTER TABLE customers DROP COLUMN temporary_flag;
ALTER TABLE products DROP COLUMN internal_code;
ALTER TABLE orders DROP COLUMN signature_required;
ALTER TABLE order_items DROP COLUMN batch_number;
ALTER TABLE customers ADD COLUMN preferred_language CHAR(2);
ALTER TABLE products ADD COLUMN reorder_level INTEGER;
ALTER TABLE orders ADD COLUMN external_id VARCHAR(100);
ALTER TABLE order_items ADD COLUMN shelf_id VARCHAR(20);
ALTER TABLE customers RENAME COLUMN phone_number TO contact_number;
ALTER TABLE products RENAME COLUMN category TO product_group;
ALTER TABLE orders RENAME COLUMN order_date TO created_at;
ALTER TABLE order_items RENAME COLUMN line_total TO total_price;