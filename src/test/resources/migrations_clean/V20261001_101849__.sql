DROP VIEW IF EXISTS customer_order_summary;
DROP VIEW IF EXISTS product_sales_performance;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;

DROP USER IF EXISTS app_reader;
DROP USER IF EXISTS app_writer;

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20),
    status VARCHAR(20) DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT,
    sku VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INT DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(12, 2) DEFAULT 0.00,
    order_status VARCHAR(20) DEFAULT 'pending'
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount NUMERIC(5, 2) DEFAULT 0.00
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    action_type VARCHAR(10) NOT NULL,
    row_id INT,
    action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    action_by VARCHAR(100)
);

ALTER TABLE products ADD CONSTRAINT fk_products_categories FOREIGN KEY (category_id) REFERENCES categories (category_id) ON DELETE CASCADE;
ALTER TABLE orders ADD CONSTRAINT fk_orders_customers FOREIGN KEY (customer_id) REFERENCES customers (customer_id) ON DELETE CASCADE;
ALTER TABLE order_items ADD CONSTRAINT fk_order_items_orders FOREIGN KEY (order_id) REFERENCES orders (order_id) ON DELETE CASCADE;
ALTER TABLE order_items ADD CONSTRAINT fk_order_items_products FOREIGN KEY (product_id) REFERENCES products (product_id) ON DELETE CASCADE;

INSERT INTO categories (name, description) VALUES
('Electronics', 'Devices, gadgets, and components including computers, smartphones, and accessories'),
('Apparel', 'Clothing, footwear, and wearable accessories for men, women, and children'),
('Home & Kitchen', 'Furniture, cookware, home decor, and essential household appliances'),
('Books', 'Physical, digital, and audiobooks across various genres and technical topics'),
('Sports & Outdoors', 'Gear, equipment, and clothing for outdoor adventures and athletic activities');

INSERT INTO customers (first_name, last_name, email, phone, status) VALUES
('John', 'Doe', 'john.doe@example.com', '555-0100', 'active'),
('Jane', 'Smith', 'jane.smith@example.com', '555-0101', 'active'),
('Alice', 'Johnson', 'alice.johnson@example.com', '555-0102', 'inactive'),
('Bob', 'Brown', 'bob.brown@example.com', '555-0103', 'active'),
('Charlie', 'Davis', 'charlie.davis@example.com', '555-0104', 'active'),
('Eva', 'Wilson', 'eva.wilson@example.com', '555-0105', 'active');

INSERT INTO products (category_id, sku, name, description, price, stock_quantity, is_active) VALUES
(1, 'ELEC-SMART-001', 'Smartphone X1', 'High-end smartphone with advanced camera system and long-lasting battery', 899.99, 150, TRUE),
(1, 'ELEC-LAP-002', 'Laptop Pro 15', 'Powerful workstation laptop with 16GB RAM and 512GB SSD storage', 1299.99, 75, TRUE),
(2, 'AP-HOOD-003', 'Cozy Cotton Hoodie', 'Warm and comfortable unisex cotton hoodie in charcoal grey', 49.99, 300, TRUE),
(3, 'HOME-BLND-004', 'Nutri-Blend Pro', 'High-speed blender perfect for smoothies, soups, and food prep', 89.95, 45, TRUE),
(4, 'BOOK-DB-005', 'Mastering PostgreSQL', 'Comprehensive guide to advanced database design and optimization techniques', 54.99, 120, TRUE),
(5, 'SP-TENT-006', '4-Person Camping Tent', 'Water-resistant, easy-to-setup family dome tent with rainfly', 149.99, 20, TRUE);

INSERT INTO orders (customer_id, order_date, total_amount, order_status) VALUES
(1, '2023-10-01 10:30:00', 949.98, 'completed'),
(2, '2023-10-02 14:15:00', 139.98, 'completed'),
(4, '2023-10-03 09:00:00', 1299.99, 'processing'),
(1, '2023-10-04 16:45:00', 54.99, 'completed'),
(5, '2023-10-05 11:20:00', 239.94, 'pending');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount) VALUES
(1, 1, 1, 899.99, 0.00),
(1, 3, 1, 49.99, 0.00),
(2, 3, 1, 49.99, 0.00),
(2, 4, 1, 89.95, 0.00),
(3, 2, 1, 1299.99, 0.00),
(4, 5, 1, 54.99, 0.00),
(5, 3, 2, 49.99, 5.00),
(5, 5, 1, 54.99, 0.00),
(5, 4, 1, 89.95, 0.00);

CREATE VIEW customer_order_summary AS
WITH customer_stats AS (
    SELECT 
        c.customer_id,
        c.first_name || ' ' || c.last_name AS full_name,
        c.email,
        COUNT(o.order_id) AS total_orders,
        COALESCE(SUM(o.total_amount), 0.00) AS lifetime_value,
        MAX(o.order_date) AS last_order_date,
        MIN(o.order_date) AS first_order_date,
        AVG(o.total_amount) AS average_order_value
    FROM customers c
    LEFT JOIN orders o ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.first_name, c.last_name, c.email
),
ranked_orders AS (
    SELECT 
        customer_id,
        order_id,
        total_amount,
        order_date,
        ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_date DESC) as rn
    FROM orders
)
SELECT 
    cs.customer_id,
    cs.full_name,
    cs.email,
    cs.total_orders,
    cs.lifetime_value,
    cs.average_order_value,
    cs.first_order_date,
    cs.last_order_date,
    ro.order_id AS most_recent_order_id,
    ro.total_amount AS most_recent_order_amount,
    CASE 
        WHEN cs.lifetime_value >= 1000.00 THEN 'VIP Customer'
        WHEN cs.lifetime_value >= 500.00 AND cs.lifetime_value < 1000.00 THEN 'High Value'
        WHEN cs.lifetime_value > 0.00 AND cs.lifetime_value < 500.00 THEN 'Standard'
        ELSE 'Prospect'
    END AS customer_tier
FROM customer_stats cs
LEFT JOIN ranked_orders ro ON cs.customer_id = ro.customer_id AND ro.rn = 1;

CREATE VIEW product_sales_performance AS
SELECT 
    p.product_id,
    p.sku,
    p.name AS product_name,
    cat.name AS category_name,
    p.price AS current_price,
    p.stock_quantity,
    COALESCE(SUM(oi.quantity), 0) AS units_sold,
    COALESCE(SUM(oi.quantity * oi.unit_price * (1 - oi.discount / 100.0)), 0.00) AS gross_revenue,
    RANK() OVER (PARTITION BY cat.name ORDER BY COALESCE(SUM(oi.quantity * oi.unit_price * (1 - oi.discount / 100.0)), 0.00) DESC) AS rank_in_category
FROM products p
JOIN categories cat ON p.category_id = cat.category_id
LEFT JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.sku, p.name, cat.name, p.price, p.stock_quantity;

ALTER TABLE categories ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE products ADD COLUMN last_restocked_at TIMESTAMP;
ALTER TABLE orders ADD COLUMN shipping_address TEXT;
ALTER TABLE order_items ADD COLUMN fulfillment_status VARCHAR(50) DEFAULT 'unfulfilled';

UPDATE products SET last_restocked_at = CURRENT_TIMESTAMP WHERE stock_quantity > 0;
UPDATE orders SET shipping_address = '123 Main St, Springfield, OR' WHERE customer_id = 1;
UPDATE orders SET shipping_address = '456 Oak Rd, Rivertown, CA' WHERE customer_id = 2;
UPDATE orders SET shipping_address = '789 Pine Ave, Lakeside, WA' WHERE customer_id = 4;
UPDATE orders SET shipping_address = '101 Maple Blvd, Hill Valley, CA' WHERE customer_id = 5;

CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON categories TO app_reader;
GRANT SELECT ON customers TO app_reader;
GRANT SELECT ON products TO app_reader;
GRANT SELECT ON orders TO app_reader;
GRANT SELECT ON order_items TO app_reader;
GRANT SELECT ON audit_logs TO app_reader;
GRANT SELECT ON customer_order_summary TO app_reader;
GRANT SELECT ON product_sales_performance TO app_reader;

GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_writer;
GRANT SELECT ON customer_order_summary TO app_writer;
GRANT SELECT ON product_sales_performance TO app_writer;

GRANT USAGE, SELECT ON SEQUENCE categories_category_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_log_id_seq TO app_writer;